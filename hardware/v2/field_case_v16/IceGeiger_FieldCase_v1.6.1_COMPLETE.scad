/*
 IceGeiger V2 Field Case v1.6.1 COMPLETE (master CAD) - ACE 2-color badge
 v1.5.5: Service bridge redesigned for Heltec Wireless Tracker V1.2 (no mounting holes):
         tracker moved toward the divider (clear of SMA / push-button / power jack, ~15 / 12 mm deep),
         4 corner rests + 4 snap clips, open window for soldered header pins,
         microSD cradle moved clear of the power jack. BASE geometry unchanged vs v1.5.4.
 v1.5.5b: tracker opening widened to 64 mm (was 52.8); corner rests replaced by narrow end ledges.
 v1.6.0: NEW service bridge "service_bridge_v4" for Heltec WiFi LoRa 32 V4.2 (51.69 x 25.4 mm,
         datasheet p.16) + external GNSS module (~18.5 x 16.5 mm) + microSD reader moved to the
         right end (card slot toward the right wall). BASE and LID unchanged.
 v1.6.0b: GPS 18 x 16 x 6 mounted upside down (antenna up), edge ledges, 8 mm plug gap;
          Heltec moved to x=18, microSD to x=100.
 v1.6.0c: 3 x 5 mm cable pass-through behind the microSD pin row.
 v1.6.1: NEW part "beta_clip_cover" - thin tool-free cover for the beta window: sits in the
         existing membrane recess, hooks behind the upper window edge (hook in at the top,
         tilt down), held at the bottom by 2 friction pins in the existing M3 holes.
         Print with "beta_clip_cover_print". BASE unchanged.
 v1.5.6c: part "lid_print" = lid flipped for printing (outer face on the bed); printset uses it.
 v1.5.6b: LCD measured: bezel 71 x 24.2, VA 65 x 14.2, standoffs 5.0 with keep-outs for
          pin solder joints and backlight tab.
 v1.5.6: LID - LCD 1602 mounted on 4 standoffs under the lid (75 x 31 hole pattern,
         6.5 mm, M2 self-tapping), window over the viewing area, tracker window off.
 v1.5.5c: microSD cradle for Create idea 18 x 18 mm 3.3 V module: rest pad 5 mm (pin stubs 1 mm free),
          end stops, 4 snap clips.
 v1.5.4: GC-1602 flat pads replaced by 3 round standoffs on the measured PCB hole pattern
         (103 x 53 mm, hole axes 3 mm from inner walls), 5.5 mm shaft to 13 mm,
         3 mm locating pin 2.5 mm, pilot hole for M2 self-tapping screw.
         Beta window now centered on tube axis (tube_z 22.6 -> window 13.6..31.6 mm).
         Battery Shield: 90 mm support rails removed, only the four 10 x 10 mm pads remain.
         Rear wall: 6.7 mm push-button hole, centre 10 mm right of the LoRa SMA hole
         (seen from outside), same height.
         Lid fasteners changed to M2: base pockets 3.0 x 7 mm for M2x6x3.2 heat-set inserts,
         lid clearance holes 2.4 mm. Beta cap stays M3.
         Beta window narrowed to X 33..100 mm (67 mm, was 17..113).
 v1.5.3: Beta window raised, opening now starts 28 mm above base underside (was 6.5 mm).
 Integrated dual-18650 Battery Shield, HITT Tracker, microSD, Beta window,
 cable passages, suspension eye and rear contrasting-color badge.

 Standalone OpenSCAD, no external libraries. Single self-contained file.
 Parameters: Window -> Customizer (DE: Fenster -> Customizer).
 Derived values (formulas) are recalculated automatically and not shown in the Customizer.

 Hardware geometry:
 - GC-1602-NANO seller envelope: 108 x 65 x 47 mm
 - HITT/Heltec Wireless Tracker V1.2: 65.84 x 28 x 14.71 mm
 - Dual 18650 Battery Shield measured: 100.2 x 48.0 mm
 - Battery Shield mounting-hole center distance along long axis: 97.0 mm
 - Battery Shield underside component clearance: 5 mm
 - 2x Samsung INR18650-25R
 - microSD module envelope: 21 x 18 x 12 mm

 part options:
 "assembly", "exploded", "layout", "base", "lid", "service_bridge",
 "beta_cap", "rear_badge", "rear_badge_base", "rear_badge_logo_text", "rear_badge_2color", "gasket_jig", "printset"
*/

/* [Bauteil] */
// Welches Teil gerendert / exportiert wird
part="base"; // [base, lid, lid_print, service_bridge, service_bridge_v4, beta_cap, beta_clip_cover, beta_clip_cover_print, layout_v4, assembly_v4, assembly_v4_open, rear_badge, rear_badge_base, rear_badge_logo_text, rear_badge_2color, gasket_jig, assembly, exploded, layout, printset, rear_view]

/* [Rendering] */
// Kreisaufloesung (Vorschau ggf. 36, Export 72+)
$fn=72; // [24:12:144]

/* [Gehaeuse] */
// ==============================
// MAIN ENCLOSURE
// ==============================
case_l=130; // [80:1:200]
case_w=132; // [80:1:200]
base_h=58; // [30:0.5:100]
lid_t=4.2;
wall=2.6; // [1.2:0.1:5]
floor_t=2.8; // [1.2:0.1:5]
corner_r=5;

divider_y=72; // [40:0.5:90]
divider_t=2.2;

// two 10 x 10 mm cable windows through divider
divider_hole=10;
divider_hole_z=14; // [3:0.5:40]
divider_hole1_x=35; // [5:0.5:110]
divider_hole2_x=86; // [5:0.5:110]

// Lid seal: 2 mm silicone cord, ~22.5% nominal compression
seal_groove_w=2.45;
seal_groove_d=1.55;
seal_offset=4.4;

// M3 values - still used for the Beta window cap (beta_insert_holes / beta_cap)
m3_clear=3.35;
insert_d=4.6;
insert_depth=5.2;

// v1.5.4: eight M2 lid fasteners, heat-set inserts M2 x 6 (L) x 3.2 (OD)
// Bohrung fuer Einschmelzmutter (Testdruck empfohlen; 2.9-3.1 je nach Drucker) [mm]
lid_insert_d=3.0; // [2.6:0.05:3.6]
// Tiefe = Einsatzlaenge 6 + 1 mm Raum fuer verdraengtes Material [mm]
lid_insert_depth=7.0; // [6:0.5:10]
// Durchgangsbohrung M2 im Deckel [mm]
lid_screw_clear=2.4; // [2.1:0.05:3]
lug_r=5.2;
lug_centers=[
 [0,10],[0,case_w-10],[case_l,10],[case_l,case_w-10],
 [10,0],[case_l-10,0],[10,case_w],[case_l-10,case_w]
];

/* [GC-1602 Platine + Zaehlrohr] */
// ==============================
// GC-1602-NANO
// ==============================
gc_l=108;
gc_w=65;
gc_h=47;
// v1.5.4: GC-Sockel auf gemessenem Lochbild (Draufsicht, Beta-Fenster rechts:
//   Sockel 1 = unten rechts, Sockel 3 = oben rechts, Sockel 4 = oben links, Sockel 2 entfaellt)
// Abstand Lochmitte zur Innenseite der Wand (Wand links X=0 und Vorderwand Y=0) [mm]
gc_hole_wall=3; // [1:0.5:20]
// Lochabstand entlang Platinen-Laengsseite (Sockel 1 -> 3) [mm]
gc_hole_dx=103; // [20:0.5:120]
// Lochabstand quer (Sockel 3 -> 4) [mm]
gc_hole_dy=53; // [10:0.5:65]
// Schaft: Durchmesser [mm]
gc_standoff_d=5.5; // [4:0.1:10]
// Schaft-Oberkante = PCB-Unterseite, ab Gehaeuseunterseite [mm]
gc_standoff_h=13; // [4:0.5:30]
// Zentrierzapfen durch das PCB-Loch
gc_pin_d=3; // [1.5:0.1:5]
gc_pin_h=2.5; // [0.5:0.1:6]
// Schraub-Vorbohrung (M2 Blechschraube ~1.6) und Tiefe ab Zapfenoberkante
gc_screw_d=1.6; // [1:0.1:3]
gc_screw_depth=8; // [2:0.5:14]
gc_pcb_t=1.6;
// Rohrmitte ueber PCB-Oberkante [mm]
gc_tube_above_pcb=8; // [3:0.5:30]

