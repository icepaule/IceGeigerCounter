#!/bin/sh
# Laedt Leaflet 1.9.4 neben die Karte und prueft die offiziellen SRI-Hashes.
set -e
cd "$(dirname "$0")/www" && mkdir -p leaflet && cd leaflet
curl -fsSL -o leaflet.js  https://unpkg.com/leaflet@1.9.4/dist/leaflet.js
curl -fsSL -o leaflet.css https://unpkg.com/leaflet@1.9.4/dist/leaflet.css
check() { [ "$(openssl dgst -sha256 -binary "$1" | openssl base64 -A)" = "$2" ] || { echo "Hash von $1 stimmt nicht" >&2; exit 1; }; }
check leaflet.js  20nQCchB9co0qIjJZRGuk2/Z9VM+kNiyxNV1lvTlZBo=
check leaflet.css p4NxAoJBhIIN+hmNHrzRCf9tD/miZyoHS5obTRR9BMY=
echo "Leaflet ok"
