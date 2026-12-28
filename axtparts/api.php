<?php
// ********************************************
// Copyright 2003-2023 AXT Systems Pty Limited.
// All rights reserved.
// Author: Geoff Swan
// ********************************************
// Stateless JSON API endpoint for axtparts.
//
// Authentication is per-user: each client sends their login ID and
// their password hash (the SSHA1 base-64 string from user.passwd)
// via the headers X-API-User and X-API-Token respectively.
//
// Usage:
//   GET  api.php?action=ping
//   GET  api.php?action=list_parts&search=STLink
//   GET  api.php?action=get_part&partid=123
//   POST api.php?action=create_part   (JSON body)
//   POST api.php?action=add_stock     (JSON body)
//
// All responses are JSON:
//   { "status": true|false, "data": ..., "error": "..." }

include("config/config-axtparts.php");
require_once("classes/cl-axtparts.php");
require_once(__DIR__ . "/includes/database.php");
require_once("classes/cl-api.php");

// Always respond as JSON.
header("Content-Type: application/json; charset=UTF-8");
header("Cache-Control: no-store, no-cache, must-revalidate");

// --- Collect the request parameters --------------------------------

$action = false;
if (isset($_GET["action"]))
    $action = trim($_GET["action"]);

// Authentication credentials come from headers (preferred) or query
// parameters as a fallback.
$api_user  = false;
$api_token = false;

if (isset($_SERVER["HTTP_X_API_USER"]))
    $api_user = trim($_SERVER["HTTP_X_API_USER"]);
elseif (isset($_GET["user"]))
    $api_user = trim($_GET["user"]);

if (isset($_SERVER["HTTP_X_API_TOKEN"]))
    $api_token = trim($_SERVER["HTTP_X_API_TOKEN"]);
elseif (isset($_GET["token"]))
    $api_token = trim($_GET["token"]);

// --- Connect to the database ---------------------------------------

$dbh = axtparts_connect_database();
if ($dbh->connect_error)
{
    echo json_encode(array("status" => false, "data" => null, "error" => "Database connection failed."));
    die();
}

$api = new axtparts_api($dbh);

// --- Authenticate ---------------------------------------------------

if ($api_user === false || $api_token === false)
{
    echo json_encode(array("status" => false, "data" => null, "error" => "Authentication required: provide X-API-User and X-API-Token headers."));
    $dbh->close();
    die();
}

if ($api->Authenticate($api_user, $api_token) === false)
{
    echo json_encode(array("status" => false, "data" => null, "error" => "Authentication failed."));
    $dbh->close();
    die();
}

// --- Read JSON body for POST actions --------------------------------

$body = null;
if ($_SERVER["REQUEST_METHOD"] === "POST")
{
    $raw = file_get_contents("php://input");
    if ($raw !== false && $raw !== "")
    {
        $body = json_decode($raw, true);
        if (!is_array($body))
            $body = array();
    }
    else
    {
        $body = array();
    }
}

// --- Dispatch -------------------------------------------------------

$rv = null;

