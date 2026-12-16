# IceGeiger Field Case v1.6.1

Aktueller Druckstand für den Aufbau mit **Heltec-V4-kompatiblem Board** (diymore LoRa V4), **L76K-GNSS-Modul**, **3,3-V-microSD-Modul**, dualem 18650-Halter und dem **LCD 1602 im Deckel**.

![Gehäuse geschlossen, Rückseite](../../../docs/v2/images/field_case_v161_assembled_rear.png)

## Dateien

`IceGeiger_FieldCase_v1.6.1_COMPLETE.scad` ist das einzige Master-CAD. Alle anderen `.scad`-Dateien sind kleine Wrapper, die das Master-CAD per `include` laden und nur `part` setzen. Sie müssen im selben Ordner liegen. Maße werden ausschließlich im Master-CAD geändert, die Parameter erscheinen im OpenSCAD-Customizer.

| Wrapper | `part` | Druckteil / Ansicht |
|---|---|---|
| `…_BASE.scad` | `base` | Unterteil |
| `…_LID.scad` | `lid_print` | Deckel in **Drucklage** (Außenseite auf dem Bett) |
| `…_SERVICE_BRIDGE_V4.scad` | `service_bridge_v4` | Service-Brücke für Heltec V4 + GNSS + microSD |
| `…_BETA_CLIP_COVER.scad` | `beta_clip_cover_print` | werkzeuglose Abdeckung für das Beta-Fenster (Drucklage) |
| `…_BETA_CAP.scad` | `beta_cap` | ältere, verschraubte Beta-Kappe (M3) |
| `…_REAR_BADGE_BASE.scad` / `…_REAR_BADGE_LOGO_TEXT.scad` | `rear_badge_base` / `rear_badge_logo_text` | Rück-Badge, zwei Farben |
| `…_GASKET_JIG.scad` | `gasket_jig` | Testlehre für die 2-mm-Rundschnur |
| `…_SERVICE_BRIDGE_TRACKER_V12.scad` | `service_bridge` | historische Brücke für den HITT-Tracker V1.2 |
| `…_LAYOUT_V4.scad` | `layout_v4` | Vorschau: Unterteil, Brücke, Heltec, GNSS, microSD |
| `…_ASSEMBLY_V4.scad` | `assembly_v4` | Vorschau: komplettes Gerät mit Deckel und LCD |

Die STL-Dateien unter `stl/` erzeugt `scripts/build-field-case-v16.sh`, die Bilder unter `docs/v2/images/field_case_v161_*.png` erzeugt `scripts/render-field-case-v16.sh`. GitHub Actions führt beide nach jeder Änderung aus.

## Änderungen gegenüber v1.5.1

### Unterteil (BASE)

- **GC-1602-Sockel:** drei runde Sockel auf dem gemessenen Lochbild der GC-Platine (103 × 53 mm, Sockel 2 entfällt). Lochmitten 3 mm von den Innenwänden. Schaft Ø 5,5 mm bis 13 mm über der Gehäuseunterseite, Zentrierzapfen Ø 3 × 2,5 mm, Vorbohrung Ø 1,6 mm für M2-Blechschrauben.
- **Beta-Fenster:** auf die Zählrohrachse ausgerichtet. Röhrenmitte 22,6 mm über der Unterseite (Sockel 13 mm + PCB 1,6 mm + 8 mm). Durchbruch **67 × 18 mm** bei X 33–100 mm, Z 13,6–31,6 mm.
- **Battery Shield:** die 90-mm-Auflageschienen sind entfernt, es bleiben die vier 10 × 10 mm Insert-Pads (9 mm hoch).
- **Rückwand:** zusätzliche Bohrung **Ø 6,7 mm** für einen Druckschalter, 10 mm neben der LoRa-SMA-Buchse (von außen gesehen rechts).
- **Deckelverschraubung:** acht Aufnahmen für **M2 × 6 × 3,2 mm Einschmelzmuttern** (Bohrung Ø 3,0 × 7 mm). Die Beta-Kappe bleibt bei M3.

### Deckel (LID)

