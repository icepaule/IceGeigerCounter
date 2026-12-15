#!/usr/bin/env python3
import os,json,base64,struct,datetime,time,sqlite3,threading
import paho.mqtt.client as mqtt
try:
 from influxdb_client import InfluxDBClient,Point,WritePrecision
except Exception:
 InfluxDBClient=Point=WritePrecision=None
HOST=os.getenv('MQTT_HOST','localhost'); PORT=int(os.getenv('MQTT_PORT','1883')); USER=os.getenv('MQTT_USER',''); PASSWORD=os.getenv('MQTT_PASSWORD',''); HA=os.getenv('HA_PREFIX','homeassistant')
IU=os.getenv('INFLUX_URL',''); IT=os.getenv('INFLUX_TOKEN',''); IO=os.getenv('INFLUX_ORG',''); IB=os.getenv('INFLUX_BUCKET','')
seen=set(); influx=None; write_api=None
EPOCH_2026=1767225600
TRACK_DB=os.getenv('TRACK_DB','/data/track.db'); db=None; dblock=threading.Lock()

def db_open():
 global db
 os.makedirs(os.path.dirname(TRACK_DB),exist_ok=True)
 db=sqlite3.connect(TRACK_DB,check_same_thread=False,isolation_level=None)
 db.execute('PRAGMA journal_mode=WAL')
 db.execute('CREATE TABLE IF NOT EXISTS track(device TEXT NOT NULL,ts INTEGER NOT NULL,lat REAL,lon REAL,cpm INTEGER,n10 INTEGER,sats INTEGER,src TEXT NOT NULL,PRIMARY KEY(device,ts,src))')
 db.execute('CREATE INDEX IF NOT EXISTS track_dev_ts ON track(device,ts)')

def track_add(rows):
 """rows: (device,ts,lat,lon,cpm,n10,sats,src); only plausible times are stored."""
 now=time.time(); ok=[r for r in rows if r[1] and EPOCH_2026<=r[1]<=now+600]
 if not ok or db is None:return 0
 with dblock: db.executemany('INSERT OR REPLACE INTO track VALUES(?,?,?,?,?,?,?,?)',ok)
 return len(ok)

def pos(lat,lon):
 return (lat,lon) if (lat or lon) else (None,None)

def decode_binary(raw):
 if len(raw)<21 or raw[0] not in (1,2) or (raw[0]==2 and len(raw)<33): raise ValueError('invalid IceGeiger payload')
 seq=struct.unpack('>I',raw[1:5])[0]; cpm=struct.unpack('>H',raw[5:7])[0]; usvh=struct.unpack('>H',raw[7:9])[0]/1000.0
 lat=struct.unpack('>i',raw[9:13])[0]/1e7; lon=struct.unpack('>i',raw[13:17])[0]/1e7
 d={'version':raw[0],'seq':seq,'cpm_60s':cpm,'usvh':usvh,'lat':lat,'lon':lon,'satellites':raw[17],'hdop':raw[18]/10,'battery_mv':struct.unpack('>H',raw[19:21])[0]}
 if raw[0]==2:
  d.update({'peak_cpm':struct.unpack('>H',raw[21:23])[0],'peak_lat':struct.unpack('>i',raw[23:27])[0]/1e7,'peak_lon':struct.unpack('>i',raw[27:31])[0]/1e7,'peak_age_s':struct.unpack('>H',raw[31:33])[0]})
 return d

def normalize_direct(topic,p):
 d=json.loads(p.decode()); device=d.get('device') or topic.split('/')[1]; return device,d

def normalize_chirp(p):
 e=json.loads(p.decode()); info=e.get('deviceInfo') or e.get('device_info') or {}; device=info.get('deviceName') or info.get('device_name') or info.get('devEui') or 'icegeiger-lora'
 d=e.get('object') or e.get('decodedPayload') or e.get('decoded_payload')
 if not isinstance(d,dict): d=decode_binary(base64.b64decode(e.get('data','')))
 if 'cpm' in d and 'cpm_60s' not in d:d['cpm_60s']=d['cpm']
 if 'latitude' in d and 'lat' not in d:d['lat']=d['latitude']
 if 'longitude' in d and 'lon' not in d:d['lon']=d['longitude']
 if 'peak_latitude' in d and 'peak_lat' not in d:d['peak_lat']=d['peak_latitude']
 if 'peak_longitude' in d and 'peak_lon' not in d:d['peak_lon']=d['peak_longitude']
 d['_rx']=e.get('time')
 return device,d

