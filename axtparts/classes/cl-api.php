<?php
// ********************************************
// Copyright 2003-2023 AXT Systems Pty Limited.
// All rights reserved.
// Author: Geoff Swan
// ********************************************
// Minimal stateless JSON API for axtparts.
//
// Authentication:
//   The API does NOT use PHP sessions. Each user authenticates with
//   their login ID (header "X-API-User") and their password hash
//   (header "X-API-Token"). The hash is the SSHA1 base-64 string
//   stored in the user.passwd column — the same value shown in the
//   Add/Edit User dialog when a password is set or changed.
//
// Authorisation:
//   The API inherits the authenticated user's privilege bits from
//   their role. The API can do exactly what that user can do in the
//   web UI — nothing more, nothing less.
//
// All responses are JSON:
//   { "status": true|false, "data": ..., "error": "..." }

class axtparts_api
{
    private $dbh;
    private $myparts;
    private $uid;
    private $privilege;

    // ---------------------------------------------------------------
    // Construction / authentication
    // ---------------------------------------------------------------

    public function
    __construct($dbh)
    {
        $this->dbh = $dbh;
        $this->myparts = new axtparts();
        $this->uid = false;
        $this->privilege = 0;
    }

    /**
    * Authenticate the request using login ID + password hash.
    * Loads the user's privilege mask (from their role) so the API
    * can enforce the same per-user privileges as the web UI.
    *
    * @param string $loginid  login ID supplied by the client
    * @param string $token    password hash (SSHA1 base-64) supplied by the client
    * @return boolean true if authenticated, false otherwise
    */
    public function
    Authenticate($loginid, $token)
    {
        if (!is_string($loginid) || $loginid === "")
            return false;
        if (!is_string($token) || $token === "")
            return false;

        // Load the user row (joins role, so privilege comes from the role).
        $u = $this->myparts->UserRead($this->dbh, false, $loginid);
        if ($u["status"] !== true || !isset($u["user"][0]))
            return false;

        $user = $u["user"][0];

        // Refuse if the user is inactive or not permitted to log in.
        if (!defined("USERSTATUS_ACTIVE") || $user["status"] != USERSTATUS_ACTIVE)
            return false;
        if (!defined("UPRIV_USERLOGIN") || !($user["privilege"] & UPRIV_USERLOGIN))
            return false;

        // Constant-time comparison of the provided token against the
        // stored password hash. No plaintext password is ever needed.
        if (!hash_equals($user["passwd"], $token))
            return false;

        $this->uid = (int)$user["uid"];
        $this->privilege = (int)$user["privilege"];
        return true;
    }

    /**
    * Returns true if the API user holds the given privilege bit.
    */
    public function
    HasPrivilege($priv)
    {
        return ($this->privilege & $priv) ? true : false;
    }

    public function
    UID()
    {
        return $this->uid;
    }

    // ---------------------------------------------------------------
    // Response helpers
    // ---------------------------------------------------------------

    public function
    Ok($data = null)
    {
        return array("status" => true, "data" => $data, "error" => null);
    }

    public function
    Fail($error, $data = null)
    {
        return array("status" => false, "data" => $data, "error" => $error);
    }

