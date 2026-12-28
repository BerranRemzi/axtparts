<?php

function axtparts_popup_save_delete_actions($formId, $url, $showDelete, $saveValue = "Save")
{
	$formId = htmlspecialchars($formId, ENT_QUOTES, "UTF-8");
	$url = htmlspecialchars($url, ENT_QUOTES, "UTF-8");
	$saveValue = htmlspecialchars($saveValue, ENT_QUOTES, "UTF-8");

	$html = "      <div class=\"container container-pop-btn\">\n";
	$html .= "        <button type=\"submit\" class=\"btn-pop-update\" form=\"{$formId}\" formaction=\"{$url}\" value=\"{$saveValue}\" name=\"btn_save\" onclick=\"delClear()\">Save</button>\n";
	if ($showDelete)
		$html .= "        <button type=\"submit\" class=\"btn-pop-delete\" form=\"{$formId}\" formaction=\"{$url}\" value=\"Delete\" name=\"btn_delete\" onclick=\"delSet()\">Delete</button>\n";
	$html .= "      </div>";

	return $html;
}
