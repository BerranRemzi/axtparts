# axtparts JSON API

Stateless JSON API for axtparts, served by `api.php` in the application root.
No PHP sessions are involved — every request is independently authenticated,
so it works from scripts, cron jobs, hardware clients or LLM agent tooling.

## Endpoint and authentication

```
https://<your-host>/<axtparts-path>/api.php?action=<action>
```

Every request must carry two headers:

| Header | Value |
|---|---|
| `X-API-User` | Your axtparts login ID |
| `X-API-Token` | Your **API token** — the SSHA1 password hash stored in `user.passwd` |

The token is the same value shown in the **Add/Edit User** dialog (it is the
stored password hash, never the plaintext password). Changing a user's
password changes their token and immediately invalidates the old one.

For quick one-off tests the credentials may also be passed as query
parameters `?user=...&token=...`, but headers are preferred — query strings
end up in server logs.

## Response envelope

All responses are JSON with the same three-field shape:

```json
{ "status": true|false, "data": <object|null>, "error": <string|null> }
```

- `status:true` — the request succeeded, `error` is null.
- `status:false` — the request was refused; `error` holds a human-readable
  reason. Common causes: missing/invalid credentials
  ("Authentication required...", "Authentication failed."), insufficient
  privileges ("Insufficient privileges."), unknown action, or
  action-specific validation messages (e.g. "Resulting qty would be
  negative ...").

## Actions

### Discovery

#### `ping` (GET)
Connectivity, authentication and privilege check. Returns the API name and
version, your `uid`, a boolean map of the privilege bits your role grants,
and an `actions` catalog describing every supported action and its
parameters — clients can self-discover capabilities from this.

### Parts (read: `UPRIV_VIEWPARTS`, write: `UPRIV_PARTS`)

#### `list_parts` (GET)
Optional: `search` (substring match on partdescr and partnumber),
`partcatid`, `limit` (default 1000, max 10000), `offset`.
Returns part rows with `partid, partnumber, partdescr, partcatid, catdescr,
footprint, fprintdescr, totalstock`.

#### `get_part` (GET)
Required: `partid`. Returns the full record plus a `stock[]` array
(`stockid, qty, note, locid, locref, locdescr`) and `totalstock`.

#### `create_part` (POST JSON)
Required: `partdescr`. Optional: `partcatid` (0 = uncategorised),
`footprint` (0 = none). The partnumber is generated automatically
(`AXxxxxxx`). Returns the new `partid` and `partnumber`.

#### `update_part` (POST JSON)
Required: `partid`. Optional (any subset): `partdescr`, `partcatid`,
`footprint`. Omitted fields are untouched; id 0 clears the link.

### Stock (read: `UPRIV_VIEWPARTS`, write: `UPRIV_STOCK`)

#### `add_stock` (POST JSON)
Required: `partid`, `locid`. Optional: `qty` (default 1, non-negative),
`note`.
If a stock entry already exists for that part **and** location the quantity
is accumulated into it (and the note replaced if provided); otherwise a new
entry is created. Returns `stockid`, `newqty`, `accumulated`.
*Note: accumulate semantics are not idempotent — a retried request adds
again. For exact-set corrections use `update_stock`.*

#### `list_stock` (GET)
Optional filters: `partid`, `locid`, `search` (matches partdescr,
partnumber, locref and stock note), `qty_min`, `qty_max`, `limit`, `offset`.
Returns `{ entries: [...], count, totalqty }` where each entry carries
`stockid, qty, note, partid, partnumber, partdescr, locid, locref, locdescr`.

#### `update_stock` (POST JSON)
Required: `stockid`, `mode`, `qty`. Optional: `note` (replaces the note
when non-empty).
- `mode:"set"` — `qty` is the new absolute quantity (0..1000000).
- `mode:"delta"` — `qty` is added to the current quantity (may be negative
  to remove stock; magnitude capped at 1000000).
The result is refused if it would go below 0. Returns `oldqty` and `newqty`.

#### `transfer_stock` (POST JSON)
Move quantity between locations in one atomic call.
Required: `stockid` (source entry), `to_locid`, `qty` (1..source qty).
Optional: `note` for the destination entry.
The source entry is shrunk (or removed when emptied) and the destination
merges into an existing part+location entry when one exists. Returns the
post-move `source` and `dest` rows.

#### `delete_stock` (POST JSON)
Required: `stockid`, **`confirm:true`** — destructive calls are refused
without the explicit confirm flag. Returns the deleted row (with part and
location names) so the client can recreate it if the deletion was wrong.

### Locations (read: `UPRIV_VIEWPARTS`, write: `UPRIV_STOCKLOCN`)

#### `list_locations` (GET)
Optional: `search` (matches locref or locdescr), `limit`, `offset`.
Returns each location with its live `totalqty` and `partcount`.

#### `create_location` (POST JSON)
Required: `locref` (unique, e.g. "Box-Parts-2"). Optional: `locdescr`.
Returns the new `locid`. Duplicate locref is refused.

#### `update_location` (POST JSON)
Required: `locid`. Optional (any subset): `locref` (checked for uniqueness
against other locations), `locdescr`.

#### `delete_location` (POST JSON)
Required: `locid`, **`confirm:true`**.
Refused while any stock rows still reference the location — move or delete
the stock first. The error message includes how many entries remain.
Returns the deleted row for undo.

### Catalog and audit (read: `UPRIV_VIEWPARTS`)

#### `list_categories` (GET)
Optional: `search`, `limit`, `offset`. Returns `partcatid, catdescr,
datadir` — resolve these IDs before `create_part`/`update_part`.

#### `list_footprints` (GET)
Optional: `search`, `limit`, `offset`. Returns `fprintid, fprintdescr`.

#### `list_log` (GET)
Read the audit trail. Optional: `logtype`, `uid`, `since` (YYYY-MM-DD),
`limit` (default 100), `offset`. Most recent first. Every API write is
logged, so this doubles as a verification/undo trail for automated clients.

## Conventions

- **Pagination**: `limit` + `offset` on every list endpoint (default 1000,
  max 10000; `list_log` defaults to 100).
- **Destructive guard**: `delete_stock` and `delete_location` require
  `"confirm": true` in the JSON body and always return the removed row.
- **Readback**: write actions return the resulting state (new quantities,
  moved rows) so clients can verify intent without a second call.
- **Audit**: every write appends to the `log` table (`list_log` to read).
- **POST bodies**: send `Content-Type: application/json`; string values are
  trimmed and SQL-escaped server-side.

## Recommended client loop (agents and scripts)

1. `ping` — verify token, privileges and learn the action catalog.
2. Resolve names to IDs with the read actions (`list_parts`, `list_locations`,
   `list_categories`).
3. Mutate with the write actions.
4. Read back (`get_part` / `list_stock` / `list_log`) and compare against
   intent before proceeding.

Create a dedicated API user with only the privileges it needs
(`UPRIV_VIEWPARTS` plus `UPRIV_STOCK`/`UPRIV_STOCKLOCN` for inventory work)
rather than driving the API with an admin account.

## curl examples

```bash
BASE="https://example.com/axtparts/api.php"
AUTH=(-H "X-API-User: mylogin" -H "X-API-Token: mytokenhash")

# discover
curl "${AUTH[@]}" "$BASE?action=ping"

# find a part and add 10 pcs at location 2
curl "${AUTH[@]}" "$BASE?action=list_parts&search=1N4007"
curl -X POST "${AUTH[@]}" -H "Content-Type: application/json" \
     -d '{"partid":213,"locid":2,"qty":10,"note":"reel"}' \
     "$BASE?action=add_stock"

# correct the count to exactly 25, then move 8 elsewhere
curl -X POST "${AUTH[@]}" -H "Content-Type: application/json" \
     -d '{"stockid":313,"mode":"set","qty":25}' \
     "$BASE?action=update_stock"
curl -X POST "${AUTH[@]}" -H "Content-Type: application/json" \
     -d '{"stockid":313,"to_locid":9,"qty":8}' \
     "$BASE?action=transfer_stock"

# remove an entry
curl -X POST "${AUTH[@]}" -H "Content-Type: application/json" \
     -d '{"stockid":313,"confirm":true}' \
     "$BASE?action=delete_stock"
```

## Hosting note (shared/free hosts)

Some shared hosts (e.g. InfinityFree) front requests with a JavaScript
anti-bot challenge that sets a `__test` cookie. Browser and interactive
clients are unaffected; plain HTTP clients must solve/echo that cookie to
reach `api.php`. The bundled `tools/test-api-*.php` scripts demonstrate the
challenge-solving handshake.