    public function
    SendJSON($rv)
    {
        if (!headers_sent())
        {
            header("Content-Type: application/json; charset=UTF-8");
            header("Cache-Control: no-store, no-cache, must-revalidate");
        }
        echo json_encode($rv, JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
    }

    // ---------------------------------------------------------------
    // Actions
    // ---------------------------------------------------------------

    /**
    * List part categories (pgroups). Optional: search, limit, offset.
    */
    public function
    ListCategories($filters = array())
    {
        if (!$this->HasPrivilege(UPRIV_VIEWPARTS))
            return $this->Fail("Insufficient privileges.");

        $conds = array();
        if (isset($filters["search"]) && is_string($filters["search"]) && trim($filters["search"]) !== "")
        {
            $term = "%".$this->dbh->real_escape_string(trim($filters["search"]))."%";
            $conds[] = "(pgroups.catdescr like '".$term."' or pgroups.datadir like '".$term."')";
        }

        list($limit, $offset) = $this->PageParams($filters);

        $q = "select pgroups.partcatid, pgroups.catdescr, pgroups.datadir "
           . "\n from pgroups "
           . $this->WhereClause($conds)
           . "\n order by pgroups.catdescr asc "
           . "\n limit ".$limit." offset ".$offset;
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $rows = array();
        while ($r = $s->fetch_assoc())
        {
            $r["partcatid"] = (int)$r["partcatid"];
            $rows[] = $r;
        }
        $s->free();
        return $this->Ok($rows);
    }

    /**
    * List part footprints. Optional: search, limit, offset.
    */
    public function
    ListFootprints($filters = array())
    {
        if (!$this->HasPrivilege(UPRIV_VIEWPARTS))
            return $this->Fail("Insufficient privileges.");

        $conds = array();
        if (isset($filters["search"]) && is_string($filters["search"]) && trim($filters["search"]) !== "")
        {
            $term = "%".$this->dbh->real_escape_string(trim($filters["search"]))."%";
            $conds[] = "footprint.fprintdescr like '".$term."'";
        }

        list($limit, $offset) = $this->PageParams($filters);

        $q = "select footprint.fprintid, footprint.fprintdescr "
           . "\n from footprint "
           . $this->WhereClause($conds)
           . "\n order by footprint.fprintdescr asc "
           . "\n limit ".$limit." offset ".$offset;
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $rows = array();
        while ($r = $s->fetch_assoc())
        {
            $r["fprintid"] = (int)$r["fprintid"];
            $rows[] = $r;
        }
        $s->free();
        return $this->Ok($rows);
    }

    /**
    * Read the audit log. Optional: logtype, uid, since ("YYYY-MM-DD"),
    * limit (max 10000, default 100), offset. Most recent first.
    */
    public function
    ListLog($filters = array())
    {
        if (!$this->HasPrivilege(UPRIV_VIEWPARTS))
            return $this->Fail("Insufficient privileges.");

        $conds = array();
        if (isset($filters["logtype"]) && is_numeric($filters["logtype"]))
            $conds[] = "log.logtype='".$this->dbh->real_escape_string((int)$filters["logtype"])."'";
        if (isset($filters["uid"]) && is_numeric($filters["uid"]))
            $conds[] = "log.uid='".$this->dbh->real_escape_string((int)$filters["uid"])."'";
        if (isset($filters["since"]) && is_string($filters["since"]) && trim($filters["since"]) !== "")
        {
            $since = trim($filters["since"]);
            if (preg_match('/^\d{4}-\d{2}-\d{2}$/', $since))
                $conds[] = "log.logdate >= '".$since." 00:00:00'";
        }

        $limit  = isset($filters["limit"])  ? max(1, min(10000, (int)$filters["limit"]))  : 100;
        $offset = isset($filters["offset"]) ? max(0, (int)$filters["offset"]) : 0;

        $q = "select log.logid, log.logtype, log.logdate, log.uid, "
           . "\n user.loginid, log.logmsg "
           . "\n from log "
           . "\n left join user on user.uid=log.uid "
           . $this->WhereClause($conds)
           . "\n order by log.logid desc "
           . "\n limit ".$limit." offset ".$offset;
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $rows = array();
        while ($r = $s->fetch_assoc())
        {
            $r["logid"]   = (int)$r["logid"];
            $r["logtype"] = (int)$r["logtype"];
            $r["uid"]     = (int)$r["uid"];
            $rows[] = $r;
        }
        $s->free();
        return $this->Ok($rows);
    }

    /**
    * Connectivity + privilege check.
    */
    public function
    Ping()
    {
        return $this->Ok(array(
            "api"        => "axtparts",
            "version"    => defined("ENGPARTSVERSION") ? ENGPARTSVERSION : "unknown",
            "uid"        => $this->uid,
            "privileges" => $this->DescribePrivileges(),
            "actions"    => array(
                "ping"             => "GET  - connectivity + privilege check",
                "list_parts"       => "GET  - params: search, partcatid, limit, offset",
                "get_part"         => "GET  - params: partid",
                "create_part"      => "POST - body: partdescr, partcatid?, footprint?",
                "update_part"      => "POST - body: partid, partdescr?, partcatid?, footprint?",
                "add_stock"        => "POST - body: partid, locid, qty?, note? (accumulates)",
                "list_stock"       => "GET  - params: partid?|locid?|search?, qty_min?, qty_max?, limit, offset",
                "update_stock"     => "POST - body: stockid, mode(set|delta), qty, note?",
                "delete_stock"     => "POST - body: stockid, confirm:true",
                "transfer_stock"  => "POST - body: stockid, to_locid, qty, note?",
                "list_locations"  => "GET  - params: search?, limit, offset",
                "create_location" => "POST - body: locref, locdescr?",
                "update_location" => "POST - body: locid, locref?, locdescr?",
                "delete_location" => "POST - body: locid, confirm:true",
                "list_categories" => "GET  - params: search?, limit, offset",
                "list_footprints" => "GET  - params: search?, limit, offset",
                "list_log"        => "GET  - params: logtype?, uid?, since?, limit, offset",
            ),
        ));
    }

    /**
    * List parts with their current category, footprint and stock summary.
    * Supports optional filters: partcatid, search (matches partdescr or
    * partnumber), limit (default 1000, max 10000), offset (default 0).
    */
    public function
    ListParts($filters = array())
    {
        if (!$this->HasPrivilege(UPRIV_VIEWPARTS))
            return $this->Fail("Insufficient privileges.");

        $where = array();
        if (isset($filters["partcatid"]) && is_numeric($filters["partcatid"]))
            $where[] = "parts.partcatid='".$this->dbh->real_escape_string($filters["partcatid"])."'";
        if (isset($filters["search"]) && is_string($filters["search"]) && trim($filters["search"]) !== "")
        {
            $term = "%".$this->dbh->real_escape_string(trim($filters["search"]))."%";
            $where[] = "(parts.partdescr like '".$term."' or parts.partnumber like '".$term."')";
        }

        $limit  = isset($filters["limit"])  ? max(1, min(10000, (int)$filters["limit"]))  : 1000;
        $offset = isset($filters["offset"]) ? max(0, (int)$filters["offset"]) : 0;

        $q = "select parts.partid, parts.partnumber, parts.partdescr, "
           . "\n parts.partcatid, pgroups.catdescr, "
           . "\n parts.footprint, footprint.fprintdescr, "
           . "\n coalesce(sum(stock.qty), 0) as totalqty "
           . "\n from parts "
           . "\n left join pgroups on pgroups.partcatid=parts.partcatid "
           . "\n left join footprint on footprint.fprintid=parts.footprint "
           . "\n left join stock on stock.partid=parts.partid ";
        if (count($where) > 0)
            $q .= "\n where ".implode(" and ", $where)." ";
        $q .= "\n group by parts.partid, parts.partnumber, parts.partdescr, "
            . "\n parts.partcatid, pgroups.catdescr, parts.footprint, footprint.fprintdescr "
            . "\n order by parts.partnumber asc "
            . "\n limit ".$limit." offset ".$offset;

        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $rows = array();
        while ($r = $s->fetch_assoc())
        {
            $r["partid"]     = (int)$r["partid"];
            $r["partcatid"]  = (int)$r["partcatid"];
            $r["footprint"]  = (int)$r["footprint"];
            $r["totalstock"] = (int)$r["totalqty"];
            unset($r["totalqty"]);
            $rows[] = $r;
        }
        $s->free();
        return $this->Ok($rows);
    }

    /**
    * Get a single part with full details (category, footprint, stock
    * breakdown across all locations). Required: partid.
    */
    public function
    GetPart($partid)
    {
        if (!$this->HasPrivilege(UPRIV_VIEWPARTS))
            return $this->Fail("Insufficient privileges.");
        if (!is_numeric($partid))
            return $this->Fail("partid must be numeric.");

        $pid = (int)$partid;

        $q = "select parts.partid, parts.partnumber, parts.partdescr, "
           . "\n parts.partcatid, pgroups.catdescr, pgroups.datadir, "
           . "\n parts.footprint, footprint.fprintdescr "
           . "\n from parts "
           . "\n left join pgroups on pgroups.partcatid=parts.partcatid "
           . "\n left join footprint on footprint.fprintid=parts.footprint "
           . "\n where parts.partid='".$this->dbh->real_escape_string($pid)."' ";
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);
        $r = $s->fetch_assoc();
        $s->free();
        if (!$r)
            return $this->Fail("Part not found.");

        $r["partid"]    = (int)$r["partid"];
        $r["partcatid"] = (int)$r["partcatid"];
        $r["footprint"] = (int)$r["footprint"];

        // Attach stock breakdown.
        $q_stk = "select stock.stockid, stock.qty, stock.note, "
               . "\n stock.locid, locn.locref, locn.locdescr "
               . "\n from stock "
               . "\n left join locn on locn.locid=stock.locid "
               . "\n where stock.partid='".$this->dbh->real_escape_string($pid)."' "
               . "\n order by locn.locref asc ";
        $s_stk = $this->dbh->query($q_stk);
        $stockrows = array();
        $totalstock = 0;
        if ($s_stk)
        {
            while ($r_stk = $s_stk->fetch_assoc())
            {
                $r_stk["stockid"] = (int)$r_stk["stockid"];
                $r_stk["locid"]   = (int)$r_stk["locid"];
                $r_stk["qty"]     = (int)$r_stk["qty"];
                $totalstock += $r_stk["qty"];
                $stockrows[] = $r_stk;
            }
            $s_stk->free();
        }
        $r["stock"]      = $stockrows;
        $r["totalstock"] = $totalstock;

        return $this->Ok($r);
    }

