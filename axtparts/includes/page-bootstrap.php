<?php

if (session_status() !== PHP_SESSION_ACTIVE)
	session_start();

header("Cache-control: private");
header("Content-Type: text/html; charset=UTF-8");

require_once(__DIR__ . "/database.php");
require_once(__DIR__ . "/popup-form-actions.php");
require_once(__DIR__ . "/../classes/cl-axtparts.php");

$myparts = new axtparts();
