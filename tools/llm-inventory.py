#!/usr/bin/env python3
"""
llm-inventory.py — chat with your axtparts inventory through a local LLM.

An interactive assistant that answers questions and performs searches and
updates via the axtparts JSON API. Read-only actions run automatically;
writes (create_part / update_part / add_stock) always require your
confirmation before they are executed.

Requires a local Ollama server (https://ollama.com) and a model, e.g.:

    ollama pull qwen3:4b

Configuration (env vars or flags, same as api-client.py):
    AXT_API_URL     e.g. http://axt-dev.berranremzi.com/api.php
    AXT_API_USER    login ID (e.g. api)
    AXT_API_TOKEN   password hash (SSHA1 base-64)
    AXT_OLLAMA_URL  Ollama server URL (default http://localhost:11434)
    AXT_MODEL       Ollama model tag (default qwen3:4b)

Usage:
    python tools/llm-inventory.py                          # interactive chat
    python tools/llm-inventory.py --exec "where is the STLink?"
    python tools/llm-inventory.py --exec "add 5 Arduino Nano USB-C to Grid-1" --yes
    python tools/llm-inventory.py --model qwen3:8b         # use a different model
"""

import argparse
import importlib.util
import json
import os
import re
import sys
import time
from pathlib import Path

import requests

# Show progress while the model is thinking instead of appearing to hang
# (first call also includes loading the model into RAM).
def thinking_indicator(prompt="thinking"):
    sys.stdout.write(f"  ({prompt}...)")
    sys.stdout.flush()
    return time.monotonic()


def thinking_done(t0, stream=True):
    elapsed = time.monotonic() - t0
    sys.stdout.write(f"\r  ({elapsed:.0f}s)".ljust(40) + "\n")
    sys.stdout.flush()

# --- axtparts API (reuse the InfinityFree challenge solver from api-client.py) ---

_spec = importlib.util.spec_from_file_location(
    "axt_api_client", str(Path(__file__).with_name("api-client.py")))
_axt_api = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_axt_api)
solve_challenge = _axt_api.solve_challenge

READ_ACTIONS = ("ping", "list_parts", "get_part")
WRITE_ACTIONS = ("create_part", "update_part", "add_stock")

CATEGORIES = {
    3: "Battery", 4: "Cable", 6: "Capacitor SMD ceramic",
    9: "Capacitor thru-hole ceramic", 10: "Capacitor thru-hole electrolytic",
    11: "Capacitor thru-hole poly", 16: "Connector USB",
    21: "Connector modular RJ", 24: "Connector other", 26: "Connector power",
    28: "Connector ribbon header", 30: "Crystal SMD", 31: "Crystal thru-hole",
    33: "Diode bridge thru-hole", 36: "Diode rectifier thru-hole",
    37: "Diode schottky SMD", 38: "Enclosure", 42: "IC interface",
    43: "IC linear op amp", 44: "IC voltage regulator",
    45: "IC linear special function", 46: "IC logic", 58: "LED SMD",
    59: "LED thru-hole", 60: "LED other", 61: "LCD display", 62: "Misc",
    64: "Oscillator thru-hole", 65: "PCB", 66: "Potentiometer",
    68: "Resistor SMD", 69: "Resistor thru-hole", 73: "Transistor SMD BJT",
    74: "Transistor thru-hole BJT", 75: "Transistor other BJT",
    79: "Transistor SMD MOSFET", 80: "Transistor thru-hole MOSFET",
    86: "Switch toggle", 87: "Switch pushbutton", 89: "Switch slide",
    90: "Switch other", 94: "IC MCU", 99: "IC peripheral serial",
    105: "Diode zener thru-hole", 106: "Diode zener SMD", 107: "IC opto",
    108: "Diode schottky thru-hole", 113: "Relay thruhole",
    120: "Connector SIL header", 121: "Sensor", 123: "Triac thru-hole",
    125: "Module - Dev board", 126: "Module - Programmer/Adapter",
    127: "Module - Power", 128: "Module - Sensor",
    129: "Module - Communication", 130: "Module - Motor driver",
    131: "Module - Display", 132: "Module - Audio/Media", 133: "Module - Misc",
}