    /**
    * Create a new part. Generates the part number automatically using the
    * same CalcPartNumber algorithm as the web UI.
    * Required: partdescr. Optional: partcatid (default 0), footprint (default 0).
    * Returns the new partid and partnumber.
    */
    public function
    CreatePart($partdescr, $partcatid = 0, $footprint = 0)
    {
        if (!$this->HasPrivilege(UPRIV_PARTS))
            return $this->Fail("Insufficient privileges.");
        if (!is_string($partdescr) || trim($partdescr) === "")
            return $this->Fail("partdescr is required.");

        $partdescr = trim($partdescr);
        $partcatid = is_numeric($partcatid) ? (int)$partcatid : 0;
        $footprint = is_numeric($footprint) ? (int)$footprint : 0;

        // If a category was specified, verify it exists.
        if ($partcatid !== 0)
        {
            $nc = $this->myparts->ReturnCountOf($this->dbh, "pgroups", "partcatid", "partcatid", $partcatid);
            if ($nc == 0)
                return $this->Fail("Category ".$partcatid." does not exist.");
        }

        // If a footprint was specified, verify it exists.
        if ($footprint !== 0)
        {
            $nf = $this->myparts->ReturnCountOf($this->dbh, "footprint", "fprintid", "fprintid", $footprint);
            if ($nf == 0)
                return $this->Fail("Footprint ".$footprint." does not exist.");
        }

        $q = "insert into parts "
           . "\n set "
           . "\n partdescr='".$this->dbh->real_escape_string($partdescr)."', "
           . "\n partcatid='".$this->dbh->real_escape_string($partcatid)."', "
           . "\n footprint='".$this->dbh->real_escape_string($footprint)."' ";
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $newpartid = (int)$this->dbh->insert_id;
        $partnum = $this->myparts->CalcPartNumber(
            str_pad($newpartid, 6, "0", STR_PAD_LEFT), PARTPREFIX);

        $q2 = "update parts "
            . "\n set partnumber='".$this->dbh->real_escape_string($partnum)."' "
            . "\n where partid='".$this->dbh->real_escape_string($newpartid)."' ";
        $s2 = $this->dbh->query($q2);
        if (!$s2)
            return $this->Fail("Database error on partnumber update: ".$this->dbh->error);

        $this->myparts->LogSave($this->dbh, LOGTYPE_PARTNEW, $this->uid,
            "API: Part created: ".$partdescr);
        return $this->Ok(array(
            "partid"     => $newpartid,
            "partnumber" => $partnum,
            "created"    => true,
        ));
    }