// derived
gc_hole1_x=wall+gc_hole_wall;
gc_hole1_y=wall+gc_hole_wall;
gc_holes=[
 [gc_hole1_x,            gc_hole1_y],             // Sockel 1
 // [gc_hole1_x,         gc_hole1_y+gc_hole_dy],  // Sockel 2 (entfaellt)
 [gc_hole1_x+gc_hole_dx, gc_hole1_y],             // Sockel 3
 [gc_hole1_x+gc_hole_dx, gc_hole1_y+gc_hole_dy]   // Sockel 4
];
// mock envelope placement (approx., hole ~2.5 mm from PCB edge)
gc_x=gc_hole1_x-2.5;
gc_y=gc_hole1_y-2.5;
gc_z=gc_standoff_h;

// Fenster fuer Tracker-/OLED-Display im Deckel (v1.5.5d: vorerst aus)
lid_tracker_window=false; // [true,false]

/* [LCD 1602 am Deckel] */
// v1.5.6: LCD 1602 (I2C, HW-61) screwed to 4 standoffs under the lid.
// LCD-local coordinates: x along long edge from the LEFT PCB edge, y from the edge
// WITHOUT pins (pin row = top edge, as seen from the front of the display).
lcd_pcb_l=80;
lcd_pcb_w=36;
lcd_hole_d=3.0;
lcd_hole_edge=2.5;
// Rahmen-Oberkante ueber LCD-Platine (= Laenge der Abstandshalter) [mm]
lcd_bezel_h=6.5;      // [4:0.1:12]
// schwarzer Rahmen (Bezel) 71 x 24.2, gemessen: 5.3 mm zur Kante ohne Pins,
// ~4 mm zu beiden kurzen Kanten (mittig angenommen)
lcd_bezel_x0=4.5;     // [0:0.1:10]
lcd_bezel_x1=75.5;    // [70:0.1:80]
lcd_bezel_y0=5.3;     // [0:0.1:10]
lcd_bezel_y1=29.5;    // [20:0.1:36]
// blaue Sichtflaeche = Rahmen minus Rand (lange Seite 5 mm, kurze Seite 3 mm) -> 65 x 14.2
lcd_va_x0=7.5;        // [0:0.1:15]
lcd_va_l=65.0;        // [50:0.1:72]
lcd_va_y0=10.3;       // [3:0.1:15]
lcd_va_w=14.2;        // [10:0.1:22]
// Sperrzonen auf der LCD-Vorderseite (Abstandshalter werden dort freigeschnitten):
// Loetstellen der 16er-Stiftleiste an der Pin-Kante (x von..bis, Bandbreite ab Pin-Kante)
lcd_pins_x0=4.4;      // [0:0.1:10]
lcd_pins_x1=45.0;     // [30:0.5:60]
lcd_pins_band=3.2;    // [1:0.1:6]
// trapezfoermige Hintergrundbeleuchtungs-Lasche an der kurzen Seite (x ab..80, y-Bereich, Hoehe 3)
lcd_tab_x0=75.5;      // [70:0.1:80]
lcd_tab_y0=11.0;      // [0:0.5:18]
lcd_tab_y1=25.0;      // [18:0.5:36]
// Fensterrand um die Sichtflaeche [mm]
lcd_win_margin=1.0;   // [0:0.25:3]
// Lage: Mitte der LCD-Platine im Gehaeuse (Standard: mittig ueber dem GC-Fach)
lcd_cx=65;            // [45:0.5:85]
lcd_cy=(wall+divider_y)/2; // 37.3
// true = Pin-Reihe zeigt zur Trennwand, false = zur Beta-Fensterwand
lcd_pins_to_divider=true; // [true,false]
// Abstandshalter
lcd_standoff_d=5.0;   // [4:0.1:8]  (v1.5.6b: 5.0, clears bezel and pin solder joints)
// Vorbohrung fuer M2-Blechschraube (Kunststoffschraube) [mm]
lcd_screw_pilot=1.7;  // [1.4:0.05:2.2]
lcd_screw_depth=8.5;  // [5:0.5:10]
// Freischnitt zum Rahmen [mm]
lcd_bezel_clear=0.3;  // [0:0.1:1]

// derived: LCD-local -> case coordinates (PCB lower-left corner)
lcd_x0=lcd_cx-lcd_pcb_l/2;
lcd_y0=lcd_cy-lcd_pcb_w/2;
function lcd_pt(p) = lcd_pins_to_divider
    ? [lcd_x0+p[0], lcd_y0+p[1]]
    : [lcd_x0+lcd_pcb_l-p[0], lcd_y0+lcd_pcb_w-p[1]];
// LCD rectangle (local x0,y0,x1,y1) -> case [xmin,ymin,xmax,ymax]
function lcd_rect(r) = let(a=lcd_pt([r[0],r[1]]), b=lcd_pt([r[2],r[3]]))
    [min(a[0],b[0]),min(a[1],b[1]),max(a[0],b[0]),max(a[1],b[1])];
lcd_holes_local=[
 [lcd_hole_edge,lcd_hole_edge],[lcd_pcb_l-lcd_hole_edge,lcd_hole_edge],
 [lcd_hole_edge,lcd_pcb_w-lcd_hole_edge],[lcd_pcb_l-lcd_hole_edge,lcd_pcb_w-lcd_hole_edge]
];
lcd_win=lcd_rect([lcd_va_x0-lcd_win_margin, lcd_va_y0-lcd_win_margin,
                  lcd_va_x0+lcd_va_l+lcd_win_margin, lcd_va_y0+lcd_va_w+lcd_win_margin]);
lcd_bezel=lcd_rect([lcd_bezel_x0,lcd_bezel_y0,lcd_bezel_x1,lcd_bezel_y1]);
lcd_pins_zone=lcd_rect([lcd_pins_x0,lcd_pcb_w-lcd_pins_band,lcd_pins_x1,lcd_pcb_w]);
lcd_tab_zone=lcd_rect([lcd_tab_x0,lcd_tab_y0,lcd_pcb_l,lcd_tab_y1]);
// legacy names (window) kept for other code
gc_lcd_x=lcd_win[0];
gc_lcd_y=lcd_win[1];
gc_lcd_l=lcd_win[2]-lcd_win[0];
gc_lcd_w=lcd_win[3]-lcd_win[1];

tube_l=70; // v1.5.4: aktive Laenge vor dem Fenster (war 90, nur Mock)
tube_d=10;
tube_y=7.2;
// v1.5.4: derived from standoff height + PCB + measured tube offset (was 13)
tube_z=gc_standoff_h+gc_pcb_t+gc_tube_above_pcb;

/* [Beta-Fenster (Vorderwand, Y=0)] */
// Beta window
// v1.5.4: unterer Rand +16 mm (war 17), oberer Rand -13 mm (war 113) -> 33..100 mm
beta_x=33; // [5:0.5:60]
beta_l=67; // [10:0.5:110]
// v1.5.4: Rohr-Mock mittig hinter dem Fenster (war 20)
tube_x=beta_x+beta_l/2-tube_l/2;
beta_h=18; // [5:0.5:30]
// Unterkante Durchbruch ab Gehaeuseunterseite
// v1.5.4: abgeleitet - Fenster zentriert auf Zaehlrohr-Mitte (= 13.6 mm; v1.5.3: 28, v1.5.2: 6.5)
beta_z=tube_z-beta_h/2;
beta_frame=3;
beta_recess=1.1;
beta_cap_t=3;
// v1.6.1: Klapp-/Klemmdeckel fuer das Beta-Fenster (ohne Schrauben)
// Ueberstand des Deckels vor die Wandflaeche (Griffkante) [mm]
bcov_flange_t=0.8;    // [0.4:0.1:2]
// Flansch-Ueberstand rund um die Vertiefung [mm]
bcov_flange_w=1.0;    // [0:0.5:3]
// Spiel des Einsatzes in der Vertiefung je Seite [mm]
bcov_clear=0.15;      // [0.05:0.05:0.4]
// Haken oben: Anzahl/Breite, Hakennase hinter der Wand, Spiel
bcov_hook_w=10;       // [5:1:20]
bcov_hook_t=1.2;      // [0.8:0.1:2]
bcov_hook_lip=1.5;    // [0.8:0.1:3]
bcov_hook_gap=0.2;    // [0.1:0.05:0.5]
// Klemmstifte in den vorhandenen M3-Loechern (Durchm. insert_d) - false, falls dort
// bereits Gewindeeinsaetze sitzen
bcov_pins=true;       // [true,false]
bcov_pin_d=4.45;      // [4:0.05:4.6]
bcov_pin_rib=0.15;    // [0:0.05:0.3]  Quetschrippen (radial)

