#!/usr/bin/env bash
# Build all printable STLs of Field Case v1.6.1 (Heltec WiFi LoRa 32 V4 build).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIR="$ROOT/hardware/v2/field_case_v16"
SCAD="$DIR/IceGeiger_FieldCase_v1.6.1_COMPLETE.scad"
OUT="$DIR/stl"
mkdir -p "$OUT"

# part name in the master CAD : STL name suffix
PARTS=(
  "base:BASE"
  "lid_print:LID"
  "service_bridge_v4:SERVICE_BRIDGE_V4"
  "beta_clip_cover_print:BETA_CLIP_COVER"
  "beta_cap:BETA_CAP"
  "rear_badge_base:REAR_BADGE_BASE"
  "rear_badge_logo_text:REAR_BADGE_LOGO_TEXT"
  "gasket_jig:GASKET_JIG"
)

for p in "${PARTS[@]}"; do
  part="${p%%:*}"; name="${p##*:}"
  openscad -D "part=\"$part\"" -o "$OUT/IceGeiger_FieldCase_v1.6.1_${name}.stl" "$SCAD"
done

echo "Field Case v1.6.1 STL build: OK"