    /**
    * Add a stock entry (quantity of a part at a location).
    * If a stock entry already exists for the same partid + locid, the
    * qty is added to it (accumulates). Otherwise a new row is created.
    * Required: partid, locid. Optional: qty (default 1), note (default "").
    */
    public function
    AddStock($partid, $locid, $qty = 1, $note = "")
    {
        if (!$this->HasPrivilege(UPRIV_STOCK))
            return $this->Fail("Insufficient privileges.");
        if (!is_numeric($partid))
            return $this->Fail("partid must be numeric.");
        if (!is_numeric($locid))
            return $this->Fail("locid must be numeric.");
        if (!is_numeric($qty) || (int)$qty < 0)
            return $this->Fail("qty must be a non-negative integer.");

        $pid    = (int)$partid;
        $lid    = (int)$locid;
        $qtyval = (int)$qty;
        $note   = is_string($note) ? trim($note) : "";

        // Verify the part exists.
        $np = $this->myparts->ReturnCountOf($this->dbh, "parts", "partid", "partid", $pid);
        if ($np == 0)
            return $this->Fail("Part does not exist.");

        // Verify the location exists.
        $nl = $this->myparts->ReturnCountOf($this->dbh, "locn", "locid", "locid", $lid);
        if ($nl == 0)
            return $this->Fail("Location does not exist.");

        // Check if a stock entry already exists for this part+location.
        $q_find = "select stockid, qty from stock "
                . "\n where partid='".$this->dbh->real_escape_string($pid)."' "
                . "\n and locid='".$this->dbh->real_escape_string($lid)."' "
                . "\n limit 1 ";
        $s_find = $this->dbh->query($q_find);
        if (!$s_find)
            return $this->Fail("Database error: ".$this->dbh->error);

        if ($s_find->num_rows > 0)
        {
            // Accumulate into the existing entry.
            $r_find = $s_find->fetch_assoc();
            $stockid = (int)$r_find["stockid"];
            $existing_qty = (int)$r_find["qty"];
            $s_find->free();

            $newqty = $existing_qty + $qtyval;
            $q = "update stock "
               . "\n set qty='".$this->dbh->real_escape_string($newqty)."' ";
            if ($note !== "")
                $q .= ", note='".$this->dbh->real_escape_string($note)."' ";
            $q .= "\n where stockid='".$this->dbh->real_escape_string($stockid)."' ";
            $s = $this->dbh->query($q);
            if (!$s)
                return $this->Fail("Database error: ".$this->dbh->error);

            $this->myparts->LogSave($this->dbh, LOGTYPE_PARTLOCNASSIGN, $this->uid,
                "API: Stock added: +".$qtyval." to location ".$lid." for part ".$pid);
            return $this->Ok(array(
                "stockid"    => $stockid,
                "newqty"     => $newqty,
                "accumulated"=> true,
            ));
        }
        $s_find->free();

        // Create a new stock entry.
        $q = "insert into stock "
           . "\n set "
           . "\n qty='".$this->dbh->real_escape_string($qtyval)."', "
           . "\n note='".$this->dbh->real_escape_string($note)."', "
           . "\n locid='".$this->dbh->real_escape_string($lid)."', "
           . "\n partid='".$this->dbh->real_escape_string($pid)."' ";
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $newid = (int)$this->dbh->insert_id;
        $this->myparts->LogSave($this->dbh, LOGTYPE_PARTLOCNASSIGN, $this->uid,
            "API: Stock created: ".$qtyval." at location ".$lid." for part ".$pid);
        return $this->Ok(array(
            "stockid"    => $newid,
            "newqty"     => $qtyval,
            "accumulated"=> false,
        ));
    }

    /**
    * Update an existing part's mutable attributes.
    * Required: partid. Optional (any subset): partdescr, partcatid,
    * footprint. Only the supplied fields are changed; omitted fields
    * are left untouched. partcatid/footprint may be set to 0 to clear
    * them. Returns the updated partid.
    */
    public function
    UpdatePart($partid, $fields = array())
    {
        if (!$this->HasPrivilege(UPRIV_PARTS))
            return $this->Fail("Insufficient privileges.");
        if (!is_numeric($partid))
            return $this->Fail("partid must be numeric.");

        $pid = (int)$partid;

        // Verify the part exists.
        $np = $this->myparts->ReturnCountOf($this->dbh, "parts", "partid", "partid", $pid);
        if ($np == 0)
            return $this->Fail("Part does not exist.");

        // Build the SET clause from only the supplied, recognised fields.
        $sets = array();
        $logparts = array();

        if (array_key_exists("partdescr", $fields))
        {
            $d = is_string($fields["partdescr"]) ? trim($fields["partdescr"]) : "";
            if ($d === "")
                return $this->Fail("partdescr must not be empty.");
            $sets[] = "partdescr='".$this->dbh->real_escape_string($d)."'";
            $logparts[] = "partdescr='".$d."'";
        }

        if (array_key_exists("partcatid", $fields))
        {
            $cid = is_numeric($fields["partcatid"]) ? (int)$fields["partcatid"] : 0;
            if ($cid !== 0)
            {
                $nc = $this->myparts->ReturnCountOf($this->dbh, "pgroups", "partcatid", "partcatid", $cid);
                if ($nc == 0)
                    return $this->Fail("Category ".$cid." does not exist.");
            }
            $sets[] = "partcatid='".$this->dbh->real_escape_string($cid)."'";
            $logparts[] = "partcatid=".$cid;
        }

        if (array_key_exists("footprint", $fields))
        {
            $fid = is_numeric($fields["footprint"]) ? (int)$fields["footprint"] : 0;
            if ($fid !== 0)
            {
                $nf = $this->myparts->ReturnCountOf($this->dbh, "footprint", "fprintid", "fprintid", $fid);
                if ($nf == 0)
                    return $this->Fail("Footprint ".$fid." does not exist.");
            }
            $sets[] = "footprint='".$this->dbh->real_escape_string($fid)."'";
            $logparts[] = "footprint=".$fid;
        }

        if (count($sets) === 0)
            return $this->Fail("No updatable fields supplied (partdescr, partcatid, footprint).");

        $q = "update parts "
           . "\n set ".implode(", ", $sets)." "
           . "\n where partid='".$this->dbh->real_escape_string($pid)."' ";
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $this->myparts->LogSave($this->dbh, LOGTYPE_PARTCHANGE, $this->uid,
            "API: Part updated: ".$pid." (".implode(", ", $logparts).")");
        return $this->Ok(array(
            "partid"  => $pid,
            "updated" => true,
        ));
    }

