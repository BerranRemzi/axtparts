---
name: axtparts-api
description: >-
  Access and modify axtparts inventory through the JSON API using the
  Python client (tools/api-client.py). Search parts, get stock locations,
  create new parts, and add stock. USE WHEN: finding where a part is
  stored, adding a missing part, stocking a part at a location, or
  browsing inventory. Keywords: axtparts, api, part, stock, location,
  find, create, add, inventory.
---

# axtparts API Access

All inventory operations go through the stateless JSON API at
`api.php`. Use the Python client `tools/api-client.py` which handles
the InfinityFree anti-bot JS challenge automatically.

## Prerequisites

```bash
pip install requests pycryptodome
```

Set environment variables (or pass `--url`, `--user`, `--token` flags):

```bash
export AXT_API_URL="http://axt-dev.berranremzi.com/api.php"
export AXT_API_USER="api"
export AXT_API_TOKEN="2eCx/4QQH+wpzwB7WBHmoSs0b/9wWTEFGJICBA=="
```

## API Actions

| Action         | Method | Parameters                                  | Description                                  |
|----------------|--------|---------------------------------------------|----------------------------------------------|
| `ping`         | GET    | —                                           | Connectivity + privilege check               |
| `list_parts`   | GET    | `partcatid?`, `search?`, `limit?`, `offset?` | Parts with category + stock summary          |
| `get_part`     | GET    | `partid`                                    | Single part with full details + stock breakdown |
| `create_part`  | POST   | `partdescr`, `partcatid?`, `footprint?`     | Create a part (auto-generates part number)   |
| `update_part`  | POST   | `partid`, `partdescr?`, `partcatid?`, `footprint?` | Update part fields (only supplied fields change) |
| `add_stock`    | POST   | `partid`, `locid`, `qty?`, `note?`          | Add stock (accumulates if part+loc exists)   |

All responses are JSON:

```json
{ "status": true, "data": ..., "error": null }
```

On failure:

```json
{ "status": false, "data": null, "error": "Insufficient privileges." }
```

## Python Client Usage

```bash
# Connectivity check
python tools/api-client.py ping

# Search parts
python tools/api-client.py list_parts --search Nano
python tools/api-client.py list_parts --partcatid 125
python tools/api-client.py list_parts --limit 10000

# Get full details for a part (includes stock locations)
python tools/api-client.py get_part --partid 3

# Create a new part (part number auto-generated)
python tools/api-client.py create_part --partdescr "Arduino Nano USB-C" --partcatid 125

# Update an existing part (only supplied fields change)
python tools/api-client.py update_part --partid 263 --partcatid 125
python tools/api-client.py update_part --partid 3 --partdescr "New description" --footprint 12

# Add stock for a part at a location
python tools/api-client.py add_stock --partid 355 --locid 21 --qty 5 --note "New stock"
```

## Category Reference (`pgroups`)

Use these `partcatid` values with `create_part` and `list_parts`:

| ID  | catdescr                     |
|-----|------------------------------|
| 3   | Battery                      |
| 4   | Cable                        |
| 6   | Capacitor SMD ceramic        |
| 9   | Capacitor thru-hole ceramic  |
| 10  | Capacitor thru-hole electrolytic |
| 11  | Capacitor thru-hole poly     |
| 16  | Connector USB                |
| 21  | Connector modular RJ         |
| 24  | Connector other              |
| 26  | Connector power              |
| 28  | Connector ribbon header      |
| 30  | Crystal SMD                  |
| 31  | Crystal thru-hole            |
| 33  | Diode bridge thru-hole       |
| 36  | Diode rectifier thru-hole    |
| 37  | Diode schottky SMD           |
| 38  | Enclosure                    |
| 42  | IC interface                 |
| 43  | IC linear op amp             |
| 44  | IC voltage regulator         |
| 45  | IC linear special function   |
| 46  | IC logic                     |
| 58  | LED SMD                      |
| 59  | LED thru-hole                |
| 60  | LED other                    |
| 61  | LCD display                  |
| 62  | Misc                         |
| 64  | Oscillator thru-hole         |
| 65  | PCB                          |
| 66  | Potentiometer                |
| 68  | Resistor SMD                 |
| 69  | Resistor thru-hole           |
| 73  | Transistor SMD BJT           |
| 74  | Transistor thru-hole BJT     |
| 75  | Transistor other BJT         |
| 79  | Transistor SMD MOSFET        |
| 80  | Transistor thru-hole MOSFET  |
| 86  | Switch toggle                |
| 87  | Switch pushbutton            |
| 89  | Switch slide                 |
| 90  | Switch other                 |
| 94  | IC MCU                       |
| 99  | IC peripheral serial         |
| 105 | Diode zener thru-hole        |
| 106 | Diode zener SMD              |
| 107 | IC opto                      |
| 108 | Diode schottky thru-hole     |
| 113 | Relay thruhole               |
| 120 | Connector SIL header         |
| 121 | Sensor                       |
| 123 | Triac thru-hole              |
| 125 | Module - Dev board           |
| 126 | Module - Programmer/Adapter  |
| 127 | Module - Power               |
| 128 | Module - Sensor              |
| 129 | Module - Communication       |
| 130 | Module - Motor driver        |
| 131 | Module - Display             |
| 132 | Module - Audio/Media         |
| 133 | Module - Misc                |