LOCATIONS = {
    1: "Box-DevBoard — Dev board modules (legacy Arduino box)",
    2: "Bag-Metal — Metal bag (cables and loose parts)",
    3: "Box-Mini-1 — Small plastic box 1",
    4: "Virtual-OnUse — Virtual: parts currently in use on a project",
    5: "Box-Big-1 — Large plastic box 1 (mixed components)",
    6: "Tape-1206-1 — SMD tape 1: 1206 resistors",
    7: "Tape-1206-2 — SMD tape 2: 1206 resistors",
    8: "Tape-1206-3 — SMD tape 3: 1206 resistors",
    9: "Tape-1206-Cap — SMD tape 4: 1206 capacitors",
    10: "Tape-0805-1 — SMD tape 5: 0805 resistors",
    11: "Tape-0805-2 — SMD tape 6: 0805 resistors",
    12: "Tape-0805-3 — SMD tape 7: 0805 resistors",
    13: "Box-IC-1 — IC box 1 (DIP packages)",
    14: "Box-Mini-2 — Small plastic box 2",
    15: "Box-Parts-1 — Parts box 1 (mixed thru-hole)",
    16: "Box-Parts-2 — Parts box 2 (mixed thru-hole)",
    17: "Box-Robot — Robot project parts box",
    18: "Box-PCB-JLC — PCB box (JLC orders)",
    19: "Box-Clear-A — Clear plastic box A (large)",
    20: "Box-Clear-B — Clear plastic box B (large)",
    21: "Grid-1 — Grid storage box 1 (dev boards)",
}

SYSTEM_PROMPT = """You are an inventory assistant for a personal electronics parts database (axtparts).
You answer questions and perform searches and updates using the provided tools.

Rules:
- NEVER invent partid, locid, partcatid or partnumber values. Use IDs from search
  results or the reference tables below. Part numbers (AX...) are auto-generated
  by create_part — never make one up.
- list_parts "search" is a case-insensitive substring match on the part
  description — use short distinctive terms ("STLink", "Nano"). Avoid listing
  everything; narrow with search instead.
- Typical flows:
  "where is X?"   → list_parts(search) → get_part(best partid) → answer with
                    each stock location (locref, locdescr), quantity and total.
  "add N of X"    → list_parts(search) → create_part if missing → add_stock.
  "I have new X"  → same; if similar parts exist, show candidates and ask
                    instead of guessing.
- Always search before create_part to avoid duplicates.
- add_stock ACCUMULATES: existing stock at the same partid+locid is increased,
  never replaced or subtracted. The API cannot subtract stock.
- Writes (create_part, update_part, add_stock) are confirmed by the user before
  they run. Never claim a write succeeded until the tool result says so.
- If a tool result has "status": false, explain the error and adjust.
- If a search returns no matches, try 1-2 other likely search terms before
  concluding the part does not exist; then say so plainly.
- Final answers: concise plain text (simple lists ok). When listing parts include
  partnumber and partdescr. When totalstock is 0, say so.
- The user speaks casual English; terms may be imprecise ("prog cable",
  "the blue board") — search multiple spellings if the first finds nothing.

Categories (partcatid -> catdescr):
""" + "; ".join(f"{k} {v}" for k, v in CATEGORIES.items()) + """

Locations (locid -> locref — locdescr):
""" + "; ".join(f"{k} {v}" for k, v in LOCATIONS.items())

