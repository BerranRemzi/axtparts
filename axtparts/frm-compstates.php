<?php
// ********************************************
// Copyright 2003-2023 AXT Systems Pty Limited.
// All rights reserved.
// Author: Geoff Swan
// ********************************************
// $Id: frm-compstates.php 202 2016-07-17 06:08:05Z gswan $

// Parameters passed: 
// $pg: page number (0-n-1)
// $sc: sort category
//      0=description

require_once(__DIR__ . "/includes/page-bootstrap.php");

$formfile = "frm-compstates.php";
$formname = "compstates";
$formtitle= "Component States";
$rpp = 30;


if ($myparts->SessionCheck() === false)
{
	$myparts->AlertMeTo("Session Expired.");
	$myparts->VectorMeTo(PAGE_LOGOUT);
	die();
}

$username = $myparts->SessionMeName();

if ($myparts->SessionMePrivilegeBit(TABPRIV_PARTS) !== true)
{
	$myparts->AlertMeTo("Insufficient tab privileges.");
	die();
}

$dbh = axtparts_connect_database();
if ($dbh->connect_error)
{
	$myparts->AlertMeTo("Could not connect to database");
	$myparts->VectorMeTo($returnformfile);
	die();
}

$pg = 0;
if (isset($_GET['pg']))
	$pg = trim($_GET["pg"]);
if (!is_numeric($pg))
	$pg = 0;
	
$sc = 0;
if (isset($_GET['sc']))
	$sc = trim($_GET["sc"]);
if (!is_numeric($sc))
	$sc = 0;
	
// Sort direction: 0=ascending, 1=descending
$sd = 0;
if (isset($_GET['sd']))
	$sd = intval(trim($_GET["sd"]));
if ($sd !== 0 && $sd !== 1)
	$sd = 0;
	
// Retrieve the states for display
$dset = array();
$q_p = "select compstates.*, "
	. "\n (select count(*) from components where components.compstateid=compstates.compstateid) as numusing "
	. "\n from compstates "
	;

// Sort direction keyword and order-by clause from the shared helper
$sortcols = array(
	"0" => "statedescr",
	"1" => "numusing"
);
$q_p .= $myparts->SortClause($sc, $sd, $sortcols);

// Add pagination
$q_p .= "\n limit ".$rpp." offset ".($rpp * $pg);

$s_p = $dbh->query($q_p);
$i = 0;
if ($s_p)
{
	while ($r_p = $s_p->fetch_assoc())
	{
		$dset[$i]["compstateid"] = $r_p["compstateid"];
		$dset[$i]["statedescr"] = $r_p["statedescr"];
		$dset[$i]["numusing"] = 0;
		if ($r_p["numusing"] !== null)
			$dset[$i]["numusing"] = $r_p["numusing"];
		$i++;
	}
	$s_p->free();
}

// Get total number of comp states for page calcualtions
$q = "select count(*) as ns from compstates";
$s = $dbh->query($q);
if ($s)
{
	$r = $s->fetch_assoc();
	$ns = $r["ns"];
	$s->free();
}
else
	$ns = $i;

$np = intval($ns/$rpp);
if (($ns % $rpp) > 0)
	$np++;

$dbh->close();

$tabparams = array();
$tabparams["tabon"] = "Parts";
$tabparams["tabs"] = $_cfg_tabs;

$url = $formfile."?sc=".$sc."&sd=".$sd."&pg=".$pg;

?>
<!DOCTYPE html>
<html lang="en-AU">

<?php require_once(__DIR__ . "/includes/document-head.php"); ?>

<body>
  <div class="container container-body">
    <?php
    $page_title = "Component States";
    require_once(__DIR__ . "/includes/site-header.php");
    ?>
    <?php $myparts->FormRender_Tabs($tabparams); ?>
    <div class="rule rule-formsection">
      <hr>
    </div>
    <?php
    $parts_context_active = "states";
    require_once(__DIR__ . "/includes/parts-context-nav.php");
    ?>
    <div class="rule rule-formsection">
      <hr>
    </div>
    <div class="container container-pagination">
	<span class="text-element text-pagination-label">Page:</span>
<?php
$urlq = $formfile."?sc=".$sc."&sd=".$sd;
$myparts->PaginationLinks($urlq, $pg, $np);
?>
    </div>
    <div class="rule rule-formsection">
      <hr>
    </div>
    <div class="container container-gridhead-compstate">
      <div class="container container-gridhead-el-B0">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=0&sd=".($sc=="0"?($sd==0?1:0):0)."&pg=".$pg ?>">Component State<?php if($sc=="0") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B0">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=1&sd=".($sc=="1"?($sd==0?1:0):0)."&pg=".$pg ?>">Comps Using<?php if($sc=="1") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
    </div>
<?php
if ($myparts->SessionMePrivilegeBit(UPRIV_COMPSTATES))
{
?>
    <div class="container container-grid-addline-cstate">
      <div class="container container-grid-addline-el-B0">
        <a class="link-text link-grid-addline" href="javascript:popupOpener('pop-compstatus.php','pop_compstate',600,600)">Add State...</a>
      </div>
      <div class="container container-grid-addline-el-B0"></div>
    </div>
<?php
}

$nd = count($dset);
for ($i = 0; $i < $nd; $i++)
{
	if ($i%2 == 0)
		$stline = "evn";
	else
		$stline = "odd";
?>
    <div class="container container-grid-data-cstate">
      <div class="container container-grid-dataitem-B0-<?php print $stline ?>">
        <a class="link-text link-grid-dataitem" href="javascript:popupOpener('pop-compstatus.php?compstateid=<?php print $dset[$i]["compstateid"] ?>','pop_compstate',600,600)"><?php print htmlentities($dset[$i]["statedescr"]) ?></a>
      </div>
      <div class="container container-grid-dataitem-B0-<?php print $stline ?>">
        <span class="text-element text-grid-dataitem"><?php print htmlentities($dset[$i]["numusing"]) ?></span>
      </div>
    </div>
 <?php
 }
 ?>
    <div class="container container-footer">
      <span class="text-element text-footer-copyright"><?php print SYSTEMBRANDING.": ".ENGPARTSVERSION ?></span>
    </div>
  </div>
  <script src="js/jquery.min.js"></script>
  <script src="js/outofview.js"></script>
  <script src="js/js-forms.js"></script>
</body>

</html>