/* [Battery Shield] */
// ==============================
// DUAL 18650 BATTERY SHIELD
// ==============================
shield_l=100.2;
shield_w=48.0;
shield_pcb_t=1.6;
shield_bottom_component=5.0;

// measured hole-center distance along long axis
shield_hole_dx=97.0;
shield_hole_edge=(shield_l-shield_hole_dx)/2;   // 1.6 mm

// board centered along X in service bay
shield_x=(case_l-shield_l)/2;                   // 14.9 mm
shield_y=78.0; // [74:0.5:84]

// PCB underside / component clearance
shield_board_z=9.0; // [6:0.5:20]

// requested 5 x 5 mm short-edge support rails centered under real hole axes
shield_rail_w=5.0;      // X width
shield_rail_h=5.0;      // Z height
shield_hole_x1=shield_x+shield_hole_edge;
shield_hole_x2=shield_hole_x1+shield_hole_dx;

// Print-test correction:
// the real Shield only tolerates 90 mm long support rails.
// The measured mounting-hole centers remain 97 mm apart and are supported
// by four independent 10 x 10 mm insert pads.
shield_support_rail_len=90.0;
shield_support_rail_w=5.0;
shield_support_rail_x=shield_x+(shield_l-shield_support_rail_len)/2;
shield_support_rail_y1=shield_y+4.0;
shield_support_rail_y2=shield_y+shield_w-4.0-shield_support_rail_w;

shield_insert_pad=10.0;
shield_insert_y1=shield_y+9.0;   // v1.5.3: was +4.0 (pads at divider moved 5 mm toward rear wall)
shield_insert_y2=shield_y+shield_w-4.0;
shield_rail_z=shield_board_z-shield_rail_h;

// optional shallow floor plinth below rails
shield_plinth_h=max(0, shield_rail_z-floor_t);

// approximate battery envelopes
cell_d=18.3;
cell_l=64.85;
cell_x=shield_x+15;
cell_y1=shield_y+13.2;
cell_y2=shield_y+34.8;
cell_z=shield_board_z+shield_pcb_t+cell_d/2;

// 11 mm power/charging feed-through near battery shield, right wall
battery_feed_d=11.0;
battery_feed_y=102; // [80:0.5:125]
battery_feed_z=21; // [8:0.5:50]

/* [Service-Bruecke] */
// ==============================
// SERVICE BRIDGE
// ==============================
bridge_x=5.5;
// v1.5.5: bridge extended toward the divider (was y=96, w=31); posts in BASE unchanged
bridge_y=79.0; // [76:0.5:96]
bridge_l=119.0;
bridge_w=48.0; // [31:0.5:50]
bridge_z=33.0;
bridge_t=2.4;
bridge_post_r=2.7;
bridge_hole_d=3.2;
bridge_posts=[
 [6.2,100.5],[6.2,122.5],
 [case_l-6.2,100.5],[case_l-6.2,122.5]
];

/* [Tracker + microSD] */
// ==============================
// HITT / HELTEC TRACKER
// ==============================
tracker_l=65.84;
tracker_w=28.0;
tracker_h=14.71;
tracker_pin_drop=6.10;
tracker_x=54.0; // [10:0.5:60]
// v1.5.5: was 97.5 - moved toward divider; rear-wall parts reach ~15 mm inside (to y=114.4)
tracker_y=83.5; // [76:0.5:100]
// v1.5.5: was 40 - raised 2 mm for longer, more flexible snap clips
tracker_pcb_z=42.0; // [38:0.5:46]
tracker_pcb_t=1.6;

// v1.5.5: end rests + snap clips (board has no mounting holes)
// Oeffnung unter dem Tracker (Laenge in X, mittig unter der Platine) [mm]
// v1.5.5b: 64 (war 52.84 = tracker_l - 2*6.5, zu schmal)
tracker_pin_window_l=64; // [40:0.5:65.5]
// End-Auflagen: Ueberstand nach aussen ueber die Platinenkante [mm]
tracker_rest_out=1.5; // [0.5:0.5:4]
// Luecke in der Mitte der End-Auflagen (Platz fuer USB-C-Stecker) [mm]
tracker_rest_gap=12; // [0:0.5:20]
// Klammer: Breite (X), Armdicke (Y), Rastnase-Ueberstand, Spiel
tracker_clip_w=5.0; // [3:0.5:10]
tracker_clip_t=1.2; // [0.8:0.1:2]
tracker_clip_hook=0.6; // [0.3:0.1:1.2]  (Ueberdeckung PCB = hook - gap)
tracker_clip_gap=0.2; // [0:0.05:0.5]

tracker_display_rel_x=12.0;
tracker_display_rel_y=4.0;
tracker_display_l=32.0;
tracker_display_w=20.0;
tracker_display_x=tracker_x+tracker_display_rel_x;
tracker_display_y=tracker_y+tracker_display_rel_y;

// GNSS patch at right-hand board end
gnss_rel_x=44.0;
gnss_rel_y=2.5;
gnss_l=21.5;
gnss_w=23.0;
gnss_x=tracker_x+gnss_rel_x;
gnss_y=tracker_y+gnss_rel_y;

// microSD
// v1.5.5c: Create idea 3.3 V module: PCB 18 x 18, card socket overhangs 2 mm at -X (20 mm total)
microsd_l=18;            // PCB length X (socket side = -X, pin row = +X)
microsd_w=18;            // PCB width Y
microsd_pcb_t=1.6;
microsd_h=4;             // PCB + socket (mock only, without headers)
microsd_socket_over=2;   // socket overhang beyond PCB edge at -X
// Pin-Reihe: Abstand Mitte ab PCB-Kante -X, Freiraum fuer 1 mm Loetstummel darunter
microsd_pin_x=16.9;      // [14:0.1:17.5]
microsd_pin_free=3.0;    // [2:0.5:5]  free strip width around the pin row
// Hoehe Auflage ueber Brueckenplatte (>= Loetstummel 1 mm + Luft; hoeher = Klammern federn besser)
microsd_rest_h=5.0;      // [2:0.5:8]
// Klammern
microsd_clip_w=5.0;      // [3:0.5:8]
microsd_clip_t=1.0;      // [0.8:0.1:1.6]
microsd_clip_hook=0.6;   // [0.3:0.1:1.0]
microsd_clip_gap=0.15;   // [0:0.05:0.4]
// v1.5.5: moved clear of the power jack (was x=11, y=100)
// v1.5.5c: x = PCB edge at the socket side; 14 leaves ~9 mm finger room to the left wall
microsd_x=14; // [8:0.5:30]
microsd_y=88; // [80:0.5:100]
microsd_z=bridge_z+bridge_t+microsd_rest_h;   // PCB underside

/* [Heltec V4 + GPS + microSD (Bruecke v4)] */
// ==============================
// HELTEC WiFi LoRa 32 V4.2 (datasheet p.16)
// local coords: x from the USB-C end, y from one long edge, z=0 at PCB underside
// ==============================
hv4_l=51.69;
hv4_w=25.40;
hv4_pcb_t=1.6;
hv4_top_h=5.5;        // display + cover above PCB top (10.70-5.50+... see p.16 side view)
hv4_bot_h=3.6;        // parts below the PCB underside (10.70-7.10)
hv4_pin_drop=8.5;     // header pin tips below PCB underside (15.60-7.10)
hv4_pin_x0=4.79;      // first header pin centre from USB-C end
hv4_pin_n=18;
hv4_pin_pitch=2.54;
hv4_row_y=1.27;       // pin row centre from each long edge (25.40-22.86)/2
hv4_nose=3.81;        // 45 deg chamfer at the antenna end
// Lage im Gehaeuse (linke untere Ecke der Platine, USB-C zeigt nach -X / linke Wand)
hv4_x=18;             // [10:0.5:40]  (v1.6.0b: 18, room for GPS plug)
hv4_y=81;             // [79.5:0.5:88]
// PCB-Unterseite ueber Brueckenplatte (>= Bauteile unten 3.6 mm)
hv4_rest_h=4.0;       // [3.6:0.1:8]
// Auflageleisten unter der Platine (innen neben den Stiftreihen, Bereich in x)
hv4_rail_x0=8;        // [4:0.5:20]
hv4_rail_x1=38;       // [25:0.5:46]
hv4_rail_w=1.8;       // [1.2:0.1:3]
// Klammern
hv4_clip_w=3.0;       // [2:0.5:6]
hv4_clip_t=1.2;       // [0.8:0.1:2]
hv4_clip_hook=0.6;    // [0.3:0.1:1.2]
hv4_clip_gap=0.2;     // [0:0.05:0.5]