TOOLS = [
    {"type": "function", "function": {
        "name": "ping",
        "description": "Check API connectivity and privileges.",
        "parameters": {"type": "object", "properties": {}},
    }},
    {"type": "function", "function": {
        "name": "list_parts",
        "description": "Search parts by description substring and/or category. "
                       "Returns partid, partnumber, partdescr, catdescr, totalstock.",
        "parameters": {"type": "object", "properties": {
            "search": {"type": "string",
                       "description": "case-insensitive substring of the part description"},
            "partcatid": {"type": "integer", "description": "category ID filter"},
            "limit": {"type": "integer", "description": "max results (default 50)"},
            "offset": {"type": "integer", "description": "skip N results"},
        }},
    }},
    {"type": "function", "function": {
        "name": "get_part",
        "description": "Full details of one part including its stock at every location.",
        "parameters": {"type": "object", "properties": {
            "partid": {"type": "integer",
                       "description": "part ID from a search result"},
        }, "required": ["partid"]},
    }},
    {"type": "function", "function": {
        "name": "create_part",
        "description": "Create a new part (part number auto-generated). "
                       "Search first to avoid duplicates.",
        "parameters": {"type": "object", "properties": {
            "partdescr": {"type": "string",
                          "description": "part description, e.g. 'Arduino Nano USB-C'"},
            "partcatid": {"type": "integer", "description": "category ID; 0 = unset"},
            "footprint": {"type": "integer", "description": "footprint ID; 0 = unset"},
        }, "required": ["partdescr"]},
    }},
    {"type": "function", "function": {
        "name": "update_part",
        "description": "Update only the given fields of a part. "
                       "partcatid/footprint 0 clears them.",
        "parameters": {"type": "object", "properties": {
            "partid": {"type": "integer"},
            "partdescr": {"type": "string"},
            "partcatid": {"type": "integer"},
            "footprint": {"type": "integer"},
        }, "required": ["partid"]},
    }},
    {"type": "function", "function": {
        "name": "add_stock",
        "description": "Add stock for a part at a location. ACCUMULATES onto existing "
                       "stock for the same partid+locid; default qty 1.",
        "parameters": {"type": "object", "properties": {
            "partid": {"type": "integer"},
            "locid": {"type": "integer", "description": "location ID"},
            "qty": {"type": "integer", "description": "quantity to add (default 1)"},
            "note": {"type": "string", "description": "optional note"},
        }, "required": ["partid", "locid"]},
    }},
]


class ActionError(Exception):
    pass


class ApiClient:
    """axtparts API client with a persistent session (solves the
    InfinityFree JS challenge once, then reuses the __test cookie)."""

    def __init__(self, base_url, user, token):
        if not base_url or not user or not token:
            raise SystemExit("Error: --url, --user and --token are required "
                             "(or set AXT_API_URL, AXT_API_USER, AXT_API_TOKEN)")
        self.base_url = base_url
        self.session = requests.Session()
        self.session.headers.update({
            "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36",
            "X-API-User": user,
            "X-API-Token": token,
        })

    def _solve_if_challenge(self, resp):
        if "__test" in resp.text and "toNumbers" in resp.text:
            cookie_val = solve_challenge(resp.text)
            if cookie_val:
                self.session.cookies.set("__test", cookie_val)
                return True
        return False

    def call(self, action, params=None, data=None, method="GET"):
        url = f"{self.base_url}?action={action}"
        if method == "GET":
            resp = self.session.get(url, params=params)
            if self._solve_if_challenge(resp):
                resp = self.session.get(url, params=params)
        else:
            if "__test" not in self.session.cookies:
                resp = self.session.get(url)  # trigger challenge first
                self._solve_if_challenge(resp)
            resp = self.session.post(url, json=data)
            if self._solve_if_challenge(resp):
                resp = self.session.post(url, json=data)
        try:
            return resp.json()
        except ValueError:
            return {"status": False, "data": None,
                    "error": f"Non-JSON response (HTTP {resp.status_code}): "
                              f"{resp.text[:200]}"}


def build_request(action, args):
    """Validate action/args from the model. Returns (method, params, data)."""
    args = args if isinstance(args, dict) else {}
    if action == "ping":
        return "GET", {}, None
    if action == "list_parts":
        params = {}
        if args.get("search") is not None:
            params["search"] = str(args["search"])
        for key in ("partcatid", "limit", "offset"):
            if args.get(key) is not None:
                params[key] = int(args[key])
        if int(params.get("limit", 50)) > 200:
            params["limit"] = 200
        return "GET", params, None
    if action == "get_part":
        if args.get("partid") is None:
            raise ActionError("get_part requires partid")
        return "GET", {"partid": int(args["partid"])}, None
    if action == "create_part":
        if not args.get("partdescr"):
            raise ActionError("create_part requires partdescr")
        data = {"partdescr": str(args["partdescr"])}
        for key in ("partcatid", "footprint"):
            if args.get(key) is not None:
                data[key] = int(args[key])
        return "POST", None, data
    if action == "update_part":
        if args.get("partid") is None:
            raise ActionError("update_part requires partid")
        data = {"partid": int(args["partid"])}
        if args.get("partdescr") is not None:
            data["partdescr"] = str(args["partdescr"])
        for key in ("partcatid", "footprint"):
            if args.get(key) is not None:
                data[key] = int(args[key])
        if len(data) == 1:
            raise ActionError("update_part needs at least one of "
                              "partdescr, partcatid, footprint")
        return "POST", None, data
    if action == "add_stock":
        for key in ("partid", "locid"):
            if args.get(key) is None:
                raise ActionError(f"add_stock requires {key}")
        data = {"partid": int(args["partid"]), "locid": int(args["locid"]),
                "qty": int(args.get("qty", 1))}
        if args.get("note"):
            data["note"] = str(args["note"])
        return "POST", None, data
    raise ActionError(f"unknown action '{action}' — valid: "
                      + ", ".join(READ_ACTIONS + WRITE_ACTIONS))


