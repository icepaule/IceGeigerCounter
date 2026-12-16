# V2 – Field Case / OpenSCAD / STL

Der aktuelle Druckstand ist **Field Case v1.6.1** unter **[`hardware/v2/field_case_v16/`](../../hardware/v2/field_case_v16/README.md)**. Er ist auf das Heltec-V4-Board, das L76K-GNSS-Modul, das 3,3-V-microSD-Modul und das LCD 1602 im Deckel ausgelegt (siehe [14-heltec-v4-umbau.md](14-heltec-v4-umbau.md)). Die Abschnitte ab „Stand v1.5.1“ beschreiben den älteren Stand mit dem HITT-Tracker.

## Stand v1.6.1 (Dezember 2026)

| Rückseite | Geöffnet mit Deckel |
|---|---|
| ![Rückseite](images/field_case_v161_assembled_rear.png) | ![Geöffnet](images/field_case_v161_assembled_open.png) |

| Inneres Layout | Unterteil |
|---|---|
| ![Layout](images/field_case_v161_internal_layout_v4.png) | ![Unterteil](images/field_case_v161_base.png) |

| Deckel (Drucklage) | Service-Brücke V4 | Beta-Abdeckung |
|---|---|---|
| ![Deckel](images/field_case_v161_lid.png) | ![Brücke](images/field_case_v161_service_bridge_v4.png) | ![Beta-Abdeckung](images/field_case_v161_beta_clip_cover.png) |

Die Bilder erzeugt `scripts/render-field-case-v16.sh` direkt aus dem Master-CAD. Platinen, Akkus und Zählrohr sind darin vereinfachte Platzhalter.

### Wichtigste Änderungen

- **Unterteil:** drei Rundsockel auf dem gemessenen GC-1602-Lochbild (103 × 53 mm, 13 mm hoch, Zentrierzapfen, M2-Blechschrauben), Beta-Fenster 67 × 18 mm auf der Zählrohrachse, Auflageschienen des Battery Shields entfernt (nur noch vier 10 × 10 mm Pads), Druckschalter-Bohrung Ø 6,7 mm neben der SMA-Buchse, acht M2-Einschmelzmuttern (M2 × 6 × 3,2) für den Deckel.
- **Deckel:** LCD 1602 an vier Abstandshaltern (Lochbild 75 × 31 mm, 6,5 mm), Fenster 67 × 16,2 mm mit Falz für 1 mm Polycarbonat, Drucklage `lid_print`.
- **Service-Brücke V4:** Heltec V4 mit Rastklammern und freien Stiftleisten, L76K-Modul kopfüber mit der Antenne nach oben, microSD-Modul mit Rastklammern und Kabeldurchführung 3 × 10 mm.
- **Beta-Abdeckung:** dünne Klapp-Abdeckung ohne Schrauben, hakt oben hinter die Fensterkante und klemmt unten mit zwei Stiften.

Alle Maße, Dateien und Druckhinweise: [`hardware/v2/field_case_v16/README.md`](../../hardware/v2/field_case_v16/README.md).

### Fotos vom realen Aufbau

| Rückseite: SMA, Druckschalter, Öse, USB-C-Ladebuchse, Badge | Deckel mit LCD 1602 |
|---|---|
| ![Rückseite](images/photos/v161_rear_closed.jpg) | ![Deckel](images/photos/v161_lid_lcd.jpg) |

| Inneres: GC-1602 auf den Rundsockeln, Brücke V4 mit L76K, Heltec V4 und microSD | Geöffnet: LCD am Deckel, 18650-Halter unter der Brücke |
|---|---|
| ![Inneres](images/photos/v161_interior_heltec_v4.jpg) | ![Geöffnet](images/photos/v161_open_lcd_batteries.jpg) |

| Unter der Brücke: Battery Shield, 150-kΩ-Vorwiderstand am INT-Signal | USB-C-Ladebuchse in der Rückwand |
|---|---|
| ![Shield](images/photos/v161_interior_shield_int_resistor.jpg) | ![USB-C](images/photos/v161_rear_usbc_charge_port.jpg) |

| GC-1602: Header INT / 5V / GND | GC-1602-Unterseite mit Verdrahtung | L76K-GNSS-Modul am Heltec V4 |
|---|---|---|
| ![INT-Header](images/photos/v161_gc1602_int_5v_gnd.jpg) | ![GC-Verdrahtung](images/photos/v161_gc1602_header_wiring.jpg) | ![L76K](images/photos/v161_gnss_l76k_module.jpg) |

