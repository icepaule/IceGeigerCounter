function u16(b,i){return (b[i]<<8)|b[i+1];}
function u32(b,i){return ((b[i]*0x1000000)+((b[i+1]<<16)|(b[i+2]<<8)|b[i+3]))>>>0;}
function i32(b,i){let v=u32(b,i);return v>0x7fffffff?v-0x100000000:v;}
function decode(bytes){
  // v1 payload: 1+4+2+2+4+4+1+1+2 = 21 bytes
  // v2 payload: v1 plus peak since the last uplink: cpm u16, latitude i32, longitude i32, age in seconds u16 = 33 bytes
  if(!bytes||bytes.length<21)throw new Error('IceGeiger payload too short');
  var v=bytes[0];
  if(v!==1&&v!==2)throw new Error('Unsupported payload version');
  var o={version:v,seq:u32(bytes,1),cpm:u16(bytes,5),usvh:u16(bytes,7)/1000,
    latitude:i32(bytes,9)/1e7,longitude:i32(bytes,13)/1e7,
    satellites:bytes[17],hdop:bytes[18]/10,battery_mv:u16(bytes,19)};
  if(v===2){
    if(bytes.length<33)throw new Error('IceGeiger v2 payload too short');
    o.peak_cpm=u16(bytes,21);o.peak_latitude=i32(bytes,23)/1e7;o.peak_longitude=i32(bytes,27)/1e7;o.peak_age_s=u16(bytes,31);
  }
  return o;
}
function decodeUplink(input){try{return {data:decode(input.bytes)}}catch(e){return {errors:[String(e.message||e)]}}}
function Decoder(bytes,port){return decode(bytes);}
if(typeof module!=='undefined')module.exports={decode,decodeUplink,Decoder};
