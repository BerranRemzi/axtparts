<?php
// ********************************************
// Copyright 2003-2023 AXT Systems Pty Limited.
// All rights reserved.
// Author: Geoff Swan
// ********************************************
// $Id: frm-datasheets.php 202 2016-07-17 06:08:05Z gswan $

// Parameters passed: 
// $pg: page number (0-n-1)
// $sc: sort category
//      0=description
//		1=datasheetpath
//		2=category

session_start();
header("Cache-control: private");
header('Content-Type: text/html; charset=UTF-8');

include("config/config-axtparts.php");
require_once("classes/cl-axtparts.php");
$formfile = "frm-datasheets.php";
$formname = "datasheets";
$formtitle= "Component Datasheets";
$rpp = 30;
$var_fc = "filter_fc";

$myparts = new axtparts();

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

$dbh = new mysqli(PARTSHOST, PARTSUSER, PARTSPASSWD, PARTSDBASE);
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
	
$fc = false;
if (isset($_GET['fc']))
	$fc = trim($_GET["fc"]);

// Per-column filters (ft_* GET parameters)
$ftnames = array("descr", "file", "cat", "using");
$ft = $myparts->ColumnFiltersRead($ftnames);
$ftq = $myparts->ColumnFiltersQuery($ft);

if (isset($_POST["btn_filter"]))
{
	if (isset($_POST["sel-partcat"]))
	{
		$fc = trim($_POST["sel-partcat"]);
		$myparts->SessionVarSave($var_fc, $fc);
	}
	$urlq = "?sc=".$sc."&sd=".$sd."&fc=".urlencode($fc)."&pg=".$pg.$ftq;
	print "<script type=\"text/javascript\">top.location.href='".$formfile.$urlq."'</script>\n";
}

// If false, then read out the last value saved.
// Otherwise save the selected value
if ($fc === false)
{
	$f = $myparts->SessionVarRead($var_fc);
	if ($f === false)
	{
		$fc = "";
		$myparts->SessionVarSave($var_fc, $fc);
	}
	else 
		$fc = $f;
}
else 
	$myparts->SessionVarSave($var_fc, $fc);

// Retrieve the states for display
$dset = array();
$q_p = "select datasheets.*, pgroups.*, "
	." \n (select count(*) from components where components.datasheet=datasheets.dataid) as numusing "
	." \n from datasheets "
	."\n left join pgroups on pgroups.partcatid=datasheets.partcatid "
	;

// filter by category and column filters if selected
// numusing is a subquery alias; MySQL cannot reference it in
// WHERE, so the filter uses the subquery expression directly
$usgexpr = "(select count(*) from components where components.datasheet=datasheets.dataid)";
$ftwhere = array();
if (($fc !== false) && ($fc != ""))
	$ftwhere[] = "datasheets.partcatid='".$dbh->real_escape_string($fc)."' ";
$ftwhere = array_merge($ftwhere, $myparts->ColumnFiltersWhere($dbh, $ft,
	array(
		"descr" => "datadescr",
		"file" => "datasheetpath",
		"cat" => "catdescr",
	),
	array(
		"using" => $usgexpr,
	)));
if (count($ftwhere) > 0)
	$q_p .= "\n where ".implode(" and ", $ftwhere);
	
// Sort direction keyword and order-by clause from the shared helper
$sortcols = array(
	"0" => "datadescr",
	"1" => "datasheetpath",
	"2" => "catdescr",
	"3" => "numusing"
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
		$dset[$i]["dataid"] = $r_p["dataid"];
		$dset[$i]["datadescr"] = $r_p["datadescr"];
		$dset[$i]["datasheetpath"] = $r_p["datasheetpath"];
		$dset[$i]["datadir"] = $r_p["datadir"];
		$dset[$i]["catid"] = $r_p["partcatid"];
		$dset[$i]["category"] = $r_p["catdescr"];
		$dset[$i]["numusing"] = 0;
		if ($r_p["numusing"] !== null)
			$dset[$i]["numusing"] = $r_p["numusing"];
		$i++;
	}
	$s_p->free();
}

// Get total number of datasheets for page calculations
$q = "select count(*) as nc from datasheets"
	. "\n left join pgroups on pgroups.partcatid=datasheets.partcatid "
	;
	
if (count($ftwhere) > 0)
	$q .= "\n where ".implode(" and ", $ftwhere);

