<?php
// Local test for the ColumnFilter* helpers in classes/cl-axtparts.php.
// Run: php tools/test-columnfilters.php
// No database needed: ColumnFiltersWhere only calls real_escape_string,
// which this stub implements like mysqli does for strings.

error_reporting(E_ALL & ~E_DEPRECATED);

require_once __DIR__ . "/../axtparts/classes/cl-axtparts.php";
require_once __DIR__ . "/../axtparts/includes/popup-form-actions.php";

class StubDbh
{
	public function real_escape_string($s)
	{
		// mysqli-style escaping sufficient for these tests
		return str_replace(
			array("\\", "\x00", "\n", "\r", "'", '"'),
			array("\\\\", "\\0", "\\n", "\\r", "\\'", '\\"'),
			$s
		);
	}
}

$fails = 0;
function check($label, $actual, $expected)
{
	global $fails;
	if ($actual === $expected)
		print "PASS  $label\n";
	else
	{
		$fails++;
		print "FAIL  $label\n  expected: " . var_export($expected, true) . "\n  actual:   " . var_export($actual, true) . "\n";
	}
}

$myparts = new axtparts();
$dbh = new StubDbh();

// ---- ColumnFiltersRead ----
$_GET = array(
	"ft_pn" => " AX0001 ",
	"ft_qty" => ">=10",
	"ft_descr" => "",
);
$ft = $myparts->ColumnFiltersRead(array("pn", "qty", "descr", "cat"));
check("read trims", $ft["pn"], "AX0001");
check("read keeps operators", $ft["qty"], ">=10");
check("read empty when missing", $ft["descr"], "");
check("read missing name", $ft["cat"], "");

// ---- ColumnFiltersQuery ----
check("query skips empty", $myparts->ColumnFiltersQuery($ft), "&ft_pn=AX0001&ft_qty=%3E%3D10");
check("query empty", $myparts->ColumnFiltersQuery(array("a" => "", "b" => "")), "");

// ---- ColumnFiltersWhere ----
// stock page: text filters + numeric qty
$ft = array("pn" => "AX00", "descr" => "1k 0805", "locref" => "tape", "qty" => ">=50", "locn" => "");
$w = $myparts->ColumnFiltersWhere($dbh, $ft,
	array("pn" => "partnumber", "descr" => "partdescr", "locref" => "locref", "locn" => "locdescr"),
	array("qty" => "qty"));
check("where builds LIKE", $w[0], "partnumber like '%AX00%'");
check("where builds LIKE 2", $w[1], "partdescr like '%1k 0805%'");
check("where builds LIKE 3", $w[2], "locref like '%tape%'");
check("where numeric ge", $w[3], "qty >= 50");
check("where skips inactive", count($w), 4);

// numeric variants
foreach (array(
	array("<=5", "qty <= 5"),
	array(">0", "qty > 0"),
	array("<3", "qty < 3"),
	array("12", "qty = 12"),
	array("12.5", "qty = 12.5"),
) as $case)
{
	$w = $myparts->ColumnFiltersWhere($dbh, array("qty" => $case[0]), array(), array("qty" => "qty"));
	check("numeric {$case[0]}", $w[0], $case[1]);
}

// injection attempt is escaped
$w = $myparts->ColumnFiltersWhere($dbh, array("pn" => "x'--"), array("pn" => "partnumber"));
check("where escapes quotes", $w[0], "partnumber like '%x\\'--%'");

// ---- Shared sort and pagination helpers ----
$sortcols = array(0 => "partnumber", 1 => "partdescr");
check("sort clause ascending", $myparts->SortClause(0, 0, $sortcols), "\n order by partnumber asc ");
check("sort clause descending", $myparts->SortClause(1, 1, $sortcols), "\n order by partdescr desc ");
check("sort clause invalid column defaults", $myparts->SortClause(9, 0, $sortcols), "\n order by partnumber asc ");
check(
	"sort url toggles active column and preserves state",
	$myparts->SortUrl("frm-parts.php", 0, 0, 0, 2, "&q=Battery&ft_pn=AX0001"),
	"frm-parts.php?sc=0&sd=1&pg=2&q=Battery&ft_pn=AX0001"
);
check(
	"sort url starts another column ascending",
	$myparts->SortUrl("frm-parts.php", 1, 0, 1, 0),
	"frm-parts.php?sc=1&sd=0&pg=0"
);
check(
	"sort url does not toggle invalid fractional column",
	$myparts->SortUrl("frm-parts.php", 0, "0.5", 1, 0),
	"frm-parts.php?sc=0&sd=0&pg=0"
);
check("sort indicator is blank on inactive column", $myparts->SortIndicator(1, 0, 0), "");
check("sort indicator points up for ascending", $myparts->SortIndicator(0, 0, 0), " \xE2\x96\xB2");
check("sort indicator points down for descending", $myparts->SortIndicator(0, 0, 1), " \xE2\x96\xBC");
check("sort indicator remains blank for fractional column", $myparts->SortIndicator(0, "0.5", 0), "");

ob_start();
$myparts->PaginationLinks("frm-parts.php?q=Battery&ft_pn=AX0001", 1, 3);
$html = ob_get_clean();
check(
	"pagination preserves base query and active page",
	$html,
	'<a class="link-text link-pagination-num" href="frm-parts.php?q=Battery&ft_pn=AX0001&pg=0">1</a>'
	. '<span class="text-element text-pagination-num">2</span>'
	. '<a class="link-text link-pagination-num" href="frm-parts.php?q=Battery&ft_pn=AX0001&pg=2">3</a>'
);

