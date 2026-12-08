#!/usr/bin/env python3
"""
Check BOM components against axtparts inventory.
Fetches all parts once, matches BOM lines locally, then fetches
stock locations for each match.
"""

import importlib.util
import json
import os
import sys

# Import api_call from api-client.py (hyphenated filename)
_spec = importlib.util.spec_from_file_location(
    "api_client", os.path.join(os.path.dirname(os.path.abspath(__file__)), "api-client.py")
)
api_client = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(api_client)
api_call = api_client.api_call

BASE_URL = os.environ.get("AXT_API_URL", "http://axt-dev.berranremzi.com/api.php")
USER = os.environ.get("AXT_API_USER", "api")
TOKEN = os.environ.get("AXT_API_TOKEN", "")

# BOM line: (name, qty, search keywords)
BOM = [
    ("100n cap (C0805)", 2, ["100n", "100nF", "0.1u"]),
    ("22u 16V cap (C0805)", 1, ["22u"]),
    ("22u 6.3V cap (C0805)", 1, ["22u"]),
    ("1u cap (C0805)", 1, ["1u", "1uF"]),
    ("Heater screw terminal 5.08 2P", 1, ["screw terminal", "terminal 5.08", "5.08"]),
    ("15EDGRC-3.81-04P-14-00A(H)", 1, ["15EDGRC", "EDGRC", "3.81"]),
    ("1N5819WS", 3, ["1N5819", "5819"]),
    ("SWD header 1x3 2.54", 1, ["SWD", "1x3", "header"]),
    ("LED-0805 green (NCD0805G1)", 2, ["LED", "0805", "green"]),
    ("IRLML2402", 2, ["IRLML2402", "IRLML"]),
    ("2k resistor (R0805)", 3, ["2k", "2001", "2.0k"]),
    ("1k resistor (R0805)", 1, ["1k", "1000", "1001"]),
    ("22R resistor (R0805)", 3, ["22R", "22 ohm", "22R0"]),
    ("100k resistor (R0805)", 3, ["100k", "1003", "100000"]),
    ("4.7k resistor (R0805)", 2, ["4.7k", "4701", "4k7"]),
    ("100R resistor (R0805)", 1, ["100R", "100 ohm", "1000 0805"]),
    ("10k resistor (R0805)", 3, ["10k", "1002"]),
    ("Screw M2", 4, ["screw", "M2"]),
    ("MBR0540", 2, ["MBR0540", "MBR05"]),
    ("MCP601T-I/OT", 1, ["MCP601", "MCP6010"]),
    ("XEnd JST-XH-02", 1, ["JST-XH", "JST XH", "XH-02"]),
    ("Parts Fan JST-XH-02", 2, ["JST-XH", "JST XH", "XH-02"]),
    ("IRLR7843", 1, ["IRLR7843", "IRLR78"]),
    ("CH32V003A4M6", 1, ["CH32V003", "CH32"]),
    ("NTC100 JST-XH-02", 1, ["JST-XH", "JST XH", "XH-02"]),
    ("HS Fan JST-XH-02", 1, ["JST-XH", "JST XH", "XH-02"]),
    ("BLTouch JST-XHT-5", 1, ["BLTouch", "JST-XHT", "XHT-5"]),
    ("7805 SOT-89 (CJ78L05)", 1, ["78L05", "7805", "CJ78L05"]),
]


def fetch_all_parts():
    resp = api_call(BASE_URL, USER, TOKEN, "list_parts", "GET",
                    params={"limit": 10000})
    result = resp.json()
    if not result.get("status"):
        print(f"API error: {result.get('error')}")
        sys.exit(1)
    return result["data"]


def match_parts(all_parts, keywords):
    """Find parts whose description matches any keyword (case-insensitive)."""
    matches = []
    for p in all_parts:
        descr = (p.get("partdescr") or "").lower()
        for kw in keywords:
            kw = kw.lower()
            if kw in descr:
                matches.append(p)
                break
    return matches


def get_stock(partid):
    resp = api_call(BASE_URL, USER, TOKEN, "get_part", "GET",
                    params={"partid": partid})
    result = resp.json()
    if result.get("status"):
        return result["data"].get("stock") or []
    return []


def main():
    print("Fetching all parts from axtparts...", file=sys.stderr)
    all_parts = fetch_all_parts()
    print(f"Fetched {len(all_parts)} parts.", file=sys.stderr)

    results = []
    for name, qty, keywords in BOM:
        matches = match_parts(all_parts, keywords)
        entry = {"bom_item": name, "qty_needed": qty, "matches": []}
        for m in matches[:10]:  # cap at 10 matches per BOM line
            stock = get_stock(m["partid"])
            entry["matches"].append({
                "partid": m["partid"],
                "partnumber": m.get("partnumber"),
                "partdescr": m.get("partdescr"),
                "totalstock": m.get("totalstock", 0),
                "stock": stock,
            })
        results.append(entry)

    out_path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                             "bom-check-result.json")
    with open(out_path, "w", encoding="utf-8") as f:
        json.dump(results, f, indent=2, ensure_ascii=False)
    print(f"Wrote {out_path}")


if __name__ == "__main__":
    main()
