<?php
// ********************************************
// Copyright 2003-2023 AXT Systems Pty Limited.
// All rights reserved.
// Author: Geoff Swan
// ********************************************
// $Id: frm-components.php 201 2016-07-17 05:49:39Z gswan $

// Parameters passed: 
// $pg: page number (0-n-1)
// $sc: sort category
//      0=part number
//      1=category
//      2=description
//      3=manufacturer
//      4=mfg code
//		5=comp state

session_start();
header("Cache-control: private");
header('Content-Type: text/html; charset=UTF-8');

include("config/config-axtparts.php");
require_once("classes/cl-axtparts.php");
$formfile = "frm-components.php";
$formname = "components";
$formtitle= "Components";
$rpp = 30;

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
	
// Per-column filters (ft_* GET parameters)
$ftnames = array("pn", "descr", "cat", "mfg", "dsfile", "state");
$ft = $myparts->ColumnFiltersRead($ftnames);
$gsearch = isset($_GET["q"]) ? trim($_GET["q"]) : "";
$ftq = $myparts->ColumnFiltersQuery($ft).$myparts->GlobalSearchQuery($gsearch);

if (isset($_POST["btn_search"]))
{
	$gsearch = isset($_POST["q"]) ? trim($_POST["q"]) : $gsearch;
	$ftq = $myparts->ColumnFiltersQuery($ft).$myparts->GlobalSearchQuery($gsearch);
	$urlq = "?sc=".$sc."&sd=".$sd."&pg=0".$ftq;
	print "<script type=\"text/javascript\">top.location.href='".$formfile.$urlq."'</script>\n";
}

// Retrieve the components for display
$dset = array();
$q_p = "select * from components "
	. "\n left join parts on parts.partid=components.partid "
	. "\n left join datasheets on datasheets.dataid=components.datasheet "
	. "\n left join compstates on compstates.compstateid=components.compstateid "
	. "\n left join pgroups on pgroups.partcatid=parts.partcatid "
	. "\n left join footprint on footprint.fprintid=parts.footprint "
	;

// The Mfg Part column shows mfgname (mfgcode); the mfg filter
// matches either, the dsfile filter matches the datasheet file
$ftwhere = array();
$ftwhere = array_merge($ftwhere, $myparts->ColumnFiltersWhere($dbh, $ft,
	array(
		"pn" => "partnumber",
		"descr" => "partdescr",
		"cat" => "catdescr",
		"mfg" => "concat(mfgname,' ',mfgcode)",
		"dsfile" => "datasheetpath",
		"state" => "statedescr",
	)));
$ftwhere = array_merge($ftwhere, $myparts->GlobalSearchWhere($dbh, $gsearch, array(
	"partnumber",
	"partdescr",
	"catdescr",
	"mfgname",
	"mfgcode",
	"datasheetpath",
	"statedescr",
)));
if (count($ftwhere) > 0)
	$q_p .= "\n where ".implode(" and ", $ftwhere);

// Option lists for the category and status columns
$ftfrom = "components "
	. "\n left join parts on parts.partid=components.partid "
	. "\n left join datasheets on datasheets.dataid=components.datasheet "
	. "\n left join compstates on compstates.compstateid=components.compstateid "
	. "\n left join pgroups on pgroups.partcatid=parts.partcatid "
	;
$ftwhere_nocat = array();
$ftwhere_nostate = array();
foreach ($ftwhere as $cond)
{
	if (strpos($cond, "catdescr") === false)
		$ftwhere_nocat[] = $cond;
	if (strpos($cond, "statedescr") === false)
		$ftwhere_nostate[] = $cond;
}
$ftopts = array(
	"cat" => $myparts->ColumnFilterOptions($dbh, "catdescr", $ftfrom, $ftwhere_nocat),
	"state" => $myparts->ColumnFilterOptions($dbh, "statedescr", $ftfrom, $ftwhere_nostate),
);
	
