"""IceGeiger Strahlungskarte: liefert Messpunkte aus der Track-Datenbank der Bridge an eine Lovelace-Karte.

Die Datenbank wird nur gelesen. Die Abfragen laufen ueber die angemeldete HA-Sitzung (requires_auth).
"""
from __future__ import annotations

import logging
import sqlite3
from datetime import datetime, timezone
from pathlib import Path
from zoneinfo import ZoneInfo

from aiohttp import web
from homeassistant.components.frontend import add_extra_js_url
from homeassistant.components.http import HomeAssistantView, StaticPathConfig
from homeassistant.core import HomeAssistant
from homeassistant.helpers import config_validation as cv
from homeassistant.helpers.typing import ConfigType

DOMAIN = "icegeiger_map"
DB_PATH = "/share/icegeiger/track.db"
MAX_POINTS = 20000
_LOGGER = logging.getLogger(__name__)

CONFIG_SCHEMA = cv.empty_config_schema(DOMAIN)


def _connect() -> sqlite3.Connection:
    return sqlite3.connect(f"file:{DB_PATH}?mode=ro", uri=True, timeout=5)


def _query_track(device: str, start: int, end: int, min_cpm: int) -> dict:
    with _connect() as db:
        total = db.execute(
            "SELECT COUNT(*) FROM track WHERE device=? AND ts BETWEEN ? AND ? AND lat IS NOT NULL AND cpm>=?",
            (device, start, end, min_cpm),
        ).fetchone()[0]
        step = max(1, -(-total // MAX_POINTS))  # jeden n-ten Punkt, wenn es zu viele sind
        rows = db.execute(
            "SELECT ts,lat,lon,cpm,src,sats FROM (SELECT ts,lat,lon,cpm,src,sats,ROW_NUMBER() OVER (ORDER BY ts) AS n "
            "FROM track WHERE device=? AND ts BETWEEN ? AND ? AND lat IS NOT NULL AND cpm>=?) WHERE (n-1)%?=0 ORDER BY ts",
            (device, start, end, min_cpm, step),
        ).fetchall()
        peak = db.execute(
            "SELECT ts,lat,lon,cpm FROM track WHERE device=? AND ts BETWEEN ? AND ? AND lat IS NOT NULL ORDER BY cpm DESC LIMIT 1",
            (device, start, end),
        ).fetchone()
    return {"points": [list(r) for r in rows], "total": total, "step": step, "peak": list(peak) if peak else None}


def _query_days(device: str, tz: ZoneInfo) -> list:
    off = int(datetime.now(tz).utcoffset().total_seconds())
    with _connect() as db:
        rows = db.execute(
            "SELECT (ts+?)/86400 AS d, COUNT(*), SUM(lat IS NOT NULL), MAX(cpm) FROM track WHERE device=? GROUP BY d ORDER BY d DESC LIMIT 400",
            (off, device),
        ).fetchall()
    return [
        {"day": datetime.fromtimestamp(d * 86400, timezone.utc).strftime("%Y-%m-%d"), "records": n, "with_position": p or 0, "max_cpm": m}
        for d, n, p, m in rows
    ]


class TrackView(HomeAssistantView):
    url = "/api/icegeiger_map/track"
    name = "api:icegeiger_map:track"
    requires_auth = True

    async def get(self, request: web.Request) -> web.Response:
        hass: HomeAssistant = request.app["hass"]
        q = request.query
        try:
            start, end = int(q["start"]), int(q["end"])
            min_cpm = int(q.get("min_cpm", 0))
        except (KeyError, ValueError):
            return self.json_message("start und end (Unix-Sekunden) angeben", 400)
        device = q.get("device", "icegeiger-v2")
        try:
            data = await hass.async_add_executor_job(_query_track, device, start, end, min_cpm)
        except sqlite3.Error as err:
            _LOGGER.warning("Track-Datenbank nicht lesbar: %s", err)
            return self.json_message("Datenbank nicht lesbar", 503)
        return self.json(data)


class DaysView(HomeAssistantView):
    url = "/api/icegeiger_map/days"
    name = "api:icegeiger_map:days"
    requires_auth = True

    async def get(self, request: web.Request) -> web.Response:
        hass: HomeAssistant = request.app["hass"]
        device = request.query.get("device", "icegeiger-v2")
        tz = ZoneInfo(hass.config.time_zone)
        try:
            data = await hass.async_add_executor_job(_query_days, device, tz)
        except sqlite3.Error as err:
            _LOGGER.warning("Track-Datenbank nicht lesbar: %s", err)
            return self.json_message("Datenbank nicht lesbar", 503)
        return self.json(data)


async def async_setup(hass: HomeAssistant, config: ConfigType) -> bool:
    www = Path(__file__).parent / "www"
    await hass.http.async_register_static_paths([StaticPathConfig("/icegeiger_map", str(www), False)])
    hass.http.register_view(TrackView())
    hass.http.register_view(DaysView())
    add_extra_js_url(hass, "/icegeiger_map/icegeiger-map-card.js?v=2")
    return True