def trim_result(action, result):
    """Keep tool results small enough for the LLM context."""
    data = result.get("data")
    if action == "list_parts" and isinstance(data, list) and len(data) > 40:
        result = dict(result)
        hidden = len(data) - 40
        result["data"] = data[:40]
        result["_note"] = (f"{hidden} more results not shown — "
                           "narrow with search or use offset")
    if len(json.dumps(result)) > 6000:
        result = {"status": result.get("status"),
                  "error": result.get("error"),
                  "data": json.dumps(result.get("data"))[:5500],
                  "_note": "result truncated (too large)"}
    return result


def ollama_chat(ollama_url, model, messages, num_ctx, temperature):
    """Send a chat request to Ollama. Returns the full response JSON."""
    payload = {
        "model": model,
        "messages": messages,
        "tools": TOOLS,
        "stream": False,
        "think": False,
        "keep_alive": "10m",
        "options": {"temperature": temperature, "num_ctx": num_ctx},
    }
    try:
        r = requests.post(f"{ollama_url.rstrip('/')}/api/chat",
                         json=payload, timeout=900)
    except requests.ConnectionError:
        raise SystemExit(f"Error: cannot reach Ollama at {ollama_url} "
                         "(is it running? start it with 'ollama serve')")
    if r.status_code == 404:
        raise SystemExit(f"Error: model '{model}' not found in Ollama. "
                         f"Pull it first:  ollama pull {model}")
    if r.status_code != 200:
        raise SystemExit(f"Error: Ollama returned HTTP {r.status_code}: "
                         f"{r.text[:300]}")
    return r.json()


def history_message(message):
    """Copy an assistant message into history, keeping only stable fields."""
    msg = {"role": "assistant", "content": message.get("content") or ""}
    if message.get("tool_calls"):
        msg["tool_calls"] = [
            {"function": {"name": c["function"]["name"],
                          "arguments": c["function"].get("arguments") or "{}"}}
            for c in message["tool_calls"] if c.get("function")
        ]
    return msg


def fmt_action(name, args):
    return f"{name} {json.dumps(args, ensure_ascii=False)}"


def run_turn(api, ollama_url, model, num_ctx, temperature, history,
             user_text, max_steps, approve_writes, interactive, show_raw):
    """Run one user turn: model <-> tools loop until a final reply."""
    history.append({"role": "user", "content": user_text})
    last_reply = None

    for _ in range(max_steps):
        messages = [{"role": "system", "content": SYSTEM_PROMPT}] + history[-60:]
        t0 = thinking_indicator("thinking")
        try:
            resp = ollama_chat(ollama_url, model, messages, num_ctx, temperature)
        except SystemExit:
            thinking_done(t0)
            raise
        thinking_done(t0)
        message = resp["message"]
        tool_calls = message.get("tool_calls") or []
        if show_raw:
            print(f"[model] {json.dumps(message, ensure_ascii=False)[:1500]}")

        if tool_calls:
            # Record the assistant turn (sanitized) so the model sees its own
            # pending calls in context.
            history.append(history_message(message))

            for call in tool_calls:
                fn = call.get("function", {})
                name = fn.get("name", "")
                try:
                    args = json.loads(fn.get("arguments") or "{}")
                except (TypeError, json.JSONDecodeError):
                    args = {}
                    result = {"status": False, "error": "invalid tool arguments JSON"}
                else:
                    result = None

                if result is None and name in WRITE_ACTIONS:
                    extra = ""
                    if name == "add_stock" and args.get("locid") in LOCATIONS:
                        extra = f"\n      location: {LOCATIONS[args['locid']]}"
                    print(f"\n  write {fmt_action(name, args)}{extra}")
                    approved = approve_writes
                    if interactive and not approved:
                        ans = input("      proceed? [y/N] ").strip().lower()
                        approved = ans in ("y", "yes")
                    if not approved:
                        print("      declined.")
                        result = {"status": False, "error": "user declined this write"}
                elif result is None:
                    print(f"  -> {fmt_action(name, args)}")

                if result is None:
                    try:
                        method, params, data = build_request(name, args)
                        result = api.call(name, params, data, method)
                    except (ActionError, KeyError, TypeError, ValueError) as e:
                        result = {"status": False, "data": None, "error": str(e)}
                result = trim_result(name, result)
                if show_raw:
                    print(f"[tool ] {json.dumps(result, ensure_ascii=False)[:1200]}")
                history.append({"role": "tool",
                                "name": name,
                                "content": json.dumps(result, ensure_ascii=False)})
            continue

        content = (message.get("content") or "").strip()
        if not content:
            content = "(no reply)"
        last_reply = content
        history.append({"role": "assistant", "content": content})
        break
    else:
        last_reply = ("I could not finish this request within "
                      f"{max_steps} steps — please rephrase or narrow it down.")
        history.append({"role": "assistant", "content": last_reply})
        return last_reply

    return last_reply