// Sort direction keyword and order-by clause from the shared helper.
// partnumber is the default sort category when $sc is unknown.
$sortcols = array(
	"0" => "partnumber",
	"1" => "catdescr",
	"2" => "partdescr",
	"3" => "mfgname",
	"4" => "mfgcode",
	"5" => "statedescr,partnumber",
	"6" => "datasheetpath"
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
		$dset[$i]["compid"] = $r_p["compid"];
		$dset[$i]["partid"] = $r_p["partid"];
		$dset[$i]["partnumber"] = $r_p["partnumber"];
		$dset[$i]["catid"] = $r_p["partcatid"];
		$dset[$i]["category"] = $r_p["catdescr"];
		$dset[$i]["datadir"] = $r_p["datadir"];
		$dset[$i]["partdescr"] = $r_p["partdescr"];
		$dset[$i]["datasheet"] = $r_p["datasheetpath"];
		$dset[$i]["mfgname"] = $r_p["mfgname"];
		$dset[$i]["mfgcode"] = $r_p["mfgcode"];
		$dset[$i]["state"] = $r_p["statedescr"];
		$dset[$i]["fprint"] = $r_p["fprintdescr"];
		$i++;
	}
	$s_p->free();
}

// Get total number of components for page calculations
$q = "select count(*) as nc from components"
	. "\n left join parts on parts.partid=components.partid "
	. "\n left join datasheets on datasheets.dataid=components.datasheet "
	. "\n left join pgroups on pgroups.partcatid=parts.partcatid "
	. "\n left join compstates on compstates.compstateid=components.compstateid "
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
$q_partcat = "select partcatid, "
		. "\n catdescr "
		. "\n from pgroups "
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
        <span class="text-element text-head-pagetitle">Components</span>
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
	  <a class="link-button btn-context-active" role="button" href="frm-components.php" title="Components">Components</a>
	  <a class="link-button btn-context" role="button" href="frm-compstates.php" title="Component states">States</a>
	  <a class="link-button btn-context" role="button" href="frm-categories.php" title="Part categories">Categories</a>
	  <a class="link-button btn-context" role="button" href="frm-datasheets.php" title="Data sheets">Data Sheets</a>
	  <a class="link-button btn-context" role="button" href="frm-footprints.php" title="Part footprints">Footprints</a>
	  <a class="link-button btn-context" role="button" href="frm-stock.php" title="Part stock">Stock</a>
    </div>
    <div class="rule rule-formsection">
      <hr>
    </div>
    <div class="container container-pagination"><span class="text-element text-pagination-label">Page:</span>
<?php
$urlq = $formfile."?sc=".$sc."&sd=".$sd;
$urlq .= $ftq;
	
for ($i = 0; $i < $np; $i++)
{
	if ($pg == $i)
		print "<span class=\"text-element text-pagination-num\">".($i+1)."</span>";
	else
		print "<a class=\"link-text link-pagination-num\" href=\"".$urlq."&pg=".$i."\">".($i+1)."</a>";
}
?>
    </div>
    <div class="rule rule-formsection">
      <hr>
    </div>
    <form class="form-container form-filterline-components" name="form-filter" id="form-filter" action="<?php print $url ?>" method="post">
      <?php $myparts->GlobalSearchCell($gsearch); ?>
      <div class="container container-filtercell">
        <button type="submit" class="btn-global-search" form="form-filter" name="btn_search" value="Search">Apply Search</button>
      </div>
    </form>
    <div class="container container-gridhead-components">
      <div class="container container-gridhead-el-B0">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=0&sd=".($sc=="0"?($sd==0?1:0):0)."&pg=".$pg.$ftq ?>">Part Number<?php if($sc=="0") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B0">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=2&sd=".($sc=="2"?($sd==0?1:0):0)."&pg=".$pg.$ftq ?>">Description<?php if($sc=="2") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B1">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=1&sd=".($sc=="1"?($sd==0?1:0):0)."&pg=".$pg.$ftq ?>">Category<?php if($sc=="1") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B2">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=4&sd=".($sc=="4"?($sd==0?1:0):0)."&pg=".$pg.$ftq ?>">Mfg Part<?php if($sc=="4") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B2">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=6&sd=".($sc=="6"?($sd==0?1:0):0)."&pg=".$pg.$ftq ?>">DSht<?php if($sc=="6") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B2">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=5&sd=".($sc=="5"?($sd==0?1:0):0)."&pg=".$pg.$ftq ?>">Status<?php if($sc=="5") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
<?php
$myparts->ColumnFilterCell("pn", $ft["pn"], "B0");
$myparts->ColumnFilterCell("descr", $ft["descr"], "B0");
$myparts->ColumnFilterCell("cat", $ft["cat"], "B1", false, $ftopts["cat"]);
$myparts->ColumnFilterCell("mfg", $ft["mfg"], "B2");
$myparts->ColumnFilterCell("dsfile", $ft["dsfile"], "B2");
$myparts->ColumnFilterCell("state", $ft["state"], "B2", false, $ftopts["state"]);
?>
    </div>
