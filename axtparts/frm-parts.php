<?php
// ********************************************
// Copyright 2003-2016 AXT Systems Pty Limited.
// All rights reserved.
// Author: Geoff Swan
// ********************************************
// $Id: frm-parts.php 202 2016-07-17 06:08:05Z gswan $

// Parameters passed: 
// $pg: page number (0-n-1)
// $sc: sort category
//      0=part number
//      1=category
//      2=description
//      3=footprint
// $fc: filter category

session_start();
header("Cache-control: private");
header('Content-Type: text/html; charset=UTF-8');

include("config/config-axtparts.php");
require_once("classes/cl-axtparts.php");
$formfile = "frm-parts.php";
$formname = "parts";
$formtitle= "Parts Book";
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
$ftnames = array("pn", "descr", "cat", "fprint", "stock");
$ft = $myparts->ColumnFiltersRead($ftnames);

// URL fragment carrying the column filters through sort/page links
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

// Retrieve the parts for display
$dset = array();
$q_p = "select parts.*, footprint.*, pgroups.*, "
	. "\n (select sum(qty) from stock where stock.partid=parts.partid) as stockqty "
	. "\n from parts "
	. "\n left join footprint on footprint.fprintid=parts.footprint "
	. "\n left join pgroups on pgroups.partcatid=parts.partcatid "
	;

// filter by category if selected
// stockqty is a subquery alias; MySQL cannot reference it in WHERE,
// so the stock filter uses the subquery expression directly
$stkexpr = "(select sum(qty) from stock where stock.partid=parts.partid)";
$ftwhere = array();
if (($fc !== false) && ($fc != ""))
	$ftwhere[] = "parts.partcatid='".$dbh->real_escape_string($fc)."' ";
$ftwhere = array_merge($ftwhere, $myparts->ColumnFiltersWhere($dbh, $ft,
	array(
		"pn" => "partnumber",
		"descr" => "partdescr",
		"cat" => "catdescr",
		"fprint" => "fprintdescr",
	),
	array(
		"stock" => $stkexpr,
	)));
if (count($ftwhere) > 0)
	$q_p .= "\n where ".implode(" and ", $ftwhere);
	
// Sort direction keyword and order-by clause from the shared helper.
// partnumber is the default sort category when $sc is unknown.
$sortcols = array(
	"0" => "partnumber",
	"1" => "catdescr",
	"2" => "partdescr",
	"3" => "fprintdescr",
	"4" => "stockqty"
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
		$dset[$i]["partid"] = $r_p["partid"];
		$dset[$i]["partnumber"] = $r_p["partnumber"];
		$dset[$i]["catid"] = $r_p["partcatid"];
		$dset[$i]["category"] = $r_p["catdescr"];
		$dset[$i]["partdescr"] = $r_p["partdescr"];
		$dset[$i]["fprintid"] = $r_p["footprint"];
		$dset[$i]["fprint"] = $r_p["fprintdescr"];
		
		// Query how much stock we have of this at the different locations
		$q_stk = "select sum(qty) as stockqty "
			. "\n from stock "
			. "\n where partid='".$dbh->real_escape_string($r_p["partid"])."' "
			;
		$s_stk = $dbh->query($q_stk);
		$dset[$i]["stockqty"] = 0;
		$dset[$i]["stockloc"] = "";
		if ($s_stk)
		{
			$r_stk = $s_stk->fetch_assoc();
			if ($r_stk["stockqty"] !== null)
			{
				$dset[$i]["stockqty"] = $r_stk["stockqty"];
					
				$q_sl = "select * "
					. "\n from stock "
					. "\n left join locn on locn.locid=stock.locid "
					. "\n where partid='".$dbh->real_escape_string($r_p["partid"])."' "
					;
				$s_sl = $dbh->query($q_sl);
				if ($s_sl)
				{
					while ($r_sl = $s_sl->fetch_assoc())
						$dset[$i]["stockloc"] .= $r_sl["locref"].", ";
					$dset[$i]["stockloc"] = substr($dset[$i]["stockloc"], 0, -2);
					$s_sl->free();
				}
			}
			$s_stk->free();
		}
		$i++;
	}
	$s_p->free();
}