    /**
    * List stock locations with the total qty stored at each.
    * Optional: search (matches locref or locdescr), limit, offset.
    */
    public function
    ListLocations($filters = array())
    {
        if (!$this->HasPrivilege(UPRIV_VIEWPARTS))
            return $this->Fail("Insufficient privileges.");

        $conds = array();
        if (isset($filters["search"]) && is_string($filters["search"]) && trim($filters["search"]) !== "")
        {
            $term = "%".$this->dbh->real_escape_string(trim($filters["search"]))."%";
            $conds[] = "(locn.locref like '".$term."' or locn.locdescr like '".$term."')";
        }

        list($limit, $offset) = $this->PageParams($filters);

        $q = "select locn.locid, locn.locref, locn.locdescr, "
           . "\n coalesce(sum(stock.qty), 0) as totalqty, "
           . "\n count(distinct stock.partid) as partcount "
           . "\n from locn "
           . "\n left join stock on stock.locid=locn.locid "
           . $this->WhereClause($conds)
           . "\n group by locn.locid, locn.locref, locn.locdescr "
           . "\n order by locn.locref asc "
           . "\n limit ".$limit." offset ".$offset;
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $rows = array();
        while ($r = $s->fetch_assoc())
        {
            $r["locid"]     = (int)$r["locid"];
            $r["totalqty"]  = (int)$r["totalqty"];
            $r["partcount"] = (int)$r["partcount"];
            $rows[] = $r;
        }
        $s->free();
        return $this->Ok($rows);
    }

    /**
    * Create a new stock location.
    * Required: locref. Optional: locdescr.
    * Returns the new locid.
    */
    public function
    CreateLocation($locref, $locdescr = "")
    {
        if (!$this->HasPrivilege(UPRIV_STOCKLOCN))
            return $this->Fail("Insufficient privileges.");
        if (!is_string($locref) || trim($locref) === "")
            return $this->Fail("locref is required.");

        $locref   = trim($locref);
        $locdescr = is_string($locdescr) ? trim($locdescr) : "";

        // Verify the locref is unique.
        $n = $this->myparts->ReturnCountOf($this->dbh, "locn", "locid", "locref", $locref);
        if ($n > 0)
            return $this->Fail("Location reference '".$locref."' already exists.");

        $q = "insert into locn "
           . "\n set "
           . "\n locref='".$this->dbh->real_escape_string($locref)."', "
           . "\n locdescr='".$this->dbh->real_escape_string($locdescr)."' ";
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $newid = (int)$this->dbh->insert_id;
        $this->myparts->LogSave($this->dbh, LOGTYPE_PARTLOCNNEW, $this->uid,
            "API: Location created: ".$locref);
        return $this->Ok(array(
            "locid"   => $newid,
            "locref"  => $locref,
            "created" => true,
        ));
    }

    /**
    * Update an existing stock location's mutable attributes.
    * Required: locid. Optional (any subset): locref, locdescr.
    */
    public function
    UpdateLocation($locid, $fields = array())
    {
        if (!$this->HasPrivilege(UPRIV_STOCKLOCN))
            return $this->Fail("Insufficient privileges.");
        if (!is_numeric($locid))
            return $this->Fail("locid must be numeric.");

        $lid = (int)$locid;

        $n = $this->myparts->ReturnCountOf($this->dbh, "locn", "locid", "locid", $lid);
        if ($n == 0)
            return $this->Fail("Location does not exist.");

        $sets = array();
        $logparts = array();

        if (array_key_exists("locref", $fields))
        {
            $ref = is_string($fields["locref"]) ? trim($fields["locref"]) : "";
            if ($ref === "")
                return $this->Fail("locref must not be empty.");
            $nref = $this->myparts->ReturnCountOf($this->dbh, "locn", "locid", "locref", $ref);
            if ($nref > 0)
            {
                $q_dup = "select locid from locn where locref='".$this->dbh->real_escape_string($ref)."' ";
                $s_dup = $this->dbh->query($q_dup);
                $dup_id = $s_dup ? (int)$s_dup->fetch_assoc()["locid"] : -1;
                if ($s_dup) $s_dup->free();
                if ($dup_id !== $lid)
                    return $this->Fail("Location reference '".$ref."' already exists.");
            }
            $sets[] = "locref='".$this->dbh->real_escape_string($ref)."'";
            $logparts[] = "locref='".$ref."'";
        }

        if (array_key_exists("locdescr", $fields))
        {
            $desc = is_string($fields["locdescr"]) ? trim($fields["locdescr"]) : "";
            $sets[] = "locdescr='".$this->dbh->real_escape_string($desc)."'";
            $logparts[] = "locdescr='".$desc."'";
        }

        if (count($sets) === 0)
            return $this->Fail("No updatable fields supplied (locref, locdescr).");

        $q = "update locn "
           . "\n set ".implode(", ", $sets)." "
           . "\n where locid='".$this->dbh->real_escape_string($lid)."' ";
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $this->myparts->LogSave($this->dbh, LOGTYPE_PARTLOCNCHANGE, $this->uid,
            "API: Location updated: ".$lid." (".implode(", ", $logparts).")");
        return $this->Ok(array(
            "locid"   => $lid,
            "updated" => true,
        ));
    }