def discovery(c,dev):
 if dev in seen:return
 seen.add(dev); ident=dev.replace('-','_')
 sensors=[('cpm','CPM','cpm_60s','cpm'),('usvh','Dose rate','usvh','µSv/h'),('satellites','GNSS satellites','satellites',None),('battery','Battery voltage','battery_mv','mV'),('hdop','GNSS HDOP','hdop',None)]
 for suffix,name,key,unit in sensors:
  cfg={'name':f'IceGeiger {name}','unique_id':f'{ident}_{suffix}','state_topic':f'icegeiger_ha/{dev}/state','value_template':f'{{{{ value_json.{key} }}}}','device':{'identifiers':[dev],'name':f'IceGeiger {dev}','manufacturer':'DIY','model':'IceGeiger V2'}}
  cfg['state_class']='measurement'
  if unit:cfg['unit_of_measurement']=unit
  c.publish(f'{HA}/sensor/{ident}_{suffix}/config',json.dumps(cfg),qos=1,retain=True)
 tr={'name':f'IceGeiger {dev}','unique_id':f'{ident}_tracker','json_attributes_topic':f'icegeiger_ha/{dev}/location','source_type':'gps','device':{'identifiers':[dev],'name':f'IceGeiger {dev}'}}
 c.publish(f'{HA}/device_tracker/{ident}/config',json.dumps(tr),qos=1,retain=True)

def rx_time(d):
 try:
  t=d.get('_rx')
  if t: return int(datetime.datetime.fromisoformat(t.replace('Z','+00:00')).timestamp())
 except Exception: pass
 return int(time.time())

def record_track(dev,d,transport):
 if transport=='lorawan':
  ts=rx_time(d); rows=[]; lat,lon=pos(d.get('lat'),d.get('lon'))
  rows.append((dev,ts,lat,lon,d.get('cpm_60s'),None,d.get('satellites'),'lora'))
  if d.get('peak_cpm'):
   plat,plon=pos(d.get('peak_lat'),d.get('peak_lon')); rows.append((dev,ts-int(d.get('peak_age_s') or 0),plat,plon,d['peak_cpm'],None,None,'peak'))
  track_add(rows)
 else:
  ts=int(d.get('ts') or 0) or int(time.time())
  lat,lon=pos(d.get('lat'),d.get('lon')) if d.get('gps_valid',True) else (None,None)
  track_add([(dev,ts,lat,lon,d.get('cpm_60s'),d.get('counts_10s'),d.get('satellites'),'live')])

def handle_history(dev,recs):
 rows=[]
 for r in recs:
  try:
   ts,la,lo,cpm,n10,sats=r[:6]; lat,lon=pos(la/1e7,lo/1e7); rows.append((dev,int(ts),lat,lon,int(cpm),int(n10),int(sats),'log'))
  except Exception: continue
 n=track_add(rows)
 if n:   # the detailed log replaces the coarse LoRa points for the same period
  t0=min(r[1] for r in rows)-130; t1=max(r[1] for r in rows)+130
  with dblock: db.execute("DELETE FROM track WHERE device=? AND src IN('lora','peak') AND ts BETWEEN ? AND ?",(dev,t0,t1))
 print('bridge: history',dev,n,'records',flush=True)