// Get total number of parts for page calculations
$q = "select count(*) as nc from parts "
	. "\n left join footprint on footprint.fprintid=parts.footprint "
	. "\n left join pgroups on pgroups.partcatid=parts.partcatid "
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
        <span class="text-element text-head-pagetitle">Parts</span>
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
	  <a class="link-button btn-context-active" role="button" href="frm-parts.php" title="Parts">Parts</a>
	  <a class="link-button btn-context" role="button" href="frm-components.php" title="Components">Components</a>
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
if (($fc !== false) && ($fc != ""))
	$urlq .= "&fc=".urlencode($fc);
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
    <form class="form-container form-filterline-parts" name="form-filter" id="form-filter" action="<?php print $url ?>" method="post">
      <div class="container container-filtercell">
	    <button type="submit" class="btn-filterline" form="form-filter" name="btn_filter" id="btn_filter" value="Filter" formaction="<?php print $url ?>">Apply Filter</button>
	  </div>
      <div class="container container-filtercell">
	    <select name="sel-partcat" class="select sel-filterline" form="form-filter">
          <?php $myparts->RenderOptionList($list_partcat, $fc, false); ?>
        </select>
	  </div>
    </form>
    <div class="container container-gridhead-parts">
      <div class="container container-gridhead-el-B0">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=0&sd=".($sc=="0"?($sd==0?1:0):0)."&pg=".$pg."&fc=".urlencode($fc).$ftq ?>">Part Number<?php if($sc=="0") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B0">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=2&sd=".($sc=="2"?($sd==0?1:0):0)."&pg=".$pg."&fc=".urlencode($fc).$ftq ?>">Description<?php if($sc=="2") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B1">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=1&sd=".($sc=="1"?($sd==0?1:0):0)."&pg=".$pg."&fc=".urlencode($fc).$ftq ?>">Category<?php if($sc=="1") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B2">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=3&sd=".($sc=="3"?($sd==0?1:0):0)."&pg=".$pg."&fc=".urlencode($fc).$ftq ?>">Footprint<?php if($sc=="3") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
      <div class="container container-gridhead-el-B2">
        <a class="link-text link-gridhead-column" href="<?php print $formfile."?sc=4&sd=".($sc=="4"?($sd==0?1:0):0)."&pg=".$pg."&fc=".urlencode($fc).$ftq ?>">Stock<?php if($sc=="4") print $sd==0?" \u{25B2}":" \u{25BC}"; ?></a>
      </div>
<?php
$myparts->ColumnFilterCell("pn", $ft["pn"], "B0");
$myparts->ColumnFilterCell("descr", $ft["descr"], "B0");
$myparts->ColumnFilterCell("cat", $ft["cat"], "B1");
$myparts->ColumnFilterCell("fprint", $ft["fprint"], "B2");
$myparts->ColumnFilterCell("stock", $ft["stock"], "B2", true);
?>
    </div>
<?php
if ($myparts->SessionMePrivilegeBit(UPRIV_PARTS) || $myparts->SessionMePrivilegeBit(UPRIV_PARTCATS) || $myparts->SessionMePrivilegeBit(UPRIV_FOOTPRINTS))
{
?>
    <div class="container container-grid-addline-parts">
      <div class="container container-grid-addline-el-B0">
<?php
	if ($myparts->SessionMePrivilegeBit(UPRIV_PARTS))
	{
?>
        <a class="link-text link-grid-addline" href="javascript:popupOpener('pop-part.php<?php print ($fc === false ? "" : "?fc=".urlencode($fc)) ?>','pop_part',600,900)">Add Part...</a>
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
?>
      </div>
      <div class="container container-grid-addline-el-B2">
<?php
	if ($myparts->SessionMePrivilegeBit(UPRIV_FOOTPRINTS))
	{
?>
        <a class="link-text link-grid-addline" href="javascript:popupOpener('pop-footprint.php','pop_fprint',600,600)">Add Footprint...</a>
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
	if ($i%2 == 0)
		$stline = "evn";
	else
		$stline = "odd";
?>
    <div class="container container-grid-data-parts">
      <div class="container container-grid-dataitem-B0-<?php print $stline ?>">
        <a class="link-text link-grid-dataitem" href="javascript:popupOpener('pop-part.php?partid=<?php print $dset[$i]["partid"].($fc === false ? "" : "&fc=".$fc) ?>','pop_part',600,900)"><?php print htmlentities($dset[$i]["partnumber"]) ?></a>
      </div>
      <div class="container container-grid-dataitem-B0-<?php print $stline ?>">
        <span class="text-element text-grid-dataitem"><?php print htmlentities($dset[$i]["partdescr"]) ?></span>
      </div>
      <div class="container container-grid-dataitem-B1-<?php print $stline ?>">
        <a class="link-text link-grid-dataitem" href="javascript:popupOpener('pop-category.php?catid=<?php print $dset[$i]["catid"] ?>','pop_cat',600,600)"><?php print htmlentities($dset[$i]["category"]) ?></a>
      </div>
      <div class="container container-grid-dataitem-B2-<?php print $stline ?>">
        <a class="link-text link-grid-dataitem" href="javascript:popupOpener('pop-footprint.php?fprintid=<?php print $dset[$i]["fprintid"] ?>','pop_fprint',600,600)"><?php print htmlentities($dset[$i]["fprint"]) ?></a>
      </div>
      <div class="container container-grid-dataitem-B2-<?php print $stline ?>">
        <span class="text-element text-grid-dataitem"><?php print htmlentities($dset[$i]["stockqty"]) ?></span>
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