switch ($action)
{
    case "ping":
        $rv = $api->Ping();
        break;

    case "list_parts":
        $filters = array();
        if (isset($_GET["partcatid"])) $filters["partcatid"] = $_GET["partcatid"];
        if (isset($_GET["search"]))    $filters["search"]    = $_GET["search"];
        if (isset($_GET["limit"]))     $filters["limit"]     = $_GET["limit"];
        if (isset($_GET["offset"]))    $filters["offset"]    = $_GET["offset"];
        $rv = $api->ListParts($filters);
        break;

    case "get_part":
        $partid = isset($_GET["partid"]) ? $_GET["partid"] : (isset($body["partid"]) ? $body["partid"] : false);
        $rv = $api->GetPart($partid);
        break;

    case "create_part":
        if ($body === null)
        {
            $rv = $api->Fail("POST body (JSON) is required for this action.");
            break;
        }
        $partdescr = isset($body["partdescr"]) ? $body["partdescr"] : "";
        $partcatid = isset($body["partcatid"]) ? $body["partcatid"] : 0;
        $footprint = isset($body["footprint"]) ? $body["footprint"] : 0;
        $rv = $api->CreatePart($partdescr, $partcatid, $footprint);
        break;

    case "add_stock":
        if ($body === null)
        {
            $rv = $api->Fail("POST body (JSON) is required for this action.");
            break;
        }
        $partid = isset($body["partid"]) ? $body["partid"] : false;
        $locid  = isset($body["locid"])  ? $body["locid"]  : false;
        $qty    = isset($body["qty"])    ? $body["qty"]    : 1;
        $note   = isset($body["note"])   ? $body["note"]   : "";
        $rv = $api->AddStock($partid, $locid, $qty, $note);
        break;

    case "update_part":
        if ($body === null)
        {
            $rv = $api->Fail("POST body (JSON) is required for this action.");
            break;
        }
        $partid = isset($body["partid"]) ? $body["partid"] : false;
        $fields = array();
        if (array_key_exists("partdescr", $body)) $fields["partdescr"] = $body["partdescr"];
        if (array_key_exists("partcatid", $body)) $fields["partcatid"] = $body["partcatid"];
        if (array_key_exists("footprint", $body)) $fields["footprint"] = $body["footprint"];
        $rv = $api->UpdatePart($partid, $fields);
        break;

    case "list_stock":
        $filters = array();
        if (isset($_GET["partid"]))  $filters["partid"]  = $_GET["partid"];
        if (isset($_GET["locid"]))   $filters["locid"]   = $_GET["locid"];
        if (isset($_GET["search"]))  $filters["search"]  = $_GET["search"];
        if (isset($_GET["qty_min"])) $filters["qty_min"] = $_GET["qty_min"];
        if (isset($_GET["qty_max"])) $filters["qty_max"] = $_GET["qty_max"];
        if (isset($_GET["limit"]))   $filters["limit"]   = $_GET["limit"];
        if (isset($_GET["offset"]))  $filters["offset"]  = $_GET["offset"];
        $rv = $api->ListStock($filters);
        break;

    case "update_stock":
        if ($body === null)
        {
            $rv = $api->Fail("POST body (JSON) is required for this action.");
            break;
        }
        $stockid = isset($body["stockid"]) ? $body["stockid"] : false;
        $mode    = isset($body["mode"])    ? $body["mode"]    : "set";
        $qty     = isset($body["qty"])     ? $body["qty"]     : false;
        $note    = isset($body["note"])    ? $body["note"]    : null;
        $rv = $api->UpdateStock($stockid, $mode, $qty, $note);
        break;

    case "delete_stock":
        if ($body === null)
        {
            $rv = $api->Fail("POST body (JSON) is required for this action.");
            break;
        }
        $stockid = isset($body["stockid"]) ? $body["stockid"] : false;
        $confirm = isset($body["confirm"]) ? $body["confirm"] : false;
        $rv = $api->DeleteStock($stockid, $confirm);
        break;

    case "transfer_stock":
        if ($body === null)
        {
            $rv = $api->Fail("POST body (JSON) is required for this action.");
            break;
        }
        $stockid = isset($body["stockid"])  ? $body["stockid"]  : false;
        $to_locid = isset($body["to_locid"]) ? $body["to_locid"] : false;
        $qty     = isset($body["qty"])      ? $body["qty"]      : false;
        $note    = isset($body["note"])     ? $body["note"]     : "";
        $rv = $api->TransferStock($stockid, $to_locid, $qty, $note);
        break;

    case "list_locations":
        $filters = array();
        if (isset($_GET["search"])) $filters["search"] = $_GET["search"];
        if (isset($_GET["limit"]))  $filters["limit"]  = $_GET["limit"];
        if (isset($_GET["offset"])) $filters["offset"] = $_GET["offset"];
        $rv = $api->ListLocations($filters);
        break;

    case "create_location":
        if ($body === null)
        {
            $rv = $api->Fail("POST body (JSON) is required for this action.");
            break;
        }
        $locref   = isset($body["locref"])   ? $body["locref"]   : "";
        $locdescr = isset($body["locdescr"]) ? $body["locdescr"] : "";
        $rv = $api->CreateLocation($locref, $locdescr);
        break;

    case "update_location":
        if ($body === null)
        {
            $rv = $api->Fail("POST body (JSON) is required for this action.");
            break;
        }
        $locid  = isset($body["locid"]) ? $body["locid"] : false;
        $fields = array();
        if (array_key_exists("locref", $body))   $fields["locref"]   = $body["locref"];
        if (array_key_exists("locdescr", $body)) $fields["locdescr"] = $body["locdescr"];
        $rv = $api->UpdateLocation($locid, $fields);
        break;

    case "delete_location":
        if ($body === null)
        {
            $rv = $api->Fail("POST body (JSON) is required for this action.");
            break;
        }
        $locid  = isset($body["locid"])   ? $body["locid"]   : false;
        $confirm = isset($body["confirm"]) ? $body["confirm"] : false;
        $rv = $api->DeleteLocation($locid, $confirm);
        break;

    case "list_categories":
        $filters = array();
        if (isset($_GET["search"])) $filters["search"] = $_GET["search"];
        if (isset($_GET["limit"]))  $filters["limit"]  = $_GET["limit"];
        if (isset($_GET["offset"])) $filters["offset"] = $_GET["offset"];
        $rv = $api->ListCategories($filters);
        break;

    case "list_footprints":
        $filters = array();
        if (isset($_GET["search"])) $filters["search"] = $_GET["search"];
        if (isset($_GET["limit"]))  $filters["limit"]  = $_GET["limit"];
        if (isset($_GET["offset"])) $filters["offset"] = $_GET["offset"];
        $rv = $api->ListFootprints($filters);
        break;

    case "list_log":
        $filters = array();
        if (isset($_GET["logtype"])) $filters["logtype"] = $_GET["logtype"];
        if (isset($_GET["uid"]))     $filters["uid"]     = $_GET["uid"];
        if (isset($_GET["since"]))   $filters["since"]   = $_GET["since"];
        if (isset($_GET["limit"]))   $filters["limit"]   = $_GET["limit"];
        if (isset($_GET["offset"]))  $filters["offset"]  = $_GET["offset"];
        $rv = $api->ListLog($filters);
        break;

    default:
        $rv = $api->Fail("Unknown or missing action.");
        break;
}

$dbh->close();

$api->SendJSON($rv);