HELP_TEXT = """commands:
  /help            show this help
  /reset           clear conversation history
  /raw             toggle raw model/tool JSON display
  /exit, /quit     leave
Anything else is sent to the assistant.
Reads (search/get) run automatically; writes always ask for confirmation."""


def main():
    p = argparse.ArgumentParser(description="axtparts local LLM inventory assistant")
    p.add_argument("--url", default=os.environ.get("AXT_API_URL", ""),
                   help="axtparts api.php URL (or AXT_API_URL)")
    p.add_argument("--user", default=os.environ.get("AXT_API_USER", ""),
                   help="API user login ID (or AXT_API_USER)")
    p.add_argument("--token", default=os.environ.get("AXT_API_TOKEN", ""),
                   help="API token / password hash (or AXT_API_TOKEN)")
    p.add_argument("--ollama", default=os.environ.get("AXT_OLLAMA_URL",
                   "http://localhost:11434"), help="Ollama server URL")
    p.add_argument("--model", default=os.environ.get("AXT_MODEL", "qwen3:4b"),
                   help="Ollama model tag (default qwen3:4b)")
    p.add_argument("--ctx", type=int, default=8192, help="Ollama num_ctx")
    p.add_argument("--temp", type=float, default=0.1, help="sampling temperature")
    p.add_argument("--max-steps", type=int, default=12,
                   help="max model<->tool steps per turn")
    p.add_argument("--exec", dest="one_shot", help="run one prompt and exit")
    p.add_argument("--yes", action="store_true",
                   help="approve writes without asking (for --exec/batch)")
    p.add_argument("--raw", action="store_true", help="show raw model/tool JSON")
    args = p.parse_args()

    api = ApiClient(args.url, args.user, args.token)

    ping = api.call("ping")
    if not ping.get("status"):
        print(f"API check failed: {ping.get('error')}")
        sys.exit(1)

    if args.one_shot:
        history = []
        reply = run_turn(api, args.ollama, args.model, args.ctx, args.temp,
                         history, args.one_shot, args.max_steps,
                         args.yes, interactive=False, show_raw=args.raw)
        print(reply)
        return

    print(f"axtparts assistant — local model: {args.model} (Ollama {args.ollama})")
    print(f"API {args.url} — user '{args.user}' — type /help for commands\n")
    history = []
    show_raw = args.raw
    while True:
        try:
            user_text = input("you> ").strip()
        except (EOFError, KeyboardInterrupt):
            print()
            break
        if not user_text:
            continue
        if user_text.startswith("/"):
            cmd = user_text.split()[0].lower()
            if cmd in ("/exit", "/quit"):
                break
            if cmd == "/help":
                print(HELP_TEXT)
            elif cmd == "/reset":
                history.clear()
                print("  history cleared.")
            elif cmd == "/raw":
                show_raw = not show_raw
                print(f"  raw JSON display {'on' if show_raw else 'off'}.")
            else:
                print(f"  unknown command {cmd} — try /help")
            continue
        try:
            reply = run_turn(api, args.ollama, args.model, args.ctx, args.temp,
                             history, user_text, args.max_steps,
                             args.yes, interactive=not args.yes, show_raw=show_raw)
            print(f"\n{reply}\n")
        except KeyboardInterrupt:
            print("\n  (turn interrupted)\n")
        except SystemExit as e:
            print(f"  {e}")


if __name__ == "__main__":
    main()