// ==============================
// externes GPS-Modul 18 x 16 x 6 mm, Patch-Antenne (1.5 mm) auf der Unterseite.
// v1.6.0b: Einbau KOPFUEBER - Antenne zeigt nach oben (Himmel/Deckel), Bauteile und
// Stecker nach unten. Auflage nur an den Platinenkanten, Stecker zeigt zum Heltec.
// ==============================
gps_l=18;             // [10:0.5:30]  in X
gps_w=16;             // [10:0.5:30]  in Y
gps_h_total=6.0;      // [3:0.5:10]
gps_ant_h=1.5;        // [0.5:0.1:4]  Patch-Antenne
gps_pcb_t=1.0;        // [0.8:0.1:1.6]
gps_comp_h=gps_h_total-gps_ant_h-gps_pcb_t;   // 3.5 = Bauteile/Stecker (zeigen nach unten)
gps_conn_zone=5.0;    // [3:0.5:8]  Steckerbereich ab der Kante zum Heltec (keine Auflage)
gps_ledge_w=0.8;      // [0.5:0.1:1.5]  Auflage unter den Platinenkanten
gps_lift=2.0;         // [0:0.5:5]  zusaetzliche Hoehe (laengere, elastischere Klammern)
gps_gap=8;            // [2:0.5:15]  Abstand zur Heltec-Spitze (Platz fuer Stecker + Kabel)
gps_clip_w=4.0;
gps_clip_t=1.0;
gps_clip_hook=0.6;
gps_clip_gap=0.15;
gps_rest_h=gps_comp_h+0.3+gps_lift;          // plate top -> GPS PCB (component side)

// ==============================
// microSD (Create idea 18 x 18) - neue Lage am rechten Ende, Kartenschlitz zur rechten Wand
// ==============================
sd4_x=100;            // [94:0.5:106]  PCB-Kante auf der Pin-Seite (links)
sd4_y=84;             // [80:0.5:105]
// v1.6.0c: Kabeldurchfuehrung fuer die SD-Anschlusskabel (3 x 5 mm), in Verlaengerung
// der Pin-Reihe hinter dem SD-Leser (Richtung Rueckwand)
sd4_cable_l=3;        // [2:0.5:8]   in X
sd4_cable_w=10;       // [3:0.5:15]  in Y (v1.6.0d: 10, was 5)
sd4_cable_gap=1.5;    // [0.5:0.5:5] Abstand zur SD-Platinenkante

// derived
hv4_pcb_z=bridge_z+bridge_t+hv4_rest_h;      // PCB underside, absolute
gps_x=hv4_x+hv4_l+gps_gap;
gps_y=hv4_y+(hv4_w-gps_w)/2;
gps_z=bridge_z+bridge_t+gps_rest_h;
sd4_z=bridge_z+bridge_t+microsd_rest_h;

/* [Rueckwand / Oese / Badge] */
// ==============================
// REAR INTERFACES / SUSPENSION
// ==============================
sma_hole_d=6.5;
sma_x=105; // [10:0.5:120]
sma_z=45; // [10:0.5:50]

// v1.5.4: push-button next to the LoRa SMA bulkhead, same height
pushbtn_hole_d=6.7; // [3:0.1:16]
// Abstand Mitte SMA -> Mitte Druckschalter [mm]
// positiv = rechts neben SMA von aussen auf die Rueckwand gesehen (= Richtung X=0)
pushbtn_from_sma=10; // [-30:0.5:30]
pushbtn_x=sma_x-pushbtn_from_sma;
pushbtn_z=sma_z;

// v1.5.3: power connector, was 12.2
switch_hole_d=11; // [6:0.1:16]
switch_x=25; // [10:0.5:120]
switch_z=43; // [10:0.5:50]

// Reinforced drone-suspension eye on rear/upper side
eye_x=65; // [20:0.5:110]
eye_outer_d=30;
// Abstand Oesen-Oberkante unter Gehaeusekante (Deckel-Auflage) [mm]
eye_top_clearance=1; // [0:0.5:10]
// v1.5.3: eye_z now derived - was 46 (eye top at 61 > base_h 58, collided with lid)
eye_z=base_h-eye_outer_d/2-eye_top_clearance;
eye_hole_d=12;
eye_depth=9;
eye_neck_w=34;
eye_neck_h=16;

// rear contrasting-color badge recess / insert
badge_l=78;
badge_h=24;
badge_t=1.2;
badge_raise=0.9;
badge_embed=0.40;       // artwork keys 0.40 mm into the background plate
badge_recess_d=0.85;
badge_x=(case_l-badge_l)/2;
// v1.5.3: was 7.5 - lowered so badge recess stays clear of the lowered eye neck
badge_z=3; // [3:0.5:30]

assert(eye_z+eye_outer_d/2<=base_h, "Suspension eye protrudes above base rim - lid would not seat");
assert(badge_z+badge_h<=eye_z-eye_outer_d/2+0.01, "Rear badge recess overlaps suspension-eye neck");

// ==============================
// HELPERS
// (everything below is geometry - Customizer stops reading here)
// ==============================
module rrect2(l,w,r){
    hull(){
        for(x=[r,l-r]) for(y=[r,w-r]) translate([x,y]) circle(r=r);
    }
}
module rbox(l,w,h,r){
    linear_extrude(height=h) rrect2(l,w,r);
}
module body_lugs(h){
    for(c=lug_centers) translate([c[0],c[1],0]) cylinder(r=lug_r,h=h);
}
module outer_body(h){
    union(){ rbox(case_l,case_w,h,corner_r); body_lugs(h); }
}
module inner_void(z0=0,h=100){
    translate([wall,wall,z0])
        rbox(case_l-2*wall,case_w-2*wall,h,max(1,corner_r-wall));
}
module gasket_groove(){
    difference(){
        translate([seal_offset,seal_offset,base_h-seal_groove_d])
            rbox(case_l-2*seal_offset,case_w-2*seal_offset,
                 seal_groove_d+0.2,corner_r-seal_offset/2);
        translate([seal_offset+seal_groove_w,seal_offset+seal_groove_w,
                   base_h-seal_groove_d-0.1])
            rbox(case_l-2*(seal_offset+seal_groove_w),
                 case_w-2*(seal_offset+seal_groove_w),
                 seal_groove_d+0.4,
                 max(0.8,corner_r-seal_offset/2-seal_groove_w));
    }
}
module base_insert_pockets(){
    for(c=lug_centers)
        translate([c[0],c[1],base_h-lid_insert_depth])
            cylinder(d=lid_insert_d,h=lid_insert_depth+0.5);
}
module lid_screw_holes(){
    for(c=lug_centers)
        translate([c[0],c[1],-0.5]) cylinder(d=lid_screw_clear,h=lid_t+1);
}

// ==============================
// GC SUPPORTS
// ==============================
module gc_support_pads(){
    // v1.5.4: round standoffs with locating pin on the measured PCB holes
    for(p=gc_holes)
        translate([p[0],p[1],0])
            difference(){
                union(){
                    translate([0,0,floor_t-0.3])
                        cylinder(d=gc_standoff_d,h=gc_standoff_h-floor_t+0.3);
                    translate([0,0,gc_standoff_h-0.01])
                        cylinder(d=gc_pin_d,h=gc_pin_h+0.01);
                }
                translate([0,0,gc_standoff_h+gc_pin_h-gc_screw_depth])
                    cylinder(d=gc_screw_d,h=gc_screw_depth+0.1);
            }
}

// ==============================
// SHIELD MOUNTS — FIXED 97 mm CENTERS
// ==============================
module shield_mount_rails(){
    // v1.5.4: the two 90 mm support rails were removed on request;
    // only the four 10 x 10 mm insert pads remain.
    // (rail parameters above are kept for reference but no longer used)

    // Four 10 x 10 mm insert lands at the measured 97 mm X hole centers.
    // The generous Y pad size lets the real Shield hole act as the drilling /
    // heat-set guide without relying on an unmeasured Y-hole coordinate.
    for(px=[shield_hole_x1,shield_hole_x2])
        for(py=[shield_insert_y1,shield_insert_y2])
            translate([px-shield_insert_pad/2,
                       py-shield_insert_pad/2,
                       floor_t-0.3])
                cube([shield_insert_pad,
                      shield_insert_pad,
                      shield_board_z-floor_t+0.3]);
}

