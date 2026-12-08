# axtparts API

A minimal stateless JSON API for accessing axtparts from external tools
(scripts, AI assistants). Authentication is per-user: each user sends
their login ID and their password hash as a token. No PHP sessions.

> **InfinityFree hosting note**: InfinityFree injects a JavaScript
> anti-bot challenge on every request. `curl` gets "empty reply" because
> it can't execute JavaScript. Use the `tools/api-client.py` helper
> (which solves the challenge) or make requests from a browser context.

## Authentication

The API authenticates with two headers:

| Header        | Value                                  |
|---------------|----------------------------------------|
| `X-API-User`  | The user's login ID (e.g. `api`)        |
| `X-API-Token` | The user's password hash (SSHA1 base-64) |

The password hash is the value stored in the `user.passwd` column. It is
shown in the **Add/Edit User** dialog when a password is set or changed —
copy it from the "API Token" field. It is shown once, so save it
somewhere safe.

The API user must have a role with the privileges needed for the
actions you want to perform:
- `ping`, `list_parts`, `get_part` → need `UPRIV_VIEWPARTS`
- `create_part`, `update_part` → needs `UPRIV_PARTS`
- `add_stock` → needs `UPRIV_STOCK`

The API inherits the authenticated user's privilege bits from their
role. The API can do exactly what that user can do in the web UI —
nothing more.

```bash
curl -H "X-API-User: admin" \
     -H "X-API-Token: {e8a1f2...base64hash...}=" \
     "https://axtparts.berranremzi.com/api.php?action=ping"
```

## Actions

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

## Getting your API token

1. Log in to the web UI as an admin.
2. Go to **Admin → Users** and open (or create) your user.
3. Set a password and click **Save**.
4. The **API Token (password hash)** field appears — copy the value.
5. Use it as the `X-API-Token` header value.

> Changing the password generates a new hash, which invalidates the old
> token. Copy the new hash after changing your password.

## Usage examples

### Ping (connectivity check)

```bash
curl -s -H "X-API-User: admin" \
     -H "X-API-Token: $TOKEN" \
     "https://axtparts.berranremzi.com/api.php?action=ping"
# → {"status":true,"data":{"api":"axtparts","version":"4.03",
#    "uid":1,"privileges":{"UPRIV_PARTS":true,...}}}
```

### Where to find a part (e.g. "STLinkV2")

```bash
# 1. Search for the part
curl -s -H "X-API-User: admin" -H "X-API-Token: $TOKEN" \
     "https://axtparts.berranremzi.com/api.php?action=list_parts&search=STLink"
# → {"status":true,"data":[{"partid":279,"partnumber":"AX000279M",
#    "partdescr":"STLinkV2","totalstock":2,...}]}

# 2. Get full details including stock locations
curl -s -H "X-API-User: admin" -H "X-API-Token: $TOKEN" \
     "https://axtparts.berranremzi.com/api.php?action=get_part&partid=279"
# → {"status":true,"data":{"partid":279,"partnumber":"AX000279M",
#    "partdescr":"STLinkV2","stock":[
#      {"stockid":296,"qty":2,"locref":"BENCH-3","locdescr":"Workbench 3"}
#    ],"totalstock":2}}
```

### Add a missing part + stock it

```bash
# 1. Check if it exists
curl -s -H "X-API-User: admin" -H "X-API-Token: $TOKEN" \
     "https://axtparts.berranremzi.com/api.php?action=list_parts&search=Arduino+Nano+USB-C"

# 2. If not found, create it
curl -s -H "X-API-User: admin" -H "X-API-Token: $TOKEN" \
     -H "Content-Type: application/json" \
     -d '{"partdescr": "Arduino Nano USB-C", "partcatid": 129}' \
     "https://axtparts.berranremzi.com/api.php?action=create_part"
# → {"status":true,"data":{"partid":354,"partnumber":"AX000354M","created":true}}

# 3. Add stock at a location
curl -s -H "X-API-User: admin" -H "X-API-Token: $TOKEN" \
     -H "Content-Type: application/json" \
     -d '{"partid": 354, "locid": 21, "qty": 5}' \
     "https://axtparts.berranremzi.com/api.php?action=add_stock"
# → {"status":true,"data":{"stockid":311,"newqty":5,"accumulated":false}}
```

### Update a part's category (e.g. recategorize)

```bash
curl -s -H "X-API-User: admin" -H "X-API-Token: $TOKEN" \
     -H "Content-Type: application/json" \
     -d '{"partid": 263, "partcatid": 125}' \
     "https://axtparts.berranremzi.com/api.php?action=update_part"
# → {"status":true,"data":{"partid":263,"updated":true},"error":null}
```

Only the fields you supply are changed — omitted fields are left
untouched. Set `partcatid` or `footprint` to `0` to clear them.

### Browse all parts (for organizing)

```bash
curl -s -H "X-API-User: admin" -H "X-API-Token: $TOKEN" \
     "https://axtparts.berranremzi.com/api.php?action=list_parts&limit=10000" \
     | python -m json.tool
```

## Using with a local LLM (Ollama)

`tools/llm-inventory.py` is an interactive assistant that answers questions
and performs searches/updates through this API using a local LLM via
[Ollama](https://ollama.com). Any small instruct model works; a 4B model
runs well even on a laptop CPU:

```bash
ollama pull qwen3:4b

python tools/llm-inventory.py                          # interactive chat
python tools/llm-inventory.py --exec "where is the STLink?"
```

Read-only actions (`list_parts`, `get_part`) run automatically. Writes
(`create_part`, `update_part`, `add_stock`) are always shown for
confirmation before execution (`--yes` auto-approves, e.g. for scripting).
Configuration uses the same `AXT_API_URL` / `AXT_API_USER` /
`AXT_API_TOKEN` environment variables (or `--url/--user/--token` flags)
as `api-client.py`, plus `AXT_OLLAMA_URL` (default
`http://localhost:11434`) and `AXT_MODEL` (default `qwen3:4b`).

## Using with an AI assistant (GLM)

An AI like GLM can use this API to answer questions and take actions:

| User request                          | AI workflow                                                                 |
|---------------------------------------|-----------------------------------------------------------------------------|
| "Where to find STLinkV2?"             | `list_parts&search=STLinkV2` → `get_part&partid=X` → report stock locations |
| "Where to put Arduino Nano USB-C?"    | `list_parts&search=...` → if missing: `create_part` + `add_stock`           |
| "Organize my parts"                   | `list_parts` (all) → analyze → propose changes (AI suggests, human applies) |

## Security notes

- Use HTTPS so the token is not sent in cleartext.
- The token is a password hash — treat it like a password.
- Changing the password invalidates the old token (new hash).
- The API can do exactly what the authenticated user can do — no more.

## Python client (handles InfinityFree anti-bot challenge)

The `tools/api-client.py` script solves the InfinityFree JS challenge
automatically. Install dependencies and set environment variables:

```bash
pip install requests pycryptodome

export AXT_API_URL="http://axt-dev.berranremzi.com/api.php"
export AXT_API_USER="api"
export AXT_API_TOKEN="iBXW1j6rIJ1OnfMtHyXrttQKLCmQdQNVcillIA=="

python tools/api-client.py ping
python tools/api-client.py list_parts --search Nano
python tools/api-client.py get_part --partid 3
python tools/api-client.py create_part --partdescr "Test Part" --partcatid 125
python tools/api-client.py update_part --partid 263 --partcatid 125
python tools/api-client.py add_stock --partid 3 --locid 1 --qty 5
```