def gateway_stats(c,gw):
 ident='chirpstack_gw_'+gw
 if gw not in seen:
  seen.add(gw); dev={'identifiers':['chirpstack_gw_'+gw],'name':f'LoRa-Gateway {gw}','manufacturer':'LILYGO','model':'T-Beam Einkanal-Gateway (ChirpStack)'}
  on={'name':'Gateway online','unique_id':ident+'_online','state_topic':f'icegeiger_ha/gateway/{gw}/online','payload_on':'ON','off_delay':150,'device_class':'connectivity','device':dev}
  ts={'name':'Gateway letzter Kontakt','unique_id':ident+'_last_seen','state_topic':f'icegeiger_ha/gateway/{gw}/last_seen','device_class':'timestamp','device':dev}
  c.publish(f'{HA}/binary_sensor/{ident}_online/config',json.dumps(on),qos=1,retain=True)
  c.publish(f'{HA}/sensor/{ident}_last_seen/config',json.dumps(ts),qos=1,retain=True)
 c.publish(f'icegeiger_ha/gateway/{gw}/online','ON',qos=1)
 c.publish(f'icegeiger_ha/gateway/{gw}/last_seen',datetime.datetime.now(datetime.timezone.utc).isoformat(timespec='seconds'),qos=1,retain=True)

def write_influx(dev,d,transport):
 if not write_api or Point is None:return
 p=Point('radiation').tag('device',dev).field('transport',transport)
 for k in ('seq','counts_10s','cpm_60s','usvh','lat','lon','satellites','hdop','battery_mv'):
  if k in d and d[k] is not None:p=p.field(k,d[k])
 ts=d.get('ts')
 if ts:
  try:p=p.time(datetime.datetime.fromtimestamp(int(ts),datetime.timezone.utc),WritePrecision.S)
  except Exception:pass
 write_api.write(bucket=IB,org=IO,record=p)

def on_connect(c,u,flags,reason,props=None):
 c.subscribe('icegeiger/+/live',qos=1);c.subscribe('icegeiger/+/history',qos=1);c.subscribe('application/+/device/+/event/up',qos=1);c.subscribe('eu868/gateway/+/event/stats',qos=0)

def on_message(c,u,m):
 try:
  if m.topic.startswith('eu868/gateway/'):
   gateway_stats(c,m.topic.split('/')[2]);return
  if m.topic.startswith('application/'):
   try: an=(json.loads(m.payload).get('deviceInfo') or {}).get('applicationName')
   except Exception: an=None
   if an and an!='IceGeiger': return   # andere ChirpStack-Anwendungen (z. B. IceTraffic) nicht als IceGeiger registrieren
   dev,d=normalize_chirp(m.payload);transport='lorawan';live=True
  else:
   dev,d=normalize_direct(m.topic,m.payload);transport='wifi-history' if '/history' in m.topic else 'wifi-live';live=transport=='wifi-live'
  discovery(c,dev)
  if '/history' in m.topic and isinstance(d.get('recs'),list):
   handle_history(dev,d['recs']);return          # batched track records from the device log
  record_track(dev,d,transport)
  write_influx(dev,d,transport)
  if live:
   c.publish(f'icegeiger_ha/{dev}/state',json.dumps(d),qos=1,retain=True)
   if d.get('lat') is not None and d.get('lon') is not None and (d['lat'] or d['lon']):   # LoRaWAN payload carries 0/0 without a GNSS fix
    loc={'latitude':d['lat'],'longitude':d['lon'],'gps_accuracy':max(1,int(float(d.get('hdop',1))*5))};c.publish(f'icegeiger_ha/{dev}/location',json.dumps(loc),qos=1,retain=True)
 except Exception as e: print('bridge error',m.topic,e,flush=True)

def main():
 global influx,write_api
 db_open()
 if IU and IT and IO and IB and InfluxDBClient:
  influx=InfluxDBClient(url=IU,token=IT,org=IO);write_api=influx.write_api()
 c=mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,client_id='icegeiger-bridge');
 if USER:c.username_pw_set(USER,PASSWORD)
 c.on_connect=on_connect;c.on_message=on_message
 # 22.10.2026: broker can be briefly unreachable at container start (network not fully up yet);
 # connect() raised and crashed the whole process, leaving it in a restart loop that only a manual
 # `docker compose restart` cleared. Retry with backoff instead of dying on the first attempt.
 delay=1
 while True:
  try:
   c.connect(HOST,PORT,60); break
  except OSError as e:
   print('bridge: mqtt connect failed, retrying in',delay,'s:',e,flush=True); time.sleep(delay); delay=min(delay*2,30)
 c.loop_forever(retry_first_connection=True)
if __name__=='__main__':main()