// ==============================
// DIVIDER CABLE WINDOWS
// ==============================
module divider_windows(){
    for(x=[divider_hole1_x,divider_hole2_x])
        translate([x,divider_y-0.5,divider_hole_z])
            cube([divider_hole,divider_t+1.0,divider_hole]);
}

// ==============================
// SERVICE BRIDGE SUPPORTS
// ==============================
module bridge_posts_base(){
    for(p=bridge_posts)
        translate([p[0],p[1],floor_t-0.3])
            difference(){
                cylinder(r=bridge_post_r,h=bridge_z-floor_t+0.3);
                translate([0,0,bridge_z-floor_t-7+0.3])
                    cylinder(d=2.6,h=7.5);
            }
}
module bridge_holes(){
    for(p=bridge_posts)
        translate([p[0]-bridge_x,p[1]-bridge_y,-0.4])
            cylinder(d=bridge_hole_d,h=bridge_t+1);
}

// ==============================
// BETA WINDOW
// ==============================
module beta_wall_opening(){
    translate([beta_x,-1,beta_z]) cube([beta_l,wall+2,beta_h]);
}
module beta_membrane_recess(){
    translate([beta_x-beta_frame,-0.05,beta_z-beta_frame])
        cube([beta_l+2*beta_frame,beta_recess+0.1,beta_h+2*beta_frame]);
}
module beta_insert_holes(){
    for(x=[beta_x-beta_frame+1.5,beta_x+beta_l+beta_frame-1.5])
        translate([x,wall+0.1,beta_z+beta_h/2])
            rotate([90,0,0]) cylinder(d=insert_d,h=wall+0.2);
}

// ==============================
// REINFORCED SUSPENSION EYE
// ==============================
module suspension_eye_positive(){
    union(){
        // annular outer body before subtraction
        translate([eye_x,case_w+eye_depth,eye_z])
            rotate([90,0,0])
                cylinder(d=eye_outer_d,h=eye_depth+wall);
        // broad neck into rear wall
        translate([eye_x-eye_neck_w/2,case_w-wall,eye_z-eye_outer_d/2])
            cube([eye_neck_w,eye_depth+wall,eye_neck_h]);
        // side gussets
        hull(){
            translate([eye_x-eye_outer_d/2+2,case_w-wall,eye_z-eye_outer_d/2])
                cube([4,wall+2,5]);
            translate([eye_x-eye_neck_w/2,case_w+eye_depth-2,eye_z-eye_outer_d/2])
                cube([4,2,eye_neck_h]);
        }
        hull(){
            translate([eye_x+eye_outer_d/2-6,case_w-wall,eye_z-eye_outer_d/2])
                cube([4,wall+2,5]);
            translate([eye_x+eye_neck_w/2-4,case_w+eye_depth-2,eye_z-eye_outer_d/2])
                cube([4,2,eye_neck_h]);
        }
    }
}
module suspension_eye_hole(){
    translate([eye_x,case_w+eye_depth+1,eye_z])
        rotate([90,0,0])
            cylinder(d=eye_hole_d,h=eye_depth+wall+2);
}

// ==============================
// REAR BADGE
// ==============================
function arcpts(r,a1,a2,n=18) =
    [for(i=[0:n]) [r*cos(a1+(a2-a1)*i/n), r*sin(a1+(a2-a1)*i/n)]];

module annular_sector(r1,r2,a1,a2,n=18){
    polygon(concat(arcpts(r2,a1,a2,n),
                   [for(i=[n:-1:0])
                       [r1*cos(a1+(a2-a1)*i/n),
                        r1*sin(a1+(a2-a1)*i/n)]]));
}

module radiation_symbol_2d(){
    union(){
        circle(r=2.7);
        for(a=[90,210,330])
            rotate(a) annular_sector(5.3,11.2,-28,28,16);
    }
}

module badge_artwork_2d(){
    union(){
        translate([-badge_l/2+15,0])
            radiation_symbol_2d();

        // Compact label, centered in the free right-hand half.
        translate([10,0])
            text("IceGeiger",   // v1.6.1: same label/size as badge v1.5.3 (was IceDrone)
                 size=6.0,
                 halign="center",
                 valign="center",
                 font="Liberation Sans:style=Bold");
    }
}

// Background plate for ACE color 1.
// A shallow pocket keys the second-color artwork into the plate.
module rear_badge_base(){
    difference(){
        linear_extrude(height=badge_t)
            offset(r=1.2)
                square([badge_l-2.4,badge_h-2.4],center=true);

        translate([0,0,badge_t-badge_embed])
            linear_extrude(height=badge_embed+0.05)
                badge_artwork_2d();
    }
}

// Radiation symbol + IceGeiger for ACE color 2.
// The bottom 0.40 mm sits inside the matching base pocket,
// while 0.90 mm remains raised above the base.
module rear_badge_logo_text(){
    translate([0,0,badge_t-badge_embed])
        linear_extrude(height=badge_embed+badge_raise)
            badge_artwork_2d();
}

// Combined geometry for one-color fallback / fit checking.
module rear_badge(){
    union(){
        rear_badge_base();
        rear_badge_logo_text();
    }
}

// Colorized preview only. Export BASE and LOGO_TEXT as separate meshes for ACE.
module rear_badge_2color(){
    color([0.06,0.06,0.06]) rear_badge_base();
    color([1.0,0.78,0.0]) rear_badge_logo_text();
}

module badge_recess(){
    // shallow external recess in rear wall
    translate([badge_x,case_w-badge_recess_d,badge_z])
        cube([badge_l,badge_recess_d+0.2,badge_h]);
}

// ==============================
// BASE
// ==============================
module base(){
    difference(){
        union(){
            difference(){
                outer_body(base_h);
                inner_void(floor_t,base_h+2);
            }
            translate([wall,divider_y,floor_t])
                cube([case_l-2*wall,divider_t,base_h-floor_t-4]);

            gc_support_pads();
            shield_mount_rails();
            bridge_posts_base();
            suspension_eye_positive();
        }

        gasket_groove();
        base_insert_pockets();
        divider_windows();

        beta_wall_opening();
        beta_membrane_recess();
        beta_insert_holes();

        suspension_eye_hole();
        badge_recess();

        // rear-wall LoRa SMA bulkhead
        translate([sma_x,case_w+0.5,sma_z])
            rotate([90,0,0]) cylinder(d=sma_hole_d,h=wall+2);

        // rear-wall push-button, 6.7 mm, 10 mm beside SMA (v1.5.4)
        translate([pushbtn_x,case_w+0.5,pushbtn_z])
            rotate([90,0,0]) cylinder(d=pushbtn_hole_d,h=wall+2);

        // rear-wall power connector / switch, 11 mm (v1.5.3, was 12.2)
        translate([switch_x,case_w+0.5,switch_z])
            rotate([90,0,0]) cylinder(d=switch_hole_d,h=wall+2);

        // 11 mm battery-shield power / charging feed-through on right wall
        translate([case_l+0.5,battery_feed_y,battery_feed_z])
            rotate([0,90,0]) cylinder(d=battery_feed_d,h=wall+2);
    }
}

// ==============================
// LID
// ==============================
module lcd_standoffs(){
    // 4 standoffs below the lid underside (z<0), relieved where the bezel sits
    difference(){
        for(h=lcd_holes_local) let(c=lcd_pt(h))
            translate([c[0],c[1],-lcd_bezel_h])
                cylinder(d=lcd_standoff_d,h=lcd_bezel_h+0.01);
        for(r=[lcd_bezel, lcd_pins_zone, lcd_tab_zone])
            translate([r[0]-lcd_bezel_clear,r[1]-lcd_bezel_clear,-lcd_bezel_h-1])
                cube([r[2]-r[0]+2*lcd_bezel_clear,
                      r[3]-r[1]+2*lcd_bezel_clear,lcd_bezel_h+1]);
    }
}

// v1.5.6c: lid in print orientation - outer (top) face flat on the bed,
// LCD standoffs and seal lip pointing up. Use this for STL export / slicing.
module lid_print(){
    translate([0,case_w,lid_t]) rotate([180,0,0]) lid();
}