ob_start();
$myparts->PaginationLinks("frm-roles.php", 0, 2);
$html = ob_get_clean();
check(
	"pagination adds question mark when base has no query",
	$html,
	'<span class="text-element text-pagination-num">1</span>'
	. '<a class="link-text link-pagination-num" href="frm-roles.php?pg=1">2</a>'
);

ob_start();
$myparts->PaginationLinks("frm-parts.php", 0, 0);
check("pagination with no pages is empty", ob_get_clean(), "");

// ---- Popup action markup ----
$popupActions = axtparts_popup_save_delete_actions("form-category", "pop-category.php?catid=1&mode=edit", true, "Update");
check(
	"popup actions escape URL and keep custom save value",
	$popupActions,
	"      <div class=\"container container-pop-btn\">\n" .
	"        <button type=\"submit\" class=\"btn-pop-update\" form=\"form-category\" formaction=\"pop-category.php?catid=1&amp;mode=edit\" value=\"Update\" name=\"btn_save\" onclick=\"delClear()\">Save</button>\n" .
	"        <button type=\"submit\" class=\"btn-pop-delete\" form=\"form-category\" formaction=\"pop-category.php?catid=1&amp;mode=edit\" value=\"Delete\" name=\"btn_delete\" onclick=\"delSet()\">Delete</button>\n" .
	"      </div>"
);
check(
	"popup add actions omit delete button",
	axtparts_popup_save_delete_actions("form-category", "pop-category.php", false),
	"      <div class=\"container container-pop-btn\">\n" .
	"        <button type=\"submit\" class=\"btn-pop-update\" form=\"form-category\" formaction=\"pop-category.php\" value=\"Save\" name=\"btn_save\" onclick=\"delClear()\">Save</button>\n" .
	"      </div>"
);

// junk numeric input is ignored
$w = $myparts->ColumnFiltersWhere($dbh, array("qty" => "drop table"), array(), array("qty" => "qty"));
check("numeric junk ignored", count($w), 0);

// subquery expression passes through (parts stock, datasheets using)
$stkexpr = "(select sum(qty) from stock where stock.partid=parts.partid)";
$w = $myparts->ColumnFiltersWhere($dbh, array("stock" => ">=100"), array(), array("stock" => $stkexpr));
check("subquery expression ge", $w[0], $stkexpr . " >= 100");

// concat expression (components mfg filter)
$w = $myparts->ColumnFiltersWhere($dbh, array("mfg" => "yageo"), array("mfg" => "concat(mfgname,' ',mfgcode)"));
check("concat expression like", $w[0], "concat(mfgname,' ',mfgcode) like '%yageo%'");

// ---- Global search ----
check("global search query", $myparts->GlobalSearchQuery("battery 9V"), "&q=battery+9V");
check("global search query empty", $myparts->GlobalSearchQuery(""), "");
check("global search skips empty", count($myparts->GlobalSearchWhere($dbh, "", array("partnumber"))), 0);
$w = $myparts->GlobalSearchWhere($dbh, "AX'01", array("partnumber", "qty"));
check("global search builds OR", $w[0], "(cast(partnumber as char) like '%AX\\'01%' or cast(qty as char) like '%AX\\'01%')");

ob_start();
$myparts->GlobalSearchCell("Battery <9V>");
$html = ob_get_clean();
check("global search renders input", (strpos($html, 'class="input-global-search" name="q"') !== false), true);
check("global search escapes value", (strpos($html, 'value="Battery &lt;9V&gt;"') !== false), true);

// ---- ColumnFilterCell output ----
ob_start();
$myparts->ColumnFilterCell("pn", "AX00<b>", "B0");
$html = ob_get_clean();
check("cell name", (strpos($html, 'name="ft_pn"') !== false), true);
check("cell escapes value", (strpos($html, 'value="AX00&lt;b&gt;"') !== false), true);
check("cell class", (strpos($html, 'container-gridhead-el-B0 gridfilter-cell') !== false), true);

ob_start();
$myparts->ColumnFilterCell("qty", "", "B1", true);
$html = ob_get_clean();
check("cell numeric placeholder", (strpos($html, "&gt;=10") !== false), true);
check("cell numeric class", (strpos($html, 'container-gridhead-el-B1 gridfilter-cell') !== false), true);

// ---- ColumnFilterCell with option list ----
ob_start();
$myparts->ColumnFilterCell("cat", "Battery", "B1", false, array("Battery", "Cable", "Resistor SMD"));
$html = ob_get_clean();
check("opts renders select", (strpos($html, '<select class="select-gridfilteropts" name="ft_cat"') !== false), true);
check("opts renders find box", (strpos($html, 'name="fs_cat"') !== false), true);
check("opts All option", (strpos($html, '<option value="">All</option>') !== false), true);
check("opts selects current", (strpos($html, '<option value="Battery" selected>') !== false), true);
check("opts escapes values", (strpos($html, '<option value="Resistor SMD">Resistor SMD</option>') !== false), true);

// current value not in the list is still shown
ob_start();
$myparts->ColumnFilterCell("cat", "Zener <weird>", "B1", false, array("Battery"));
$html = ob_get_clean();
check("opts keeps unknown value escaped", (strpos($html, '<option value="Zener &lt;weird&gt;" selected>') !== false), true);

if ($fails == 0)
	print "\nALL TESTS PASSED\n";
else
	print "\n$fails TEST(S) FAILED\n";
exit($fails == 0 ? 0 : 1);