    /**
    * Delete a stock location. Requires confirm:true. Refuses while any
    * stock row still references the location. Returns the deleted row
    * so the client can recreate/undo if needed.
    */
    public function
    DeleteLocation($locid, $confirm = false)
    {
        if (!$this->HasPrivilege(UPRIV_STOCKLOCN))
            return $this->Fail("Insufficient privileges.");
        if (!is_numeric($locid))
            return $this->Fail("locid must be numeric.");

        $chk = $this->ConfirmRequired($confirm, "delete a location");
        if ($chk !== true)
            return $chk;

        $lid = (int)$locid;

        // Guard: refuse while stock still references this location.
        $n = $this->myparts->ReturnCountOf($this->dbh, "stock", "stockid", "locid", $lid);
        if ($n > 0)
            return $this->Fail("Location still holds ".$n." stock entr".($n == 1 ? "y" : "ies").
                "; move or delete the stock first.");

        $q_row = "select locid, locref, locdescr from locn "
               . "\n where locid='".$this->dbh->real_escape_string($lid)."' ";
        $s_row = $this->dbh->query($q_row);
        if (!$s_row)
            return $this->Fail("Database error: ".$this->dbh->error);
        $row = $s_row->fetch_assoc();
        $s_row->free();
        if (!$row)
            return $this->Fail("Location not found.");
        $row["locid"] = (int)$row["locid"];

        $q = "delete from locn "
           . "\n where locid='".$this->dbh->real_escape_string($lid)."' ";
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $this->myparts->LogSave($this->dbh, LOGTYPE_PARTLOCNDELETE, $this->uid,
            "API: Location deleted: ".$row["locref"]);
        return $this->Ok(array(
            "deleted" => true,
            "row"     => $row,
        ));
    }

    /**
    * List stock entries across the inventory. Exactly one of partid,
    * locid or search is expected; with none supplied, the whole stock
    * list is paged through. Optional: qty_min, qty_max, limit, offset.
    */
    public function
    ListStock($filters = array())
    {
        if (!$this->HasPrivilege(UPRIV_VIEWPARTS))
            return $this->Fail("Insufficient privileges.");

        $conds = array();
        if (isset($filters["partid"]) && is_numeric($filters["partid"]))
            $conds[] = "stock.partid='".$this->dbh->real_escape_string((int)$filters["partid"])."'";
        if (isset($filters["locid"]) && is_numeric($filters["locid"]))
            $conds[] = "stock.locid='".$this->dbh->real_escape_string((int)$filters["locid"])."'";
        if (isset($filters["search"]) && is_string($filters["search"]) && trim($filters["search"]) !== "")
        {
            $term = "%".$this->dbh->real_escape_string(trim($filters["search"]))."%";
            $conds[] = "(parts.partdescr like '".$term."' or parts.partnumber like '".$term.
                "' or locn.locref like '".$term."' or stock.note like '".$term."')";
        }
        if (isset($filters["qty_min"]) && is_numeric($filters["qty_min"]))
            $conds[] = "stock.qty >= '".$this->dbh->real_escape_string((int)$filters["qty_min"])."'";
        if (isset($filters["qty_max"]) && is_numeric($filters["qty_max"]))
            $conds[] = "stock.qty <= '".$this->dbh->real_escape_string((int)$filters["qty_max"])."'";

        list($limit, $offset) = $this->PageParams($filters);

        $q = "select stock.stockid, stock.qty, stock.note, "
           . "\n stock.partid, parts.partnumber, parts.partdescr, "
           . "\n stock.locid, locn.locref, locn.locdescr "
           . "\n from stock "
           . "\n left join parts on parts.partid=stock.partid "
           . "\n left join locn on locn.locid=stock.locid "
           . $this->WhereClause($conds)
           . "\n order by locn.locref asc, parts.partnumber asc "
           . "\n limit ".$limit." offset ".$offset;
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $rows = array();
        $totalqty = 0;
        while ($r = $s->fetch_assoc())
        {
            $r["stockid"] = (int)$r["stockid"];
            $r["qty"]     = (int)$r["qty"];
            $r["partid"]  = (int)$r["partid"];
            $r["locid"]   = (int)$r["locid"];
            $totalqty += $r["qty"];
            $rows[] = $r;
        }
        $s->free();
        return $this->Ok(array(
            "entries"  => $rows,
            "count"    => count($rows),
            "totalqty" => $totalqty,
        ));
    }