module lid(){
    difference(){
        union(){
            outer_body(lid_t);
            lcd_standoffs();
            translate([seal_offset+0.25,seal_offset+0.25,-0.4])
                difference(){
                    rbox(case_l-2*(seal_offset+0.25),
                         case_w-2*(seal_offset+0.25),
                         0.8,corner_r-seal_offset/2);
                    translate([seal_groove_w-0.15,seal_groove_w-0.15,-0.1])
                        rbox(case_l-2*(seal_offset+seal_groove_w+0.10),
                             case_w-2*(seal_offset+seal_groove_w+0.10),
                             1,
                             max(0.8,corner_r-seal_offset/2-seal_groove_w));
                }
        }

        lid_screw_holes();

        // v1.5.6: pilot holes of the LCD standoffs
        for(h=lcd_holes_local) let(c=lcd_pt(h))
            translate([c[0],c[1],-lcd_bezel_h-0.1])
                cylinder(d=lcd_screw_pilot,h=lcd_screw_depth+0.1,$fn=24);

        // GC LCD + internal rebate for 1 mm polycarbonate
        translate([gc_lcd_x,gc_lcd_y,-1])
            cube([gc_lcd_l,gc_lcd_w,lid_t+2]);
        translate([gc_lcd_x-3,gc_lcd_y-3,-0.1])
            cube([gc_lcd_l+6,gc_lcd_w+6,1.2]);

        // Tracker display + internal rebate (v1.5.5d: switchable, off for now)
        if(lid_tracker_window){
            translate([tracker_display_x,tracker_display_y,-1])
                cube([tracker_display_l,tracker_display_w,lid_t+2]);
            translate([tracker_display_x-3,tracker_display_y-3,-0.1])
                cube([tracker_display_l+6,tracker_display_w+6,1.2]);
        }
    }
}

// ==============================
// SERVICE BRIDGE
// ==============================
module service_bridge(){
    // v1.5.5: local frame = bridge origin; tracker/microSD coordinates converted
    tx=tracker_x-bridge_x;
    ty=tracker_y-bridge_y;
    rest_h=tracker_pcb_z-(bridge_z+bridge_t);        // plate top -> PCB underside
    clip_top=rest_h+tracker_pcb_t+tracker_clip_gap;   // above plate top
    win_lip=(tracker_l-tracker_pin_window_l)/2;       // PCB overlap on each rest
    sx=microsd_x-bridge_x;
    sy=microsd_y-bridge_y;

    difference(){
        union(){
            // plate
            rbox(bridge_l,bridge_w,bridge_t,2.2);

            // 4 end rests: narrow ledges under both PCB short ends, split in the
            // middle so a USB-C plug fits; lip under PCB = (tracker_l-window)/2
            for(side=[0,1]){
                rx = side==0 ? tx-tracker_rest_out
                             : tx+tracker_l-win_lip;
                for(ry=[[ty+0.4, ty+tracker_w/2-tracker_rest_gap/2],
                        [ty+tracker_w/2+tracker_rest_gap/2, ty+tracker_w-0.4]])
                    translate([rx,ry[0],bridge_t-0.01])
                        cube([tracker_rest_out+win_lip,ry[1]-ry[0],rest_h+0.01]);
            }

            // 4 snap clips on the long edges, next to the rests
            for(ex=[tx+6, tx+tracker_l-6-tracker_clip_w]){
                // front edge (toward divider): arm outside, hook toward +Y
                translate([ex,ty-tracker_clip_gap-tracker_clip_t,-0.0])
                    tracker_clip(clip_top, +1);
                // rear edge: arm outside, hook toward -Y
                translate([ex,ty+tracker_w+tracker_clip_gap,0])
                    tracker_clip(clip_top, -1);
            }

            // microSD cradle (v1.5.5c): solid rest pad, pin row left free for the
            // 1 mm solder stubs, end stops at both ends, 2 snap clips per long edge
            sd_pad_l=microsd_pin_x-microsd_pin_free/2;
            translate([sx,sy,bridge_t-0.01])
                cube([sd_pad_l,microsd_w,microsd_rest_h+0.01]);
            // stop at +X (pin side): rises to PCB top, outside the PCB
            translate([sx+microsd_l+0.15,sy,bridge_t-0.01])
                cube([1.2,microsd_w,microsd_rest_h+microsd_pcb_t+0.01]);
            // stop at -X (socket side): only up to PCB top so the card path stays free
            translate([sx-0.15-1.2,sy,bridge_t-0.01])
                cube([1.2,microsd_w,microsd_rest_h+microsd_pcb_t+0.01]);
            for(ex=[sx+2, sx+microsd_l-2-microsd_clip_w-microsd_pin_free]){
                translate([ex,sy-microsd_clip_gap-microsd_clip_t,0])
                    snap_clip(microsd_clip_w,microsd_clip_t,microsd_clip_hook,
                              bridge_t+microsd_rest_h+microsd_pcb_t+microsd_clip_gap,+1);
                translate([ex,sy+microsd_w+microsd_clip_gap,0])
                    snap_clip(microsd_clip_w,microsd_clip_t,microsd_clip_hook,
                              bridge_t+microsd_rest_h+microsd_pcb_t+microsd_clip_gap,-1);
            }
        }

        bridge_holes();

        // open window under the tracker: header pins and wiring pass through
        translate([tx+win_lip,ty+0.4,-0.2])
            cube([tracker_pin_window_l,tracker_w-0.8,bridge_t+0.4]);
    }
}

// single snap clip; origin = arm outer-bottom corner, dir=+1 hook toward +Y
module tracker_clip(clip_top, dir){
    snap_clip(tracker_clip_w,tracker_clip_t,tracker_clip_hook,bridge_t+clip_top,dir);
}

// generic snap clip: origin = arm corner at plate bottom, arm_h = underside of hook,
// dir=+1 hook points +Y, dir=-1 hook points -Y
module snap_clip(w,t,hook,arm_h,dir){
    hook_h=1.2;
    cube([w,t,arm_h]);
    hx = dir>0 ? t : -hook;
    translate([0,hx,arm_h])
        hull(){
            translate([0, dir>0?0:hook-0.01, 0]) cube([w,0.01,hook_h]);
            cube([w,hook,0.01]);
        }
    translate([0,0,arm_h-0.01]) cube([w,t,hook_h]);
}

// ==============================
// SERVICE BRIDGE v4 (Heltec V4 + GPS + microSD)
// ==============================
// microSD cradle in module-local coords: socket side at x=0, pin row near x=microsd_pin_x
module sd_cradle_local(){
    sd_pad_l=microsd_pin_x-microsd_pin_free/2;
    translate([0,0,bridge_t-0.01]) cube([sd_pad_l,microsd_w,microsd_rest_h+0.01]);
    translate([microsd_l+0.15,0,bridge_t-0.01])
        cube([1.2,microsd_w,microsd_rest_h+microsd_pcb_t+0.01]);
    translate([-0.15-1.2,0,bridge_t-0.01])
        cube([1.2,microsd_w,microsd_rest_h+microsd_pcb_t+0.01]);
    for(ex=[2, microsd_l-2-microsd_clip_w-microsd_pin_free]){
        translate([ex,-microsd_clip_gap-microsd_clip_t,0])
            snap_clip(microsd_clip_w,microsd_clip_t,microsd_clip_hook,
                      bridge_t+microsd_rest_h+microsd_pcb_t+microsd_clip_gap,+1);
        translate([ex,microsd_w+microsd_clip_gap,0])
            snap_clip(microsd_clip_w,microsd_clip_t,microsd_clip_hook,
                      bridge_t+microsd_rest_h+microsd_pcb_t+microsd_clip_gap,-1);
    }
}

// end clip: hook points toward -X (onto the PCB end face), origin = arm corner
module snap_clip_x(w,t,hook,arm_h){
    rotate([0,0,90]) snap_clip(w,t,hook,arm_h,+1);
}

module service_bridge_v4(){
    hx=hv4_x-bridge_x;  hy=hv4_y-bridge_y;
    gx=gps_x-bridge_x;  gy=gps_y-bridge_y;
    sx=sd4_x-bridge_x;  sy=sd4_y-bridge_y;
    clip_top_h=bridge_t+hv4_rest_h+hv4_pcb_t+hv4_clip_gap;
    pin_x1=hv4_pin_x0+(hv4_pin_n-1)*hv4_pin_pitch;
    win_x0=hv4_pin_x0-1.0;
    win_x1=pin_x1+1.0;
    gps_top_h=bridge_t+gps_rest_h+gps_pcb_t+gps_clip_gap;   // hook sits on the PCB (antenna side)