## Location Reference (`locn`)

Use these `locid` values with `add_stock`:

| locid | locref          | locdescr                                    |
|-------|-----------------|---------------------------------------------|
| 1     | Box-DevBoard    | Dev board modules (legacy Arduino box)      |
| 2     | Bag-Metal       | Metal bag (cables and loose parts)          |
| 3     | Box-Mini-1      | Small plastic box 1                         |
| 4     | Virtual-OnUse   | Virtual: parts currently in use on a project |
| 5     | Box-Big-1       | Large plastic box 1 (mixed components)      |
| 6     | Tape-1206-1     | SMD tape 1: 1206 resistors                  |
| 7     | Tape-1206-2     | SMD tape 2: 1206 resistors                  |
| 8     | Tape-1206-3     | SMD tape 3: 1206 resistors                  |
| 9     | Tape-1206-Cap   | SMD tape 4: 1206 capacitors                 |
| 10    | Tape-0805-1     | SMD tape 5: 0805 resistors                  |
| 11    | Tape-0805-2     | SMD tape 6: 0805 resistors                  |
| 12    | Tape-0805-3     | SMD tape 7: 0805 resistors                  |
| 13    | Box-IC-1        | IC box 1 (DIP packages)                     |
| 14    | Box-Mini-2      | Small plastic box 2                         |
| 15    | Box-Parts-1     | Parts box 1 (mixed thru-hole)               |
| 16    | Box-Parts-2     | Parts box 2 (mixed thru-hole)               |
| 17    | Box-Robot       | Robot project parts box                     |
| 18    | Box-PCB-JLC     | PCB box (JLC orders)                        |
| 19    | Box-Clear-A     | Clear plastic box A (large)                 |
| 20    | Box-Clear-B     | Clear plastic box B (large)                 |
| 21    | Grid-1          | Grid storage box 1 (dev boards)             |

## Common Workflows

### "Where to find X?"

```bash
# 1. Search for the part
python tools/api-client.py list_parts --search "STLink"

# 2. Get stock locations from the partid
python tools/api-client.py get_part --partid 238
# → stock[] array shows each location (locref, locdescr, qty)
```

### "Add a missing part and stock it"

```bash
# 1. Check it doesn't already exist
python tools/api-client.py list_parts --search "Arduino Nano USB-C"

# 2. Create it (use category table above for partcatid)
python tools/api-client.py create_part --partdescr "Arduino Nano USB-C" --partcatid 125
# → returns partid + auto-generated partnumber

# 3. Add stock at a location (use location table above for locid)
python tools/api-client.py add_stock --partid 355 --locid 21 --qty 5
```

### "Browse all parts"

```bash
python tools/api-client.py list_parts --limit 10000
```

## Notes

- Part numbers are auto-generated by the API — never compute them
  manually.
- `add_stock` accumulates: if stock already exists for the same
  partid + locid, the qty is added to the existing entry.
- The `api` user (uid=5) has the `su` role (full admin). Its token
  is the SSHA1 password hash shown in the Add/Edit User dialog.