## Stand v1.5.1 (historisch, HITT-Tracker V1.2)

![assembled](images/field_case_v151_assembled.png)

![internal layout](images/field_case_v151_internal_layout.png)

![exploded](images/field_case_v151_exploded_labeled.png)

## Was sich in v1.5.1 geändert hat

Der erste reale Passformtest des dualen 18650 Battery Shields wurde in das CAD übernommen.

- Shield real gemessen: **100,2 × 48,0 mm**
- Lochmitten in Längsrichtung: **97,0 mm**
- Auflageschienen auf **90,0 mm** gekürzt
- daraus etwa **5,1 mm freie Länge pro PCB-Ende**
- vier separate **10 × 10 mm** Insert-Auflagen an den 97-mm-Lochachsen
- zwei **10 × 10 mm** Kabelöffnungen in der Zwischenwand
- **11-mm** Kabel-/Stromdurchführung an der Shield-Seite
- verstärkte Aufhängeöse mit **12-mm** Seilöffnung
- separates Rear Badge mit Radioaktivsymbol; aktuelle Beschriftung: `IceGeiger`

Die Y-Position der Shield-Gewindeeinsätze wird bewusst nicht aus dem Foto geraten: Das reale Shield wird auf die 10×10-mm-Auflagen gelegt und dient selbst als Bohr-/Heat-Insert-Schablone.

## Aufbau

Zwei Funktionszonen:

- **Messkammer:** GC-1602-NANO, LCD, Zählrohr und HV-Elektronik
- **Servicekammer:** duales 18650 Battery Shield, 2×18650, Service-Brücke, HITT-Tracker, microSD und LoRa-Pigtail

Die herausnehmbare Service-Brücke sitzt oberhalb der Akkus. Sie besitzt offene Schlitze für die bereits verlöteten Tracker-Pinleisten sowie eine offene Zone unter der GNSS-Patchantenne.

## Abmessungen

- CAD-Hauptkörper: **130 × 132 × 58 mm**
- Deckel: **4,2 mm**
- Service-Brücke: **119 × 31 mm**
- Beta-Schutzkappe: etwa **104 × 26 mm**
- Battery-Shield-Auflageschienen: **90 × 5 × 5 mm**
- Drone-Aufhängeöse: **12 mm freie Öffnung**

## OpenSCAD-Dateien

Das Gesamtmodell liegt in:

- `IceGeiger_FieldCase_v1.5.1_COMPLETE.scad`

Zusätzlich gibt es für jedes Teil eine eigene OpenSCAD-Wrapperdatei:

- `IceGeiger_FieldCase_v1.5.1_BASE.scad`
- `IceGeiger_FieldCase_v1.5.1_LID.scad`
- `IceGeiger_FieldCase_v1.5.1_SERVICE_BRIDGE.scad`
- `IceGeiger_FieldCase_v1.5.1_BETA_CAP.scad`
- `IceGeiger_FieldCase_v1.5.1_REAR_BADGE.scad`
- `IceGeiger_FieldCase_v1.5.1_GASKET_JIG.scad`

Die Wrapper laden die COMPLETE-Datei aus demselben Ordner, damit nur ein Master-CAD gepflegt werden muss.

## Druckteile

GitHub Actions erzeugt daraus unter `hardware/v2/field_case_v151/stl/`:

- `IceGeiger_FieldCase_v1.5.1_BASE.stl`
- `IceGeiger_FieldCase_v1.5.1_LID.stl`
- `IceGeiger_FieldCase_v1.5.1_SERVICE_BRIDGE.stl`
- `IceGeiger_FieldCase_v1.5.1_BETA_CAP.stl`
- `IceGeiger_FieldCase_v1.5.1_REAR_BADGE.stl`
- `IceGeiger_FieldCase_v1.5.1_GASKET_JIG.stl`

Zusätzlich werden PNGs aller Einzelteile sowie Komplett-, Layout- und beschriftete Explosionsansichten generiert.

## ACE Zweifarben-Badge v1.5.3

Die aktuelle Zweifarben-Variante liegt unter **`hardware/v2/field_case_v151/badge_v153/`** und ist für den Kobra S1 mit ACE Pro vorbereitet.

- `IceGeiger_Badge_v1.5.3_BASE.stl` – Hintergrund, empfohlen schwarz
- `IceGeiger_Badge_v1.5.3_LOGO_TEXT.stl` – Radioaktivsymbol + `IceGeiger`, empfohlen gelb
- `IceGeiger_Badge_v1.5.3_ONE_COLOR.stl` – einfarbige Fallback-Variante
- `3mf/IceGeiger_Badge_v1.5.3_ACE_2COLOR.3mf` – beide korrekt ausgerichteten Meshes als Multi-Part-3MF