$s = $dbh->query($q);
if ($s)
{
	$r = $s->fetch_assoc();
	$nc = $r["nc"];
	$s->free();
}
else
	$nc = $i;
$np = intval($nc/$rpp);
if (($nc % $rpp) > 0)
	$np++;

// Get a list of categories for the filter
$q_partcat = "select * from pgroups "
		. "\n order by catdescr "
		;
		
$s_partcat = $dbh->query($q_partcat);
$list_partcat = array();
$list_partcat[0][0] = "";
$list_partcat[0][1] = "All";
$i = 1;
if ($s_partcat)
{
	while ($r_partcat = $s_partcat->fetch_assoc())
	{
		$list_partcat[$i][0] = $r_partcat["partcatid"];
		$list_partcat[$i][1] = $r_partcat["catdescr"];
		$i++;
	}
	$s_partcat->free();
}

$dbh->close();

$tabparams = array();
$tabparams["tabon"] = "Parts";
$tabparams["tabs"] = $_cfg_tabs;

$url = $formfile."?sc=".$sc."&sd=".$sd."&pg=".$pg;
if (($fc !== false) && ($fc != ""))
	$url .= "&fc=".urlencode($fc);
$url .= $ftq;

?>
<!DOCTYPE html>
<html lang="en-AU">

<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <meta name="generator" content="RSD 5.0.3519">
  <title>AXTParts</title>
  <link rel="stylesheet" href="css/vanillacss.min.css">
  <link rel="stylesheet" href="css/wireframe-theme.min.css">
  <link rel="icon" href="./images/icon-axtparts.png" type="image/png">
  <script>document.createElement( "picture" );</script>
  <script class="picturefill" async="async" src="js/picturefill.min.js"></script>
  <link rel="stylesheet" href="css/main.css">
  <link rel="stylesheet" href="css/theme-modern.css">
  <link rel="stylesheet" href="css/responsive.css">
</head>

<body>
  <div class="container container-body">
    <div class="container container-header">
      <div class="container container-head-left">
        <span class="text-element text-head-siteheading"><?php print SYSTEMHEADING ?></span>
        <span class="text-element text-head-pagetitle">Data Sheets</span>
      </div>
      <div class="container container-head-right">
	    <button type="button" class="btn-logout" onclick="javascript:top.location.href='logout.php'">Logout</button>
        <span class="text-element text-head-user"><?php print $myparts->SessionMeName() ?></span>
      </div>
    </div>
    <?php $myparts->FormRender_Tabs($tabparams); ?>
    <div class="rule rule-formsection">
      <hr>
    </div>
    <div class="container container-contextbuttons-parts">
	  <a class="link-button btn-context" role="button" href="frm-parts.php" title="Parts">Parts</a>
	  <a class="link-button btn-context" role="button" href="frm-components.php" title="Components">Components</a>
	  <a class="link-button btn-context" role="button" href="frm-compstates.php" title="Component states">States</a>
	  <a class="link-button btn-context" role="button" href="frm-categories.php" title="Part categories">Categories</a>
	  <a class="link-button btn-context-active" role="button" href="frm-datasheets.php" title="Data sheets">Data Sheets</a>
	  <a class="link-button btn-context" role="button" href="frm-footprints.php" title="Part footprints">Footprints</a>
	  <a class="link-button btn-context" role="button" href="frm-stock.php" title="Part stock">Stock</a>
	</div>
    <div class="rule rule-formsection">
      <hr>
    </div>
    <div class="container container-pagination"><span class="text-element text-pagination-label">Page:</span>
<?php
$urlq = $formfile."?sc=".$sc."&sd=".$sd;
if (($fc !== false) && ($fc != ""))
	$urlq .= "&fc=".urlencode($fc);
$urlq .= $ftq;
	
