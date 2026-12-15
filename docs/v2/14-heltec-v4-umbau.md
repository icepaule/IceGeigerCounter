# V2 – Umbau auf Heltec-V4-kompatibles Board

Stand 15.12.2026. Der HITT-Tracker V1.2 geht als Reklamation zurück (GNSS ohne Fix trotz 17 h im Freien, WLAN bei voller Sendeleistung praktisch nicht nutzbar). Ersatz ist ein **diymore LoRa V4** (Heltec-V4-kompatibel) mit ESP32-S3R2, 16 MB Flash, SX1262, 0,96-Zoll-OLED und aufsteckbarem L76K-GNSS-Modul.

## Ergebnis der Abnahme

| Test | Ergebnis |
|---|---|
| GNSS (Fenster) | 3D-Fix mit 6 bis 7 Satelliten, Signal bis 46 dB, Kaltstart etwa 7,5 min |
| WLAN bei voller Sendeleistung | 9 von 10 Verbindungen (Tracker: 0 von 24) |
| LoRaWAN-Uplink | in ChirpStack bestätigt (ABP, 868,1 MHz, DR3) |
| Zählrohr GC-1602 an GPIO6 | 19 bis 27 CPM, GC-Display zeigte 21 |
| Dauerlauf | 13 min ohne Absturz |

## Verdrahtung

```mermaid
flowchart LR
  subgraph H["Heltec V4"]
    G3["GND (J3, Pin 1)"]
    V3["3V3 (J3, Pin 2/3)"]
    P6["GPIO6 (J3, Pin 17)"]
    P47["GPIO47 (J2, Pin 13)"]
    P48["GPIO48 (J2, Pin 14)"]
    P33["GPIO33 (J2, Pin 12)"]
    P4["GPIO4 (J3, Pin 15)"]
    BAT["Akkubuchse SH1.25-2P"]
  end
  GC["GC-1602, Stecker P3"]
  SD["microSD-Modul, nur 3,3 V"]
  LI["18650"]
  GC -- "INT über 150 kOhm" --> P6
  GC -- GND --> G3
  V3 --> SD
  G3 --> SD
  P47 -- SCK --> SD
  P48 -- MOSI --> SD
  P33 -- MISO --> SD
  P4 -- CS --> SD
  LI -- "Polung vorher prüfen" --> BAT
```

- GC-1602 `5V` bleibt unbeschaltet. Der Pin liegt nicht an GPIO7: Dort hängt beim V4 die Spannungsversorgung des Sendeverstärkers.
- Das SD-Modul ist aufgebaut und in der Firmware eingeschaltet (`ICEGEIGER_ENABLE_SD`, beim V4 Standard). Die Karte (FAT32, getestet mit 64 GB SDHC) dient als Archiv: alle 10 s eine JSON-Zeile in `/icegeiger/log.ndjson`. Nachgesendet wird nur aus dem internen Flash-Log. Beim Start meldet die Firmware `sd: ok ...` oder `sd: NICHT erkannt`.
- Die Polung der Akkubuchse nennt das Datenblatt nicht. Vor dem Anstecken stromlos per Durchgangsprüfung gegen GND bestimmen.

## Belegte Pins des Boards (V4)

| Funktion | GPIO |
|---|---|
| LoRa SPI: NSS, SCK, MOSI, MISO | 8, 9, 10, 11 |
| LoRa RST, BUSY, DIO1 | 12, 13, 14 |
| Sendeverstärker: Versorgung, CSD, CTX (KCT8103L), CPS (GC1109) | 7, 2, 5, 46 |
| OLED SDA, SCL, RST | 17, 18, 21 |
| Vext (OLED-Strom, aktiv LOW), ADC-Freigabe, Akku-ADC | 36, 37, 1 |
| GNSS Enable (aktiv LOW), Reset, Wake, RX, TX | 34, 42, 40, 39, 38 (9600 Baud) |

## Sendeleistung

Hinter dem SX1262 sitzt ein Sendeverstärker. Die Firmware erkennt beim Start über GPIO2, ob es ein KCT8103L (Verstärkung etwa 13 dB) oder ein GC1109 (etwa 11 dB) ist, und begrenzt die Chip-Leistung auf 1 beziehungsweise 3 dBm. Das ergibt rund 14 dBm am Ausgang, passend zum EU868-Limit von 14 dBm ERP. Die Verstärkungswerte stammen aus der Meshtastic-Firmware und sind **nicht nachgemessen**.

