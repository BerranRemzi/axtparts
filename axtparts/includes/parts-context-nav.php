<?php
$parts_context_items = array(
	"parts" => array("frm-parts.php", "Parts", "Parts"),
	"components" => array("frm-components.php", "Components", "Components"),
	"states" => array("frm-compstates.php", "Component states", "States"),
	"categories" => array("frm-categories.php", "Part categories", "Categories"),
	"datasheets" => array("frm-datasheets.php", "Data sheets", "Data Sheets"),
	"footprints" => array("frm-footprints.php", "Part footprints", "Footprints"),
	"stock" => array("frm-stock.php", "Part stock", "Stock")
);
?>
<div class="container container-contextbuttons-parts">
<?php
foreach ($parts_context_items as $key => $item)
{
	$class = ($parts_context_active === $key) ? "btn-context-active" : "btn-context";
?>
  <a class="link-button <?php print $class ?>" role="button" href="<?php print $item[0] ?>" title="<?php print $item[1] ?>"><?php print $item[2] ?></a>
<?php
}
?>
</div>