    difference(){
        union(){
            rbox(bridge_l,bridge_w,bridge_t,2.2);

            // --- Heltec: two support rails just inside the header rows
            for(ry=[hv4_row_y+1.1, hv4_w-hv4_row_y-1.1-hv4_rail_w])
                translate([hx+hv4_rail_x0, hy+ry, bridge_t-0.01])
                    cube([hv4_rail_x1-hv4_rail_x0, hv4_rail_w, hv4_rest_h+0.01]);
            // end stops at the USB-C end (corners only, USB-C plug stays free)
            for(ry=[0, hv4_w-4])
                translate([hx-0.2-1.2, hy+ry, bridge_t-0.01])
                    cube([1.2, 4, hv4_rest_h+hv4_pcb_t+0.01]);
            // clips on the long edges at the USB-C end (outside the pin rows)
            translate([hx+0.5, hy-hv4_clip_gap-hv4_clip_t, 0])
                snap_clip(hv4_clip_w,hv4_clip_t,hv4_clip_hook,clip_top_h,+1);
            translate([hx+0.5, hy+hv4_w+hv4_clip_gap, 0])
                snap_clip(hv4_clip_w,hv4_clip_t,hv4_clip_hook,clip_top_h,-1);
            // clips on the antenna end face (flat part of the nose), clear of the IPEX
            for(cy=[hv4_nose+1.2, hv4_w-hv4_nose-1.2-hv4_clip_w])
                translate([hx+hv4_l+hv4_clip_gap+hv4_clip_t, hy+cy, 0])
                    snap_clip_x(hv4_clip_w,hv4_clip_t,hv4_clip_hook,clip_top_h);

            // --- GPS module (upside down): edge ledges, connector side (toward Heltec) open
            for(ly=[0, gps_w-gps_ledge_w])
                translate([gx+gps_conn_zone, gy+ly, bridge_t-0.01])
                    cube([gps_l-gps_conn_zone, gps_ledge_w, gps_rest_h+0.01]);
            translate([gx+gps_l-gps_ledge_w, gy, bridge_t-0.01])
                cube([gps_ledge_w, gps_w, gps_rest_h+0.01]);
            // end stop beyond the far short edge
            translate([gx+gps_l+0.15, gy+2, bridge_t-0.01])
                cube([1.2, gps_w-4, gps_rest_h+gps_pcb_t+0.01]);
            for(ex=[gx+1.5, gx+gps_l-1.5-gps_clip_w]){
                translate([ex, gy-gps_clip_gap-gps_clip_t, 0])
                    snap_clip(gps_clip_w,gps_clip_t,gps_clip_hook,gps_top_h,+1);
                translate([ex, gy+gps_w+gps_clip_gap, 0])
                    snap_clip(gps_clip_w,gps_clip_t,gps_clip_hook,gps_top_h,-1);
            }

            // --- microSD, mirrored: card slot toward +X (right wall)
            translate([sx+microsd_l, sy, 0]) mirror([1,0,0]) sd_cradle_local();
        }

        bridge_holes();

        // v1.6.0c: cable pass-through for the microSD wires, centred on the pin row
        // (pin row x = PCB edge on the pin side + (microsd_l - microsd_pin_x) after mirroring)
        translate([sx+(microsd_l-microsd_pin_x)-sd4_cable_l/2,
                   sy+microsd_w+microsd_clip_gap+sd4_cable_gap, -0.2])
            cube([sd4_cable_l, sd4_cable_w, bridge_t+0.4]);

        // Heltec: slots for both header rows + centre opening for bottom parts
        for(ry=[-0.6, hv4_w-hv4_row_y-1.0])
            translate([hx+win_x0, hy+ry, -0.2])
                cube([win_x1-win_x0, hv4_row_y+1.6, bridge_t+0.4]);
        translate([hx+win_x0, hy+hv4_row_y+1.1+hv4_rail_w+0.4, -0.2])
            cube([win_x1-win_x0, hv4_w-2*(hv4_row_y+1.1+hv4_rail_w+0.4), bridge_t+0.4]);
    }
}

module mock_hv4(){
    z=hv4_pcb_z;
    color([0.05,0.05,0.05,0.8]) translate([hv4_x,hv4_y,z]) cube([hv4_l,hv4_w,hv4_pcb_t]);
    color("deepskyblue") translate([hv4_x+14,hv4_y+5,z+hv4_pcb_t]) cube([30,15,hv4_top_h-hv4_pcb_t]);
    color("silver") translate([hv4_x-1,hv4_y+hv4_w/2-4.5,z+hv4_pcb_t]) cube([7.5,9,3.2]);
    color([0.75,0.75,0.75,0.7]) for(ry=[hv4_row_y-0.3, hv4_w-hv4_row_y-0.3])
        translate([hv4_x+hv4_pin_x0-0.3,hv4_y+ry,z-hv4_pin_drop])
            cube([(hv4_pin_n-1)*hv4_pin_pitch+0.6,0.6,hv4_pin_drop]);
}
module mock_gps(){
    // upside down: components hang below the PCB, patch antenna on top
    color("darkgreen") translate([gps_x,gps_y,gps_z]) cube([gps_l,gps_w,gps_pcb_t]);
    color("silver") translate([gps_x+6,gps_y+1.5,gps_z-2.4]) cube([11,13,2.4]);
    color("white") translate([gps_x,gps_y+1,gps_z-gps_comp_h]) cube([4,gps_w-2,gps_comp_h]);
    color("tan") translate([gps_x+1.5,gps_y+1,gps_z+gps_pcb_t]) cube([15,14,gps_ant_h]);
}
module mock_sd4(){
    color("royalblue") translate([sd4_x,sd4_y,sd4_z]) cube([microsd_l,microsd_w,microsd_pcb_t]);
    color("silver") translate([sd4_x+microsd_l-14+microsd_socket_over,sd4_y+1,sd4_z+microsd_pcb_t])
        cube([14,14,microsd_h-microsd_pcb_t]);
}
module layout_v4(){
    color([0.76,0.78,0.80,0.18]) base();
    mock_gc();
    mock_shield();
    color([0.95,0.55,0.05,0.75]) translate([bridge_x,bridge_y,bridge_z]) service_bridge_v4();
    mock_hv4(); mock_gps(); mock_sd4();
}

// ==============================
// BETA CAP
// ==============================
module beta_cap(){
    cap_l=beta_l+2*beta_frame+2;
    cap_h=beta_h+2*beta_frame+2;
    difference(){
        union(){
            cube([cap_l,beta_cap_t,cap_h]);
            translate([1,beta_cap_t,1])
                cube([cap_l-2,1,cap_h-2]);
        }
        for(x=[2.5,cap_l-2.5])
            translate([x,-0.5,cap_h/2])
                rotate([-90,0,0])
                    cylinder(d=m3_clear,h=beta_cap_t+2);
    }
}

// ==============================
// BETA CLIP COVER (v1.6.1)
// ==============================
// in case coordinates (front wall y=0 outer face, +y into the case)
module beta_clip_cover(){
    rx0=beta_x-beta_frame;  rx1=beta_x+beta_l+beta_frame;   // recess x
    rz0=beta_z-beta_frame;  rz1=beta_z+beta_h+beta_frame;   // recess z
    rec_back=-0.05+beta_recess+0.1;                          // recess bottom (y)
    union(){
        // insert that fills the recess (flush) ...
        translate([rx0+bcov_clear, -0.01, rz0+bcov_clear])
            cube([rx1-rx0-2*bcov_clear, rec_back-bcov_clear+0.01, rz1-rz0-2*bcov_clear]);
        // ... plus a thin outer flange = grip edge, covers the gap
        translate([rx0-bcov_flange_w, -bcov_flange_t, rz0-bcov_flange_w])
            cube([rx1-rx0+2*bcov_flange_w, bcov_flange_t, rz1-rz0+2*bcov_flange_w]);
        // 2 hooks behind the upper window edge
        y_t0=rec_back-bcov_clear;                 // insert back face
        y_t1=wall+bcov_hook_gap;                  // just behind the inner wall face
        z_top=beta_z+beta_h-0.1;                  // tongue top, 0.1 below window edge
        for(hx=[beta_x+beta_l*0.25, beta_x+beta_l*0.75]){
            // tongue through the window opening
            translate([hx-bcov_hook_w/2, y_t0-0.01, z_top-bcov_hook_t])
                cube([bcov_hook_w, y_t1-y_t0+bcov_hook_t+0.01, bcov_hook_t]);
            // lip reaching up behind the wall
            translate([hx-bcov_hook_w/2, y_t1, z_top-bcov_hook_t])
                cube([bcov_hook_w, bcov_hook_t, bcov_hook_t+0.1+bcov_hook_lip]);
        }
        // friction pins into the existing M3 holes (bottom retention)
        if(bcov_pins)
            for(px=[beta_x-beta_frame+1.5, beta_x+beta_l+beta_frame-1.5])
                translate([px, y_t0-0.01, beta_z+beta_h/2]) rotate([-90,0,0]) {
                    pl=wall-0.3-y_t0;
                    cylinder(d=bcov_pin_d, h=pl, $fn=36);
                    if(bcov_pin_rib>0)
                        for(a=[0,120,240]) rotate([0,0,a])
                            translate([bcov_pin_d/2-0.3,-0.3,0.4])
                                cube([0.3+bcov_pin_rib,0.6,pl-0.8]);
                }
    }
}
// print orientation: outer face (flange) flat on the bed, hooks and pins pointing up
module beta_clip_cover_print(){
    translate([0, beta_z+beta_h+beta_frame+bcov_flange_w, bcov_flange_t])
        rotate([90,0,0]) translate([0,0,0]) beta_clip_cover();
}

