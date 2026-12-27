#!/usr/bin/env python3
"""Analyze axtparts inventory organization: categories and locations."""
import sys, os, json, io
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import importlib.util
spec = importlib.util.spec_from_file_location("api_client", os.path.join(os.path.dirname(__file__), "api-client.py"))
api_client = importlib.util.module_from_spec(spec)
spec.loader.exec_module(api_client)

URL = os.environ["AXT_API_URL"]
USER = os.environ["AXT_API_USER"]
TOKEN = os.environ["AXT_API_TOKEN"]

# 1. Pull the full parts list
resp = api_client.api_call(URL, USER, TOKEN, "list_parts", "GET", {"limit": 10000})
parts = resp.json()
if not parts["status"]:
    print("list_parts failed:", parts["error"]); sys.exit(1)
data = parts["data"]
# data is a list of part summaries
print(f"Total parts: {len(data)}")
print("Sample keys:", list(data[0].keys()) if data else "none")
# Save raw for inspection
with open("parts-raw.json", "w", encoding="utf-8") as f:
    json.dump(parts, f, ensure_ascii=False, indent=1)
print("Saved parts-raw.json")

# 2. Category distribution
from collections import Counter, defaultdict
cat_count = Counter()
cat_qty = defaultdict(float)
for p in data:
    cat = p.get("catdescr") or "(uncategorized)"
    cat_count[cat] += 1
    try:
        cat_qty[cat] += float(p.get("totalstock") or 0)
    except Exception:
        pass

print("\n=== CATEGORY DISTRIBUTION ===")
print(f"{'Category':<35} {'Parts':>6} {'Stock':>8}")
print("-" * 55)
for cat, n in sorted(cat_count.items(), key=lambda x: -x[1]):
    print(f"{cat[:35]:<35} {n:>6} {cat_qty[cat]:>8.0f}")

# 3. Parts with no category
no_cat = [p for p in data if not p.get("partcatid")]
print(f"\nParts with NO category (partcatid null/0): {len(no_cat)}")
for p in no_cat[:40]:
    print(f"  [{p['partid']:>4}] {p.get('partnumber','?'):>10}  {p.get('partdescr','')}")

# 4. Pull each part's full details to get stock locations
print("\n=== Fetching per-part stock locations ===")
loc_count = Counter()        # locref -> # of distinct parts
loc_qty = defaultdict(float) # locref -> total qty
loc_parts = defaultdict(list)
parts_no_stock = []
all_loc_entries = []

# Save incrementally in case of interruption
out_path = "parts-details.json"
cache = {}
if os.path.exists(out_path):
    try:
        cache = json.load(open(out_path, encoding="utf-8"))
    except Exception:
        cache = {}

for i, p in enumerate(data):
    pid = p["partid"]
    if str(pid) in cache:
        det = cache[str(pid)]
    else:
        r = api_client.api_call(URL, USER, TOKEN, "get_part", "GET", {"partid": pid})
        det = r.json()
        cache[str(pid)] = det
        # Save every 25 to be safe
        if i % 25 == 0:
            json.dump(cache, open(out_path, "w", encoding="utf-8"), ensure_ascii=False)
    pd = det.get("data") or {}
    stock = pd.get("stock") or []
    if not stock:
        parts_no_stock.append(p)
    for s in stock:
        ref = s.get("locref") or "(none)"
        try:
            q = float(s.get("qty") or 0)
        except Exception:
            q = 0
        loc_count[ref] += 1
        loc_qty[ref] += q
        loc_parts[ref].append((p, q))
        all_loc_entries.append((p, s))

json.dump(cache, open(out_path, "w", encoding="utf-8"), ensure_ascii=False)
print(f"Saved {out_path} ({len(cache)} parts)")

# 5. Location distribution
print("\n=== LOCATION DISTRIBUTION ===")
print(f"{'Location':<22} {'PartLines':>9} {'TotalQty':>9}")
print("-" * 45)
for ref, n in sorted(loc_count.items(), key=lambda x: -x[1]):
    print(f"{ref[:22]:<22} {n:>9} {loc_qty[ref]:>9.0f}")

# 6. Parts with zero stock
print(f"\nParts with ZERO stock: {len(parts_no_stock)}")
for p in parts_no_stock[:40]:
    print(f"  [{p['partid']:>4}] {p.get('partnumber','?'):>10}  {(p.get('catdescr') or '(no cat)')[:22]:<22}  {p.get('partdescr','')}")

# 7. Parts stocked at MULTIPLE locations (potential split)
multi = []
for p, s in all_loc_entries:
    pass
per_part_locs = defaultdict(list)
for p, s in all_loc_entries:
    per_part_locs[p["partid"]].append(s.get("locref"))
split_parts = [(pid, locs) for pid, locs in per_part_locs.items() if len(set(locs)) > 1]
print(f"\nParts stocked at MULTIPLE distinct locations: {len(split_parts)}")
# Look up part descriptions
id2part = {p["partid"]: p for p in data}
for pid, locs in sorted(split_parts, key=lambda x: -len(set(x[1])))[:30]:
    p = id2part.get(pid, {})
    print(f"  [{pid:>4}] {p.get('partnumber','?'):>10}  {(p.get('catdescr') or '(no cat)')[:22]:<22}  locs={set(locs)}  {p.get('partdescr','')}")

# 8. Look for parts whose category seems mismatched to its description
# Heuristic: keywords in description vs category name
keyword_map = {
    "resistor": "resistor", "capacitor": "capacitor", "diode": "diode",
    "transistor": "transistor", "mosfet": "mosfet", "led": "led",
    "crystal": "crystal", "oscillator": "oscillator", "relay": "relay",
    "switch": "switch", "connector": "connector", "header": "header",
    "sensor": "sensor", "module": "module", "cable": "cable",
    "ic": "ic", "op amp": "op amp", "regulator": "regulator",
    "triac": "triac", "potentiometer": "potentiometer", "pot": "potentiometer",
    "pcb": "pcb", "enclosure": "enclosure", "lcd": "lcd", "display": "display",
    "battery": "battery", "opto": "opto", "zener": "zener",
    "schottky": "schottky", "bridge": "bridge", "mcu": "mcu",
}
mismatches = []
for p in data:
    desc = (p.get("partdescr") or "").lower()
    cat = (p.get("catdescr") or "").lower()
    for kw, label in keyword_map.items():
        if kw in desc and label not in cat:
            # Avoid false positives: "module" keyword should match "module" cats only
            if kw == "module" and "module" in cat:
                continue
            mismatches.append((p, kw, p.get("catdescr")))
            break

print(f"\n=== POSSIBLE CATEGORY MISMATCHES (heuristic) ===")
print(f"Found {len(mismatches)} candidates")
for p, kw, cat in mismatches[:50]:
    print(f"  [{p['partid']:>4}] kw='{kw}'  cat='{cat}'  desc={p.get('partdescr','')}")

print("\nDone.")