#!/usr/bin/env python3
"""
axtparts API client — handles InfinityFree anti-bot JS challenge.

InfinityFree hosts inject a JavaScript challenge that sets a __test
cookie via AES decryption before allowing access. This script solves
that challenge so the API can be used from scripts/AI assistants.

Usage:
  python api-client.py ping
  python api-client.py list_parts --search STLink
  python api-client.py get_part --partid 3
  python api-client.py create_part --partdescr "Test Part" --partcatid 125
  python api-client.py update_part --partid 3 --partcatid 125
  python api-client.py add_stock --partid 3 --locid 1 --qty 5

Configuration is read from environment variables or command-line flags:
  AXT_API_URL    — e.g. http://axt-dev.berranremzi.com/api.php
  AXT_API_USER   — login ID (e.g. api)
  AXT_API_TOKEN  — password hash (SSHA1 base-64)
"""

import sys
import os
import re
import json
import argparse
import requests
from Crypto.Cipher import AES
from Crypto.Util.Padding import unpad

def solve_challenge(html_text):
    """Parse the InfinityFree JS challenge and compute the __test cookie."""
    # Extract the three hex numbers: a (key), b (iv), c (ciphertext)
    m = re.search(r'toNumbers\("([0-9a-f]{32})"\)', html_text)
    if not m:
        return None  # Not a challenge page
    a = bytes.fromhex(m.group(1))
    b = bytes.fromhex(re.findall(r'toNumbers\("([0-9a-f]{32})"\)', html_text)[1])
    c = bytes.fromhex(re.findall(r'toNumbers\("([0-9a-f]{32})"\)', html_text)[2])

    # AES-128-CBC decrypt: plaintext = decrypt(c, key=a, iv=b)
    # The InfinityFree challenge plaintext is a fixed 16-byte value with no
    # PKCS7 padding, so we must not call unpad() — it raises on valid output.
    cipher = AES.new(a, AES.MODE_CBC, b)
    return cipher.decrypt(c).hex()


def api_call(base_url, user, token, action, method="GET", params=None, data=None):
    """Make an API call, solving the anti-bot challenge if needed."""
    session = requests.Session()
    session.headers.update({
        "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36",
        "X-API-User": user,
        "X-API-Token": token,
    })

    url = f"{base_url}?action={action}"

    # First request — may get the JS challenge
    if method == "GET":
        resp = session.get(url, params=params)
    else:
        resp = session.get(url)  # trigger challenge first

    # Check if we got the JS challenge
    if "__test" in resp.text and "toNumbers" in resp.text:
        cookie_val = solve_challenge(resp.text)
        if cookie_val:
            session.cookies.set("__test", cookie_val)
        # Retry with the cookie
        if method == "GET":
            resp = session.get(url, params=params)
        else:
            resp = session.post(url, json=data)

    elif method == "POST":
        # Challenge already solved on GET, now POST
        resp = session.post(url, json=data)

    return resp


def main():
    parser = argparse.ArgumentParser(description="axtparts API client")
    parser.add_argument("action", help="API action: ping, list_parts, get_part, create_part, add_stock")
    parser.add_argument("--url", default=os.environ.get("AXT_API_URL", ""),
                        help="API URL (or set AXT_API_URL env var)")
    parser.add_argument("--user", default=os.environ.get("AXT_API_USER", ""),
                        help="API user login ID (or set AXT_API_USER env var)")
    parser.add_argument("--token", default=os.environ.get("AXT_API_TOKEN", ""),
                        help="API token / password hash (or set AXT_API_TOKEN env var)")
    parser.add_argument("--search", help="Search term for list_parts")
    parser.add_argument("--partid", type=int, help="Part ID")
    parser.add_argument("--partcatid", type=int, help="Category ID for create_part")
    parser.add_argument("--partdescr", help="Part description for create_part")
    parser.add_argument("--locid", type=int, help="Location ID for add_stock")
    parser.add_argument("--qty", type=int, default=1, help="Quantity for add_stock")
    parser.add_argument("--note", default="", help="Note for add_stock")
    parser.add_argument("--limit", type=int, help="Limit for list_parts")
    parser.add_argument("--offset", type=int, help="Offset for list_parts")
    parser.add_argument("--footprint", type=int, help="Footprint ID for create_part / update_part")

    args = parser.parse_args()

    if not args.url or not args.user or not args.token:
        print("Error: --url, --user, and --token are required (or set AXT_API_URL, AXT_API_USER, AXT_API_TOKEN env vars)")
        sys.exit(1)

    action = args.action
    params = {}
    data = None
    method = "GET"

    if action == "list_parts":
        if args.search:  params["search"] = args.search
        if args.partcatid: params["partcatid"] = args.partcatid
        if args.limit:   params["limit"] = args.limit
        if args.offset:  params["offset"] = args.offset
    elif action == "get_part":
        if not args.partid:
            print("Error: --partid required for get_part")
            sys.exit(1)
        params["partid"] = args.partid
    elif action == "create_part":
        method = "POST"
        if not args.partdescr:
            print("Error: --partdescr required for create_part")
            sys.exit(1)
        data = {"partdescr": args.partdescr}
        if args.partcatid: data["partcatid"] = args.partcatid
    elif action == "add_stock":
        method = "POST"
        if not args.partid or not args.locid:
            print("Error: --partid and --locid required for add_stock")
            sys.exit(1)
        data = {"partid": args.partid, "locid": args.locid, "qty": args.qty, "note": args.note}
    elif action == "update_part":
        method = "POST"
        if not args.partid:
            print("Error: --partid required for update_part")
            sys.exit(1)
        data = {"partid": args.partid}
        if args.partdescr is not None:
            data["partdescr"] = args.partdescr
        if args.partcatid is not None:
            data["partcatid"] = args.partcatid
        if args.footprint is not None:
            data["footprint"] = args.footprint
        if len(data) == 1:
            print("Error: supply at least one of --partdescr, --partcatid, --footprint for update_part")
            sys.exit(1)
    elif action == "ping":
        pass
    else:
        print(f"Unknown action: {action}")
        sys.exit(1)

    resp = api_call(args.url, args.user, args.token, action, method, params, data)

    try:
        result = resp.json()
        print(json.dumps(result, indent=2, ensure_ascii=False))
    except json.JSONDecodeError:
        print(f"Non-JSON response (HTTP {resp.status_code}):")
        print(resp.text[:500])
        sys.exit(1)


if __name__ == "__main__":
    main()