// ==============================
// GASKET TEST JIG
// ==============================
module gasket_jig(){
    difference(){
        cube([36,36,6]);
        translate([7,7,6-seal_groove_d])
            difference(){
                cube([22,22,seal_groove_d+0.2]);
                translate([seal_groove_w,seal_groove_w,-0.1])
                    cube([22-2*seal_groove_w,
                          22-2*seal_groove_w,
                          seal_groove_d+0.4]);
            }
    }
}

// ==============================
// MOCK COMPONENTS
// ==============================
module mock_gc(){
    // v1.5.6: GC board without LCD (LCD now sits on the lid) - approx. 20 mm envelope
    color([0.05,0.35,0.65,0.40])
        translate([gc_x,gc_y,gc_z]) cube([gc_l,gc_w,20]);


    color("dimgray")
        translate([tube_x,tube_y,tube_z])
            rotate([0,90,0]) cylinder(d=tube_d,h=tube_l);
}
module mock_shield(){
    color([0.25,0.25,0.25,0.45])
        translate([shield_x+55,shield_y+4,
                   shield_board_z-shield_bottom_component])
            cube([22,14,shield_bottom_component]);

    color([0.05,0.10,0.12,0.50])
        translate([shield_x,shield_y,shield_board_z])
            cube([shield_l,shield_w,shield_pcb_t]);

    for(yc=[cell_y1,cell_y2])
        color([0.1,0.55,0.25,0.72])
            translate([cell_x,yc,cell_z])
                rotate([0,90,0])
                    cylinder(d=cell_d,h=cell_l);
}
module mock_tracker(){
    color([0.04,0.04,0.04,0.70])
        translate([tracker_x,tracker_y,tracker_pcb_z])
            cube([tracker_l,tracker_w,1.6]);

    color([0.75,0.75,0.75,0.65])
        translate([tracker_x,tracker_y,tracker_pcb_z-tracker_pin_drop])
            cube([tracker_l,2,tracker_pin_drop]);

    color([0.75,0.75,0.75,0.65])
        translate([tracker_x,tracker_y+tracker_w-2,
                   tracker_pcb_z-tracker_pin_drop])
            cube([tracker_l,2,tracker_pin_drop]);

    color("deepskyblue")
        translate([tracker_display_x,tracker_display_y,tracker_pcb_z+1.6])
            cube([tracker_display_l,tracker_display_w,5]);

    color("lightgray")
        translate([gnss_x,gnss_y,tracker_pcb_z+1.6])
            cube([gnss_l,gnss_w,7]);
}
module mock_sd(){
    color("royalblue")
        translate([microsd_x,microsd_y,microsd_z])
            cube([microsd_l,microsd_w,microsd_pcb_t]);
    color("silver")
        translate([microsd_x-microsd_socket_over,microsd_y+1,microsd_z+microsd_pcb_t])
            cube([14,14,microsd_h-microsd_pcb_t]);
}
module mock_bridge(){
    color([0.95,0.55,0.05,0.75])
        translate([bridge_x,bridge_y,bridge_z]) service_bridge();
}
module mock_badge(){
    color([1.0,0.85,0.0,0.95])
        translate([badge_x+badge_l/2,case_w+0.3,badge_z+badge_h/2])
            rotate([90,0,180]) rear_badge();
}

// ==============================
// VIEWS / PRINT SET
// ==============================
module mock_lcd(lid_raise=0){
    // LCD hanging under the lid: PCB top at lid underside - bezel height
    zt=base_h+lid_raise-lcd_bezel_h;
    color("green") translate([lcd_x0,lcd_y0,zt-1.6]) cube([lcd_pcb_l,lcd_pcb_w,1.6]);
    color("black") translate([lcd_bezel[0],lcd_bezel[1],zt])
        cube([lcd_bezel[2]-lcd_bezel[0],lcd_bezel[3]-lcd_bezel[1],lcd_bezel_h]);
    // I2C backpack behind the PCB (approx.)
    color([0.1,0.1,0.1]) translate([lcd_x0+5,lcd_y0+2,zt-1.6-12]) cube([42,19,12]);
}

module assembly(lid_raise=0){
    color([0.76,0.78,0.80,0.40]) base();
    mock_gc();
    mock_shield();
    mock_bridge();
    mock_tracker();
    mock_sd();

    color([0.82,0.84,0.86,0.52])
        translate([0,0,base_h+lid_raise]) lid();
    mock_lcd(lid_raise);

    color([0.95,0.65,0.12,0.85])
        translate([beta_x-beta_frame-1,
                   -beta_cap_t-1,
                   beta_z-beta_frame-1])
            beta_cap();

    mock_badge();
}
module layout(){
    color([0.76,0.78,0.80,0.18]) base();
    mock_gc();
    mock_shield();
    mock_bridge();
    mock_tracker();
    mock_sd();
}

// v1.6.1: current build - Heltec V4 + GNSS + microSD on bridge v4, LCD on the lid,
// clip-on beta cover
module assembly_v4(lid_raise=0){
    color([0.76,0.78,0.80,0.40]) base();
    mock_gc();
    mock_shield();
    color([0.95,0.95,0.95,0.85]) translate([bridge_x,bridge_y,bridge_z]) service_bridge_v4();
    mock_hv4(); mock_gps(); mock_sd4();
    color([0.35,0.35,0.37,0.55]) translate([0,0,base_h+lid_raise]) lid();
    mock_lcd(lid_raise);
    color([0.85,0.1,0.15,0.9]) beta_clip_cover();
    mock_badge();
}

module exploded_parts(){
    // Printable parts spread out for documentation.
    color([0.76,0.78,0.80,0.75]) translate([0,0,0]) base();
    color([0.82,0.84,0.86,0.85]) translate([0,0,92]) lid();
    color([0.95,0.55,0.05,0.90]) translate([145,10,28]) service_bridge();
    color([0.95,0.65,0.12,0.90]) translate([-115,25,18]) rotate([90,0,0]) beta_cap();
    color([1.0,0.82,0.0,0.95]) translate([150,85,12]) rear_badge();
    color([0.45,0.65,0.95,0.90]) translate([-70,110,8]) gasket_jig();
}
module rear_view(){
    rotate([0,0,180]) translate([-case_l,-case_w,0]) assembly(0);
}

module printset(){
    base();
    translate([case_l+12,0,0]) lid_print();
    translate([4,case_w+12,0]) service_bridge();
    translate([case_l+20,case_w+12,0]) rotate([90,0,0]) beta_cap();
    translate([case_l+20,case_w+62,0]) gasket_jig();
    translate([4,case_w+58,0]) rear_badge();
}

if(part=="base") base();
else if(part=="lid") lid();
else if(part=="lid_print") lid_print();
else if(part=="service_bridge") service_bridge();
else if(part=="service_bridge_v4") service_bridge_v4();
else if(part=="layout_v4") layout_v4();
else if(part=="assembly_v4") assembly_v4(0);
else if(part=="assembly_v4_open") assembly_v4(45);
else if(part=="beta_cap") beta_cap();
else if(part=="beta_clip_cover") beta_clip_cover();
else if(part=="beta_clip_cover_print") beta_clip_cover_print();
else if(part=="rear_badge") rear_badge();
else if(part=="rear_badge_base") rear_badge_base();
else if(part=="rear_badge_logo_text") rear_badge_logo_text();
else if(part=="rear_badge_2color") rear_badge_2color();
else if(part=="gasket_jig") gasket_jig();
else if(part=="printset") printset();
else if(part=="layout") layout();
else if(part=="exploded") exploded_parts();
else if(part=="rear_view") rear_view();
else assembly(0);