<?php
if ($myparts->SessionMePrivilegeBit(UPRIV_COMPONENTS) || $myparts->SessionMePrivilegeBit(UPRIV_PARTCATS) || $myparts->SessionMePrivilegeBit(UPRIV_DATASHEEETS) || $myparts->SessionMePrivilegeBit(UPRIV_COMPSTATES))
{
?>
    <div class="container container-grid-addline-comps">
      <div class="container container-grid-addline-el-B0">
<?php
	if ($myparts->SessionMePrivilegeBit(UPRIV_COMPONENTS))
	{
?>
        <a class="link-text link-grid-addline" href="javascript:popupOpener('pop-component.php','pop_component',600,900)" title="Add new component">Add Component...</a>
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
        <a class="link-text link-grid-addline" href="javascript:popupOpener('pop-category.php','pop_cat',600,600)" title="Add new part category">Add Category...</a>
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
      <div class="container container-grid-addline-el-B2">
<?php
	if ($myparts->SessionMePrivilegeBit(UPRIV_DATASHEEETS))
	{
?>
        <a class="link-text link-grid-addline" href="javascript:popupOpener('pop-datasheet.php','pop_datasheet',600,600)" title="Add new datasheet">Add...</a>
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
      <div class="container container-grid-addline-el-B2">
<?php
	if ($myparts->SessionMePrivilegeBit(UPRIV_COMPSTATES))
	{
?>
        <a class="link-text link-grid-addline" href="javascript:popupOpener('pop-compstatus.php','pop_compstatus',600,600)" title="Add new component status">Add Status...</a>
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
    </div>
<?php
}

$nd = count($dset);
for ($i = 0; $i < $nd; $i++)
{
	if ($dset[$i]["datasheet"] != NULL)
	{
		$dsheetpath = DATASHEETS_DIR.$dset[$i]["datadir"];
		if (substr($dsheetpath, -1) != "/")
			$dsheetpath .= "/";
		$dsheetpath .= $dset[$i]["datasheet"];
	}
	else 
		$dsheetpath = false;
		
	if ($i%2 == 0)
		$stline = "evn";
	else
		$stline = "odd";
?>
    <div class="container container-grid-data-comps">
      <div class="container container-grid-dataitem-B0-<?php print $stline ?>">
        <a class="link-text link-grid-dataitem" href="javascript:popupOpener('pop-component.php?compid=<?php print $dset[$i]["compid"] ?>','pop_component',600,900)"><?php print htmlentities($dset[$i]["partnumber"]) ?></a>
      </div>
      <div class="container container-grid-dataitem-B0-<?php print $stline ?>">
        <span class="text-element text-grid-dataitem"><?php print htmlentities($dset[$i]["partdescr"])." (".htmlentities($dset[$i]["fprint"]).")" ?></span>
      </div>
      <div class="container container-grid-dataitem-B1-<?php print $stline ?>">
        <a class="link-text link-grid-dataitem" href="javascript:popupOpener('pop-category.php?catid=<?php print $dset[$i]["catid"] ?>','pop_cat',600,600)"><?php print htmlentities($dset[$i]["category"]) ?></a>
      </div>
      <div class="container container-grid-dataitem-B2-<?php print $stline ?>">
        <span class="text-element text-grid-dataitem"><?php print htmlentities($dset[$i]["mfgname"])." (".htmlentities($dset[$i]["mfgcode"]).")" ?></span>
      </div>
      <div class="container container-grid-dataitem-B2-<?php print $stline ?>">
	<?php
	if ($dsheetpath !== false)
	{
	?>
		<a href="javascript:popupOpener('<?php print $dsheetpath ?>','pop_showdatasheet',800,900)" class="responsive-picture imglink-datasheet">
		<picture>
        	<img alt="Datasheet" width="16" height="16" src="./images/icon-pdf.png" loading="lazy">
        </picture>
        </a>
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
      <div class="container container-grid-dataitem-B2-<?php print $stline ?>">
        <span class="text-element text-grid-dataitem"><?php print htmlentities($dset[$i]["state"]) ?></span>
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