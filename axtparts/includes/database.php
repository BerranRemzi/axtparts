<?php

require_once(__DIR__ . "/../config/config-axtparts.php");

function axtparts_connect_database()
{
	return new mysqli(PARTSHOST, PARTSUSER, PARTSPASSWD, PARTSDBASE);
}