    /**
    * Update a stock entry's quantity and/or note.
    * Required: stockid. Modes:
    *   mode:"set"   — qty is the new absolute quantity.
    *   mode:"delta" — qty is added to the current quantity (may be negative).
    * The resulting quantity is clamped to >= 0 and may not exceed the
    * supported magnitude. Optional: note (replaces when non-empty).
    */
    public function
    UpdateStock($stockid, $mode, $qty, $note = null)
    {
        if (!$this->HasPrivilege(UPRIV_STOCK))
            return $this->Fail("Insufficient privileges.");
        if (!is_numeric($stockid))
            return $this->Fail("stockid must be numeric.");
        if ($mode !== "set" && $mode !== "delta")
            return $this->Fail("mode must be 'set' or 'delta'.");

        $sid = (int)$stockid;

        $row = $this->StockRow($sid);
        if ($row === false)
            return $this->Fail("Stock entry not found.");

        if (!is_numeric($qty))
            return $this->Fail("qty must be numeric.");
        $qtyval = (int)$qty;
        if ($mode === "delta" && abs($qtyval) > $this->MaxStockDelta())
            return $this->Fail("qty delta magnitude exceeds the supported maximum (".$this->MaxStockDelta().").");
        if ($mode === "set" && ($qtyval < 0 || $qtyval > $this->MaxStockDelta()))
            return $this->Fail("qty out of supported range (0..".$this->MaxStockDelta().").");

        $oldqty = $row["qty"];
        if ($mode === "set")
            $newqty = $qtyval;
        else
            $newqty = $oldqty + $qtyval;
        if ($newqty < 0)
            return $this->Fail("Resulting qty would be negative (".$newqty."); stock qty cannot go below 0.");

        $q = "update stock "
           . "\n set qty='".$this->dbh->real_escape_string($newqty)."' ";
        if (is_string($note) && trim($note) !== "")
            $q .= ", note='".$this->dbh->real_escape_string(trim($note))."' ";
        $q .= "\n where stockid='".$this->dbh->real_escape_string($sid)."' ";
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $this->myparts->LogSave($this->dbh, LOGTYPE_PARTLOCNCHANGE, $this->uid,
            "API: Stock updated: stockid ".$sid.": qty ".$oldqty." -> ".$newqty);
        return $this->Ok(array(
            "stockid" => $sid,
            "oldqty"  => $oldqty,
            "newqty"  => $newqty,
            "updated" => true,
        ));
    }

    /**
    * Delete a stock entry. Requires confirm:true. Returns the deleted
    * row so the client can recreate/undo if needed.
    */
    public function
    DeleteStock($stockid, $confirm = false)
    {
        if (!$this->HasPrivilege(UPRIV_STOCK))
            return $this->Fail("Insufficient privileges.");
        if (!is_numeric($stockid))
            return $this->Fail("stockid must be numeric.");

        $chk = $this->ConfirmRequired($confirm, "delete a stock entry");
        if ($chk !== true)
            return $chk;

        $sid = (int)$stockid;

        $row = $this->StockRow($sid);
        if ($row === false)
            return $this->Fail("Stock entry not found.");

        $q = "delete from stock "
           . "\n where stockid='".$this->dbh->real_escape_string($sid)."' ";
        $s = $this->dbh->query($q);
        if (!$s)
            return $this->Fail("Database error: ".$this->dbh->error);

        $this->myparts->LogSave($this->dbh, LOGTYPE_PARTLOCNDELETE, $this->uid,
            "API: Stock deleted: stockid ".$sid." (".$row["partnumber"]." @ ".$row["locref"].", qty ".$row["qty"].")");
        return $this->Ok(array(
            "deleted" => true,
            "row"     => $row,
        ));
    }