- **LCD 1602** (80 × 36 mm, I2C-Adapter HW-61) hängt an **vier Abstandshaltern** (Ø 5 mm, 6,5 mm lang) auf dem Lochbild 75 × 31 mm. Befestigung mit M2-Blechschrauben in Ø-1,7-mm-Vorbohrungen. Die Abstandshalter sind an den Lötstellen der Stiftleiste und an der Lasche der Hintergrundbeleuchtung freigeschnitten.
- **Fenster 67 × 16,2 mm** über der Sichtfläche (65 × 14,2 mm) mit innenliegendem Falz für 1 mm Polycarbonat.
- Durchgangslöcher Ø 2,4 mm für M2.
- Das Fenster für ein Tracker-/OLED-Display ist per `lid_tracker_window` abschaltbar und aktuell aus.
- **Drucklage:** `lid_print` liefert den Deckel gewendet. Die glatte Außenseite liegt vollflächig auf dem Bett, Abstandshalter und Dichtlippe zeigen nach oben.

### Service-Brücke V4

![Service-Brücke V4](../../../docs/v2/images/field_case_v161_service_bridge_v4.png)

Die Brücke liegt wie bisher auf den vier Pfosten des Unterteils über dem Akku-Halter (M3-Blechschrauben).

- **Heltec V4** (51,69 × 25,4 mm laut Datenblatt): zwei Auflageleisten innen neben den Stiftreihen, Schlitze für die nach unten zeigenden Stiftleisten, offene Mitte für die Bauteile der Unterseite. Gehalten von vier Rastklammern. USB-C zeigt zur linken Wand und bleibt zum Flashen erreichbar.
- **L76K-GNSS-Modul** (18 × 16 × 6 mm) **kopfüber**: Die Patch-Antenne auf der Modulunterseite zeigt nach oben zum Kunststoffdeckel. Auflage nur an den Platinenkanten, Stecker zum Heltec offen, vier Rastklammern, 8 mm Platz für Stecker und Kabel.
- **microSD-Modul** (18 × 18 mm, 3,3 V) am rechten Ende, Kartenschlitz zur rechten Wand. Auflageblock 5 mm hoch, Freiraum unter den Lötstummeln der Stiftleiste, Anschläge, vier Rastklammern.
- **Kabeldurchführung 3 × 10 mm** in Verlängerung der Pin-Reihe des SD-Moduls.

Die Rastklammern federn am besten in **PETG**.

### Beta-Fenster-Abdeckung (BETA_CLIP_COVER)

![Beta-Abdeckung](../../../docs/v2/images/field_case_v161_beta_clip_cover.png)

Dünne Abdeckung ohne Schrauben: Sie sitzt bündig in der vorhandenen Vertiefung um das Fenster, hakt oben mit zwei Haken hinter die Fensterkante und wird unten nach innen gekippt. Zwei Klemmstifte mit Quetschrippen halten sie in den beiden vorhandenen Ø-4,6-mm-Löchern. Sitzen dort bereits M3-Einschmelzmuttern, `bcov_pins = false` setzen. Der 0,8 mm vorstehende Rand dient als Griffkante.

## Abmessungen

- Hauptkörper: **130 × 132 × 58 mm**, Deckel 4,2 mm
- Service-Brücke V4: **119 × 48 mm**
- Beta-Fenster: **67 × 18 mm**
- LCD-Fenster im Deckel: **67 × 16,2 mm**

## Druck

- PETG oder ASA für Unterteil, Deckel und Brücke, 0,20 mm Schicht, 4 Wände, 25–35 % Infill
- Unterteil mit dem Boden aufs Bett, Deckel mit `lid_print`, Brücke mit der Platte aufs Bett
- Einschmelzmuttern erst nach dem Abkühlen einsetzen; passt Ø 3,0 mm nicht, `lid_insert_d` in 0,1-mm-Schritten anpassen
- Rück-Badge zweifarbig wie in `field_case_v151/badge_v153/` beschrieben

Die Drone-Öse ist ein FDM-Bauteil. Vor Flugtests statisch mit Mehrfachlast prüfen und ein unabhängiges Sicherungsseil verwenden.
