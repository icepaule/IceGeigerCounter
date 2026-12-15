/* IceGeiger Strahlungskarte (Lovelace-Karte). Zeigt Messpunkte aus der Track-Datenbank farbig nach CPM.
 * Karte:  type: custom:icegeiger-map-card   device: icegeiger-v2   cpm_green: 15   cpm_red: 60
 */
const BASE = "/icegeiger_map";
const CPM_PER_USVH = 151;

function loadScript(src) {
  return new Promise((res, rej) => {
    if (window.L) return res();
    const s = document.createElement("script");
    s.src = src; s.onload = res; s.onerror = () => rej(new Error("Leaflet nicht ladbar"));
    document.head.appendChild(s);
  });
}
const pad = (n) => String(n).padStart(2, "0");
const toLocalInput = (d) => `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}T${pad(d.getHours())}:${pad(d.getMinutes())}`;
const fmtTime = (ts) => new Date(ts * 1000).toLocaleString("de-DE", { dateStyle: "short", timeStyle: "medium" });

class IceGeigerMapCard extends HTMLElement {
  setConfig(config) {
    this._config = Object.assign({ device: "icegeiger-v2", cpm_green: 15, cpm_red: 60, height: 520, gap_s: 300 }, config);
  }
  getCardSize() { return 9; }
  set hass(hass) {
    this._hass = hass;
    if (!this._built) this._build();
  }

  color(cpm) {
    const { cpm_green: lo, cpm_red: hi } = this._config;
    const t = Math.max(0, Math.min(1, (cpm - lo) / (hi - lo)));
    return `hsl(${Math.round(120 * (1 - t))},85%,45%)`;
  }

  async _build() {
    this._built = true;
    const root = this.attachShadow({ mode: "open" });
    root.innerHTML = `
      <link rel="stylesheet" href="${BASE}/leaflet/leaflet.css">
      <style>
        ha-card { overflow: hidden; }
        .bar { display: flex; flex-wrap: wrap; gap: 8px; align-items: end; padding: 12px 16px 4px; }
        .bar label { display: flex; flex-direction: column; font-size: 12px; color: var(--secondary-text-color); }
        .bar input, .bar select { font: inherit; padding: 4px 6px; background: var(--card-background-color); color: var(--primary-text-color);
          border: 1px solid var(--divider-color); border-radius: 6px; }
        .bar button { font: inherit; padding: 6px 10px; border: 1px solid var(--divider-color); border-radius: 6px;
          background: var(--secondary-background-color); color: var(--primary-text-color); cursor: pointer; }
        .bar button.primary { background: var(--primary-color); color: var(--text-primary-color, #fff); border-color: var(--primary-color); }
        #map { height: ${this._config.height}px; margin: 8px 0 0; background: #ddd; }
        .info { display: flex; flex-wrap: wrap; gap: 16px; padding: 8px 16px 12px; font-size: 13px; color: var(--secondary-text-color); align-items: center; }
        .legend { display: flex; align-items: center; gap: 6px; }
        .grad { width: 140px; height: 10px; border-radius: 5px; }
        .err { color: var(--error-color); }
      </style>
      <ha-card header="Strahlung am Fahrweg">
        <div class="bar">
          <label>Tag<select id="day"><option value="">Tag wählen…</option></select></label>
          <label>Von<input id="from" type="datetime-local"></label>
          <label>Bis<input id="to" type="datetime-local"></label>
          <label>Mindest-CPM<input id="min" type="number" min="0" step="1" value="0" style="width:80px"></label>
          <button data-r="today">Heute</button><button data-r="yest">Gestern</button>
          <button data-r="7">7 Tage</button><button data-r="30">30 Tage</button>
          <button class="primary" id="go">Anzeigen</button>
        </div>
        <div id="map"></div>
        <div class="info"><span id="sum">Noch nichts geladen.</span>
          <span class="legend"><span id="lo"></span><span class="grad" id="grad"></span><span id="hi"></span></span></div>
      </ha-card>`;
    const $ = (id) => root.getElementById(id);
    this._el = { day: $("day"), from: $("from"), to: $("to"), min: $("min"), sum: $("sum") };
    const { cpm_green: lo, cpm_red: hi } = this._config;
    $("lo").textContent = `${lo} CPM`;
    $("hi").textContent = `${hi} CPM (${(hi / CPM_PER_USVH).toFixed(2)} µSv/h)`;
    $("grad").style.background = `linear-gradient(90deg, ${this.color(lo)}, ${this.color((lo + hi) / 2)}, ${this.color(hi)})`;

    try { await loadScript(`${BASE}/leaflet/leaflet.js`); } catch (e) { this._el.sum.textContent = e.message; this._el.sum.className = "err"; return; }
    const L = window.L;
    this._map = L.map($("map"), { preferCanvas: true }).setView([48.06, 11.66], 12);
    // HA sendet Referrer-Policy: no-referrer; OpenStreetMap verlangt fuer Kacheln einen Referer (403 sonst). "origin" sendet nur die Adresse von HA.
    L.tileLayer("https://tile.openstreetmap.org/{z}/{x}/{y}.png", { maxZoom: 19, attribution: "© OpenStreetMap", referrerPolicy: "origin" }).addTo(this._map);
    this._layer = L.layerGroup().addTo(this._map);
    new ResizeObserver(() => this._map.invalidateSize()).observe($("map"));

    root.querySelectorAll("button[data-r]").forEach((b) => b.addEventListener("click", () => this._quick(b.dataset.r)));
    $("go").addEventListener("click", () => this._load());
    this._el.day.addEventListener("change", () => {
      if (!this._el.day.value) return;
      const [y, m, d] = this._el.day.value.split("-").map(Number);
      this._el.from.value = toLocalInput(new Date(y, m - 1, d, 0, 0));
      this._el.to.value = toLocalInput(new Date(y, m - 1, d, 23, 59));
      this._load();
    });
    this._loadDays();
    this._quick("today");
  }