$myparts->PaginationLinks($urlq, $pg, $np);
?>
    </div>
    <div class="rule rule-formsection">
      <hr>
    </div>
    <form class="form-container form-filterline-datasheets" name="form-filter" id="form-filter" action="<?php print $url ?>" method="post">
      <div class="container container-filtercell">
	    <button type="submit" class="btn-filterline" form="form-filter" name="btn_filter" id="btn_filter" value="Filter" formaction="<?php print $url ?>">Apply Filter</button>
	  </div>
      <div class="container container-filtercell">
	    <select name="sel-partcat" class="select sel-filterline" form="form-filter">
          <?php $myparts->RenderOptionList($list_partcat, $fc, false); ?>
        </select>
	  </div>
    </form>
    <div class="container container-gridhead-datasheets">
      <div class="container container-gridhead-el-B0">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=0&sd=".($sc=="0"?($sd==0?1:0):0)."&pg=".$pg."&fc=".urlencode($fc).$ftq ?>" title="Sort by datasheet description">Datasheet Description<?php if($sc=="0") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B0">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=1&sd=".($sc=="1"?($sd==0?1:0):0)."&pg=".$pg."&fc=".urlencode($fc).$ftq ?>" title="Sort by datasheet location">Datasheet File<?php if($sc=="1") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B1">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=2&sd=".($sc=="2"?($sd==0?1:0):0)."&pg=".$pg."&fc=".urlencode($fc).$ftq ?>" title="Sort by category">Category<?php if($sc=="2") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B2">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=3&sd=".($sc=="3"?($sd==0?1:0):0)."&pg=".$pg."&fc=".urlencode($fc).$ftq ?>">Using<?php if($sc=="3") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
<?php
$myparts->ColumnFilterCell("descr", $ft["descr"], "B0");
$myparts->ColumnFilterCell("file", $ft["file"], "B0");
$myparts->ColumnFilterCell("cat", $ft["cat"], "B1");
$myparts->ColumnFilterCell("using", $ft["using"], "B2", true);
?>
    </div>
<?php
if (($myparts->SessionMePrivilegeBit(UPRIV_DATASHEEETS)) || ($myparts->SessionMePrivilegeBit(UPRIV_PARTCATS)))
{
?>
    <div class="container container-grid-addline-dshts">
      <div class="container container-grid-addline-el-B0">
<?php
	if ($myparts->SessionMePrivilegeBit(UPRIV_DATASHEEETS))
	{
?>
        <a class="link-text link-grid-addline" href="javascript:popupOpener('pop-datasheet.php','pop_datasheet',600,600)">Add Data Sheet...</a>
<?php
	}
	else
	{
?>
		<span class="text-element text-grid-dataitem"></span>
<?php
	}
?>
      </div>
      <div class="container container-grid-addline-el-B0"></div>
      <div class="container container-grid-addline-el-B1">
<?php 
	if ($myparts->SessionMePrivilegeBit(UPRIV_PARTCATS))
	{
?>
        <a class="link-text link-grid-addline" href="javascript:popupOpener('pop-category.php','pop_cat',600,600)">Add Category...</a>
<?php
	}
	else
	{
?>
		<span class="text-element text-grid-dataitem"></span>
<?php
	}
?>
      </div>
      <div class="container container-grid-addline-el-B2"></div>
    </div>
<?php
}

$nd = count($dset);
for ($i = 0; $i < $nd; $i++)
{
	if ($dset[$i]["datasheetpath"] != NULL)
	{
		$dsheetpath = DATASHEETS_DIR.$dset[$i]["datadir"];
		if (substr($dsheetpath, -1) != "/")
			$dsheetpath .= "/";
		$dsheetpath .= $dset[$i]["datasheetpath"];
	}
	else 
		$dsheetpath = false;
		
	if ($i%2 == 0)
		$stline = "evn";
	else
		$stline = "odd";
?>

    <div class="container container-grid-data-dshts">
      <div class="container container-grid-dataitem-B0-<?php print $stline ?>">
        <a class="link-text link-grid-dataitem" href="javascript:popupOpener('pop-datasheet.php?dataid=<?php print $dset[$i]["dataid"] ?>','pop_datasheet',600,600)"><?php print htmlentities($dset[$i]["datadescr"]) ?></a>
      </div>
      <div class="container container-grid-dataitem-B0-<?php print $stline ?>">
<?php
	if ($dsheetpath !== false)
	{
?>
        <a class="link-text link-grid-dataitem" href="javascript:popupOpener('<?php print $dsheetpath ?>','pop_showdatasheet',800,900)"><?php print htmlentities($dset[$i]["datasheetpath"]) ?></a>
<?php
	}
	else
	{
?>
        <span class="text-element text-grid-dataitem">&nbsp;</span>
<?php
	}
?>
      </div>
      <div class="container container-grid-dataitem-B1-<?php print $stline ?>">
        <span class="text-element text-grid-dataitem"><?php print htmlentities($dset[$i]["category"]) ?></span>
      </div>
      <div class="container container-grid-dataitem-B2-<?php print $stline ?>">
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