    /**
    * Move quantity of a part from one stock entry to another location.
    * Required: stockid (source entry), to_locid (destination location),
    * qty (how many to move; 1..source qty). Optional: note for the
    * destination entry. The destination merges into an existing
    * part+location entry when one exists. Returns both post-move rows.
    */
    public function
    TransferStock($stockid, $to_locid, $qty, $note = "")
    {
        if (!$this->HasPrivilege(UPRIV_STOCK))
            return $this->Fail("Insufficient privileges.");
        if (!is_numeric($stockid))
            return $this->Fail("stockid must be numeric.");
        if (!is_numeric($to_locid))
            return $this->Fail("to_locid must be numeric.");
        if (!is_numeric($qty) || (int)$qty < 1)
            return $this->Fail("qty must be a positive integer.");

        $sid     = (int)$stockid;
        $toloc   = (int)$to_locid;
        $moveqty = (int)$qty;
        $note    = is_string($note) ? trim($note) : "";

        $row = $this->StockRow($sid);
        if ($row === false)
            return $this->Fail("Stock entry not found.");
        if ($moveqty > $row["qty"])
            return $this->Fail("qty to move (".$moveqty.") exceeds the entry qty (".$row["qty"].").");
        if ($toloc === $row["locid"])
            return $this->Fail("to_locid is the same as the source location.");

        $nl = $this->myparts->ReturnCountOf($this->dbh, "locn", "locid", "locid", $toloc);
        if ($nl == 0)
            return $this->Fail("Destination location does not exist.");

        $srcqty = $row["qty"] - $moveqty;

        // Shrink or remove the source entry.
        if ($srcqty === 0)
        {
            $q_src = "delete from stock "
                   . "\n where stockid='".$this->dbh->real_escape_string($sid)."' ";
        }
        else
        {
            $q_src = "update stock "
                   . "\n set qty='".$this->dbh->real_escape_string($srcqty)."' "
                   . "\n where stockid='".$this->dbh->real_escape_string($sid)."' ";
        }
        $s_src = $this->dbh->query($q_src);
        if (!$s_src)
            return $this->Fail("Database error: ".$this->dbh->error);

        // Merge into an existing part+location entry, or create one.
        $q_find = "select stockid, qty from stock "
                . "\n where partid='".$row["partid"]."' "
                . "\n and locid='".$this->dbh->real_escape_string($toloc)."' "
                . "\n limit 1 ";
        $s_find = $this->dbh->query($q_find);
        if (!$s_find)
            return $this->Fail("Database error: ".$this->dbh->error);
        if ($s_find->num_rows > 0)
        {
            $r_find = $s_find->fetch_assoc();
            $dststockid = (int)$r_find["stockid"];
            $dstnewqty = (int)$r_find["qty"] + $moveqty;
            $s_find->free();

            $q_dst = "update stock "
                   . "\n set qty='".$this->dbh->real_escape_string($dstnewqty)."' ";
            if ($note !== "")
                $q_dst .= ", note='".$this->dbh->real_escape_string($note)."' ";
            $q_dst .= "\n where stockid='".$this->dbh->real_escape_string($dststockid)."' ";
        }
        else
        {
            $s_find->free();
            $q_dst = "insert into stock "
                   . "\n set "
                   . "\n qty='".$this->dbh->real_escape_string($moveqty)."', "
                   . "\n note='".$this->dbh->real_escape_string($note)."', "
                   . "\n locid='".$this->dbh->real_escape_string($toloc)."', "
                   . "\n partid='".$this->dbh->real_escape_string($row["partid"])."' ";
        }
        $s_dst = $this->dbh->query($q_dst);
        if (!$s_dst)
            return $this->Fail("Database error: ".$this->dbh->error);
        $dststockid = isset($dststockid) ? $dststockid : (int)$this->dbh->insert_id;

        $this->myparts->LogSave($this->dbh, LOGTYPE_PARTLOCNUNASSIGN, $this->uid,
            "API: Stock moved: -".$moveqty." from stockid ".$sid." (loc ".$row["locid"].") to loc ".$toloc);
        $this->myparts->LogSave($this->dbh, LOGTYPE_PARTLOCNASSIGN, $this->uid,
            "API: Stock moved: +".$moveqty." to loc ".$toloc." for part ".$row["partid"]);

        // Read back both rows for the response.
        $srcrow = $srcqty === 0 ? false : $this->StockRow($sid);
        $dstrow = $this->StockRow($dststockid);
        return $this->Ok(array(
            "moved"   => $moveqty,
            "source"  => ($srcrow === false
                            ? array("stockid" => $sid, "qty" => 0, "removed" => true)
                            : $srcrow),
            "dest"    => $dstrow,
        ));
    }

    // ---------------------------------------------------------------
    // Internal helpers
    // ---------------------------------------------------------------

    /**
    * Normalise pagination filters shared by all list endpoints.
    * Returns array(limit, offset).
    */
    private function
    PageParams($filters)
    {
        $limit  = isset($filters["limit"])  ? max(1, min(10000, (int)$filters["limit"]))  : 1000;
        $offset = isset($filters["offset"]) ? max(0, (int)$filters["offset"]) : 0;
        return array($limit, $offset);
    }

    /**
    * Build a SQL where clause fragment (without keyword) from an array
    * of escaped conditions.
    */
    private function
    WhereClause($conds)
    {
        if (count($conds) === 0)
            return "";
        return "\n where ".implode(" and ", $conds)." ";
    }

    /**
    * Fetch a single stock row (with part/location names) by stockid.
    * Returns the row array or false.
    */
    private function
    StockRow($stockid)
    {
        $q = "select stock.stockid, stock.qty, stock.note, "
           . "\n stock.partid, parts.partnumber, parts.partdescr, "
           . "\n stock.locid, locn.locref, locn.locdescr "
           . "\n from stock "
           . "\n left join parts on parts.partid=stock.partid "
           . "\n left join locn on locn.locid=stock.locid "
           . "\n where stock.stockid='".$this->dbh->real_escape_string((int)$stockid)."' ";
        $s = $this->dbh->query($q);
        if (!$s)
            return false;
        $r = $s->fetch_assoc();
        $s->free();
        if (!$r)
            return false;
        $r["stockid"] = (int)$r["stockid"];
        $r["qty"]     = (int)$r["qty"];
        $r["partid"]  = (int)$r["partid"];
        $r["locid"]   = (int)$r["locid"];
        return $r;
    }

    /**
    * Clamp an integer to [0, MAX_STOCK_DELTA] magnitude rules:
    * values outside the supported range are rejected by callers.
    */
    private function
    MaxStockDelta()
    {
        return 1000000;
    }

    /**
    * Validate the confirm flag required for destructive operations.
    * Returns true when $confirm === true (strict boolean).
    */
    private function
    ConfirmRequired($confirm, $what)
    {
        if ($confirm !== true)
            return $this->Fail("Passing confirm:true is required to ".$what.".");
        return true;
    }

    private function
    DescribePrivileges()
    {
        $bits = array(
            "UPRIV_PARTS"        => UPRIV_PARTS,
            "UPRIV_PARTCATS"     => UPRIV_PARTCATS,
            "UPRIV_STOCKLOCN"    => UPRIV_STOCKLOCN,
            "UPRIV_STOCK"        => UPRIV_STOCK,
            "UPRIV_VIEWPARTS"    => UPRIV_VIEWPARTS,
            "UPRIV_USERADMIN"    => UPRIV_USERADMIN,
            "UPRIV_USERLOGIN"    => UPRIV_USERLOGIN,
        );
        $out = array();
        foreach ($bits as $name => $mask)
            $out[$name] = ($this->privilege & $mask) ? true : false;
        return $out;
    }
}