  _quick(r) {
    const now = new Date(), start = new Date(now.getFullYear(), now.getMonth(), now.getDate());
    let from = start, to = now;
    if (r === "yest") { from = new Date(start.getTime() - 86400000); to = new Date(start.getTime() - 60000); }
    else if (r === "7") from = new Date(start.getTime() - 6 * 86400000);
    else if (r === "30") from = new Date(start.getTime() - 29 * 86400000);
    this._el.from.value = toLocalInput(from);
    this._el.to.value = toLocalInput(to);
    this._load();
  }

  async _loadDays() {
    try {
      const days = await this._hass.callApi("GET", `icegeiger_map/days?device=${encodeURIComponent(this._config.device)}`);
      for (const d of days) {
        if (!d.with_position) continue;
        const o = document.createElement("option");
        o.value = d.day;
        o.textContent = `${d.day.split("-").reverse().join(".")}  (${d.with_position} Punkte, max ${d.max_cpm} CPM)`;
        this._el.day.appendChild(o);
      }
    } catch (e) { /* Tagesliste ist optional */ }
  }

  async _load() {
    const L = window.L; if (!L) return;
    const start = Math.floor(new Date(this._el.from.value).getTime() / 1000);
    const end = Math.floor(new Date(this._el.to.value).getTime() / 1000);
    if (!(start < end)) { this._el.sum.textContent = "Zeitraum ungültig."; return; }
    this._el.sum.className = ""; this._el.sum.textContent = "Lade…";
    let data;
    try {
      data = await this._hass.callApi("GET", `icegeiger_map/track?device=${encodeURIComponent(this._config.device)}&start=${start}&end=${end}&min_cpm=${parseInt(this._el.min.value || 0, 10)}`);
    } catch (e) { this._el.sum.textContent = "Fehler beim Laden der Messpunkte."; this._el.sum.className = "err"; return; }

    this._layer.clearLayers();
    const pts = data.points, gap = this._config.gap_s, bounds = [];
    let km = 0;
    const tip = (p) => `${fmtTime(p[0])}<br><b>${p[3]} CPM</b> (${(p[3] / CPM_PER_USVH).toFixed(2)} µSv/h)${p[4] === "peak" ? "<br>Spitzenwert (LoRa)" : ""}`;
    for (let i = 0; i < pts.length; i++) {
      const p = pts[i], ll = [p[1], p[2]]; bounds.push(ll);
      const n = pts[i + 1];
      if (n && n[0] - p[0] <= gap && p[4] !== "peak" && n[4] !== "peak") {
        const nl = [n[1], n[2]];
        km += L.latLng(ll).distanceTo(L.latLng(nl)) / 1000;
        L.polyline([ll, nl], { color: this.color((p[3] + n[3]) / 2), weight: 6, opacity: 0.9 }).bindTooltip(tip(p)).addTo(this._layer);
      }
      L.circleMarker(ll, { radius: p[4] === "peak" ? 7 : 3, color: p[4] === "peak" ? "#000" : this.color(p[3]), weight: p[4] === "peak" ? 2 : 1,
        fillColor: this.color(p[3]), fillOpacity: 1 }).bindTooltip(tip(p)).addTo(this._layer);
    }
    if (data.peak) {
      const k = data.peak;
      L.marker([k[1], k[2]], { icon: L.divIcon({ className: "", html: "<div style='font-size:22px'>☢️</div>", iconSize: [24, 24], iconAnchor: [12, 12] }) })
        .bindTooltip(`Höchster Wert im Zeitraum<br>${fmtTime(k[0])}<br><b>${k[3]} CPM</b>`).addTo(this._layer);
    }
    if (bounds.length) this._map.fitBounds(bounds, { padding: [30, 30], maxZoom: 16 });
    const mean = pts.length ? Math.round(pts.reduce((a, p) => a + p[3], 0) / pts.length) : 0;
    this._el.sum.textContent = pts.length
      ? `${data.total} Punkte${data.step > 1 ? ` (jeder ${data.step}. gezeigt)` : ""} · ${km.toFixed(1)} km · Mittel ${mean} CPM · Maximum ${data.peak ? data.peak[3] : "–"} CPM`
      : "Keine Messpunkte mit Position in diesem Zeitraum.";
  }
}
if (!customElements.get("icegeiger-map-card")) customElements.define("icegeiger-map-card", IceGeigerMapCard);
window.customCards = window.customCards || [];
window.customCards.push({ type: "icegeiger-map-card", name: "IceGeiger Strahlungskarte", description: "Messpunkte nach CPM eingefärbt mit Zeitfilter" });
