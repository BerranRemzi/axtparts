#!/usr/bin/env python3
"""Precise searches for BOM items against axtparts (word-boundary matching)."""

import importlib.util
import json
import os
import sys

_spec = importlib.util.spec_from_file_location(
    "api_client", os.path.join(os.path.dirname(os.path.abspath(__file__)), "api-client.py")
)
api_client = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(api_client)
api_call = api_client.api_call

BASE_URL = os.environ.get("AXT_API_URL", "http://axt-dev.berranremzi.com/api.php")
USER = os.environ.get("AXT_API_USER", "api")
TOKEN = os.environ.get("AXT_API_TOKEN", "")

# item -> regex patterns (word-ish boundaries, case-insensitive)
QUERIES = {
    "100n 0805 cap":      [r"\b100n\b", r"100n.*0805", r"0805.*100n"],
    "22u 0805 cap":       [r"22u", r"\b22\s?µ?u?F?\b.*0805", r"0805.*22"],
    "1u 0805 cap":        [r"1u.*0805", r"0805.*1u", r"\b1uF?\b"],
    "2k 0805 resistor":   [r"2K.*0805", r"0805.*2K", r"\b2k\b"],
    "1k 0805 resistor":    [r"1K.*0805", r"0805.*1K"],
    "100R 0805 resistor":  [r"100R.*0805", r"0805.*100R"],
    "4.7k 0805 resistor":  [r"4\.7K.*0805", r"0805.*4\.7K"],
    "22R 0805 resistor":   [r"22R.*0805", r"0805.*22R"],
    "10k 0805 resistor":   [r"10K.*0805", r"0805.*10K"],
    "100k 0805 resistor":  [r"100K.*0805", r"0805.*100K"],
    "LED 0805":            [r"LED.*0805", r"0805.*LED", r"\b0603\b", r"LED SMD"],
    "1N5819 / schottky":   [r"1N5819", r"5819", r"schottky"],
    "MBR0540":             [r"MBR05", r"MBR"],
    "IRLML2402":           [r"IRLML2402", r"IRLML"],
    "IRLR7843":            [r"IRLR7843", r"IRLR", r"TO.?252", r"DPAK"],
    "MCP601 op-amp":       [r"MCP60", r"op.?amp", r"LM358"],
    "78L05 SOT89":         [r"78L05", r"7805", r"L05"],
    "CH32V003 chip":        [r"CH32V003"],
    "JST XH connector":     [r"JST", r"\bXH\b"],
    "screw terminal 5.08": [r"terminal", r"5\.08"],
    "15EDGRC 3.81":        [r"15EDGRC", r"EDGRC", r"3\.81"],
    "M2 screw":            [r"screw", r"M2\b", r"nut"],
    "BLTouch":             [r"BLTouch", r"BL-?Touch"],
    "MOSFET NMOS SOT23":   [r"NMOS", r"MOSFET", r"3400"],
}

import re

def main():
    resp = api_call(BASE_URL, USER, TOKEN, "list_parts", "GET", params={"limit": 10000})
    parts = resp.json()["data"]
    print(f"Total parts: {len(parts)}\n")
    out = {}
    for item, patterns in QUERIES.items():
        found = []
        for p in parts:
            descr = (p.get("partdescr") or "")
            for pat in patterns:
                if re.search(pat, descr, re.IGNORECASE):
                    found.append(p)
                    break
        out[item] = [
            {
                "partid": p["partid"],
                "partnumber": p.get("partnumber"),
                "partdescr": p.get("partdescr"),
                "totalstock": p.get("totalstock", 0),
            }
            for p in found
        ]
    print(json.dumps(out, indent=2, ensure_ascii=False))

if __name__ == "__main__":
    main()
