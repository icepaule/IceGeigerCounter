#!/usr/bin/env bash
# Render PNG previews of Field Case v1.6.1 for the documentation.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SCAD="$ROOT/hardware/v2/field_case_v16/IceGeiger_FieldCase_v1.6.1_COMPLETE.scad"
OUT="$ROOT/docs/v2/images"
mkdir -p "$OUT"

# render <part> <file> [size] [camera]
render(){
  local part="$1" file="$2" size="${3:-1200,900}" cam="${4:-}"
  local args=(-D "part=\"$part\"" --render --colorscheme=Tomorrow --imgsize "$size" -o "$OUT/$file")
  if [[ -n "$cam" ]]; then args+=(--camera "$cam"); fi
  xvfb-run -a openscad "${args[@]}" --autocenter --viewall "$SCAD"
}
# preview (OpenCSG) keeps the part colours of assemblies
preview(){
  local part="$1" file="$2" size="${3:-1400,1000}" cam="${4:-}"
  local args=(-D "part=\"$part\"" --preview --colorscheme=Tomorrow --imgsize "$size" -o "$OUT/$file")
  if [[ -n "$cam" ]]; then args+=(--camera "$cam"); fi
  xvfb-run -a openscad "${args[@]}" --autocenter --viewall "$SCAD"
}

render base               field_case_v161_base.png
render lid_print          field_case_v161_lid.png
render service_bridge_v4  field_case_v161_service_bridge_v4.png
render beta_clip_cover_print field_case_v161_beta_clip_cover.png
preview layout_v4         field_case_v161_internal_layout_v4.png
preview assembly_v4       field_case_v161_assembled.png
preview assembly_v4_open  field_case_v161_assembled_open.png
# rear side: SMA, push button, USB-C charge socket, suspension eye, badge
preview assembly_v4       field_case_v161_assembled_rear.png 1400,1000 "0,0,0,62,0,200,500"

echo "Field Case v1.6.1 previews: OK"