## Bauen und Flashen

```bash
arduino-cli compile --fqbn "Heltec-esp32:esp32:heltec_wifi_lora_32_V4:CDCOnBoot=cdc" firmware/icegeiger_v2
esptool --chip esp32s3 --port <PORT> --baud 921600 write-flash 0 <build>/icegeiger_v2.ino.merged.bin
```

Die Datei `secrets.h` bleibt lokal und gehört nie ins Repository.

## Bekannte Eigenheiten

- Das GC-1602-Display rechnet nach dem Beispielcode des Herstellers mit einem 15-s-Fenster mal 4. Dieser Wert streut bei etwa 20 CPM stark. Die Firmware nutzt 60 s und ist ruhiger.
- Ohne GPS-Fix sendet die Firmware keinen Zeitstempel und keine Position.
- Das erste WLAN-Verbinden nach dem Start gelingt gelegentlich erst im zweiten Anlauf.

## Spitzenwerte und Aufzeichnung unterwegs (15.12.2026)

Beim Einsatz im Auto gingen kurze Spitzen verloren: LoRa meldet nur alle 2 Minuten den aktuellen 60-s-Wert, und die 10-s-Werte gingen nur bei WLAN-Verbindung raus.

```mermaid
flowchart LR
  F["Firmware"] -->|"WLAN und MQTT erreichbar: live, alle 10 s"| M["MQTT"]
  F -->|"kein MQTT: Datensatz in den Flash"| L["Flash-Log, 16 Byte je 10 s"]
  L -->|"MQTT wieder da: Pakete à 20 Datensätze"| M
  F -->|"LoRa, v2-Paket mit Spitzenwert"| G["Gateway und ChirpStack"]
  M --> B["Bridge"]
  G --> B
  B --> D["SQLite track.db"]
  D --> K["HA-Karte"]
```

- **Spitzenwert:** Das LoRa-Paket (Format 2, 33 Byte) enthält zusätzlich den höchsten 60-s-Wert seit dem letzten Senden, seine Position und sein Alter in Sekunden.
- **Aufzeichnung:** Ohne MQTT-Verbindung schreibt die Firmware alle 10 s einen Datensatz (Zeit, Position, CPM) in den internen Flash. Er hat etwa 12,5 MB und reicht für viele Wochen. Bei Verbindung wird der Rückstand nachgesendet, die Bridge ersetzt dabei die groben LoRa-Punkte durch die feinen Datensätze. Bei vollem Speicher wird der alte Rückstand verworfen.
- **Zeit:** Aus dem GNSS (nur mit Fix) oder per NTP bei WLAN. Danach läuft sie selbst weiter. Ohne bekannte Zeit, etwa nach einem Kaltstart ohne WLAN und ohne Fix, werden noch keine Datensätze geschrieben.
- **Bauen:** Die Partitionstabelle muss `PartitionScheme=fatflash` sein (2 MB Programm, 12,5 MB Dateisystem):

```bash
arduino-cli compile --fqbn "Heltec-esp32:esp32:heltec_wifi_lora_32_V4:CDCOnBoot=cdc,PartitionScheme=fatflash" firmware/icegeiger_v2
```

  Ein Neuflashen mit der `merged.bin` löscht auch den Flash-Log. Soll er erhalten bleiben, nur den Programmbereich schreiben: `write-flash 0x10000 icegeiger_v2.ino.bin`.
- **Paketformat 2:** Byte 0 = 2, Bytes 1–20 wie Format 1, dann Spitzen-CPM (u16), Breite (i32, 1e-7°), Länge (i32), Alter in s (u16). Der ChirpStack-Decoder (`integrations/chirpstack/codec.js`) liest beide Formate.
- **Karte:** siehe `integrations/home-assistant/README.md`.

## Zweites WLAN (Handy-Hotspot)

In `secrets.h` lassen sich optional `WIFI_SSID2` und `WIFI_PASSWORD2` setzen (siehe `secrets.example.h`). Vor jedem Verbindungsversuch scannt die Firmware: Das Heimnetz hat Vorrang, der Hotspot wird nur genommen, wenn das Heimnetz nicht sichtbar ist und der Hotspot schon. Die Wiederholungsabstände sind 35, 70 und höchstens 140 s. Über jedes verbundene WLAN holt sie per NTP die Uhrzeit und zählt sie danach selbst weiter. Die Zeit geht bei Stromverlust verloren, nicht aber, wenn das WLAN wegfällt.