Die Basis ist 1,20 mm dick. Logo und Schrift greifen **0,40 mm** in eine passende Tasche der Grundplatte ein und stehen anschließend **0,90 mm** sichtbar hervor. Dadurch ist die Mehrfarbenverbindung nicht nur auf eine einzelne Deckschicht angewiesen.

In Anycubic Slicer Next werden `BASE` und `LOGO_TEXT` als Teile **eines Objekts** behandelt. ACE-Farbzuordnung: Grundplatte schwarz, Logo/Schrift gelb bzw. fluoreszierend gelb.

`badge_v152/` bleibt aus Reproduzierbarkeitsgründen erhalten, enthält aber noch den supersedierten Schriftzug `IceDrone`.

## Battery-Shield-Befestigung

Die 90-mm-Schienen unterstützen die Längsseiten, ohne an den realen Endbereichen des Shields anzustoßen. Die vier 10×10-mm-Insert-Auflagen liegen an den gemessenen 97-mm-X-Achsen.

Vorgehen:

1. Base drucken.
2. Shield ohne Zellen trocken auflegen.
3. Shield so ausrichten, dass Anschlüsse und 11-mm-Durchführung frei bleiben.
4. durch die realen Shield-Bohrungen die 10×10-mm-Auflagen markieren.
5. Bohrung/Heat-Insert passend zur verwendeten M3-Hülse setzen.
6. erst danach Elektronik endgültig montieren.

## Kabeldurchführungen

Die Trennwand besitzt zwei Öffnungen mit **10 × 10 mm**. Sie sind für Stromversorgung sowie Signal-/Versorgungsleitungen zwischen GC-Kammer und Servicekammer vorgesehen.

Die äußere **11-mm-Durchführung** befindet sich beim Battery Shield und kann mit einer geeigneten Kabelverschraubung oder Durchführung belegt werden.

## Drone-Aufhängung

Die hintere/obere Gehäusewand trägt eine verstärkte Öse mit 12-mm-Loch. Sie ist für ein dickes Seil bzw. eine Drone-Sling-Aufhängung gedacht.

Ein FDM-gedruckter Lastpunkt ist **kein zertifiziertes Flugbauteil**. Vor einem Flug mit Mehrfachlast statisch prüfen und bei frühen Versuchen zusätzlich ein unabhängiges Sicherungsseil verwenden. Nicht über Personen testen.

## Beta-Fenster

Die Rohrseite besitzt ein etwa **96 × 18 mm** großes Fenster. Eine dünne 25–50-µm-PET/Mylar-Membran wird dauerhaft abgedichtet. Darüber sitzt eine starre abnehmbare Schutzkappe.

## Spritzwasserschutz

- 2-mm-Silikonrundschnur
- Nut 2,45 × 1,55 mm
- acht M3-Anpresspunkte
- Polycarbonatfenster von innen
- abgedichtete SMA-Bulkhead-Durchführung
- M12-Schalteröffnung
- Beta-Fenster mit Membran + Schutzkappe

Das ist eine Konstruktionsmaßnahme für Spritzwasserschutz, **keine IP-Zertifizierung**.

## Kollisionsprüfung

`hardware/v2/field_case_v151/check_fit.py` prüft die bekannten Hüllen und die neue Shield-Geometrie.

Wichtige berechnete Abstände:

- Auflageschiene: **90,0 mm**
- Shield-Endfreiheit: **ca. 5,1 mm je Ende**
- Shield-Unterseitenbauteil → Gehäuseboden: **ca. 1,2 mm**
- Akkuoberseite → Service-Brücke: **ca. 4,1 mm**
- Akkuoberseite → Tracker-Pinspitzen: **ca. 5,0 mm**
- Tracker → Deckelebene: **ca. 9,4 mm**
- microSD → Deckelebene: **ca. 9,1 mm**
- GC-Verkäuferhülle → Deckelebene: **ca. 6,5 mm**

## GC-1602

Für den GC wird weiterhin die Händlerhülle **108 × 65 × 47 mm** verwendet. Weil das reale GC-Lochbild noch nicht exakt vermessen ist, verwendet v1.5.1 weiterhin breite massive Eckpads statt erfundener Lochabstände.

v1.5.1 war der Print Candidate für den HITT-Tracker. Aktueller Druckstand ist v1.6.1 (siehe oben); v1.5.3 bezeichnet die aktuelle ACE-Badge-Revision.
