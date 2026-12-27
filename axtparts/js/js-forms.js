function windowOpener(thisURL)
{
	var sw = screen.availWidth;
	var sh = screen.availHeight-20;
	if (sw > 900)
		sw = 900;
	NewWindow = window.open(thisURL,"storagebox","toolbar=no,width=640,height=480,location=no,directories=no,status=yes,menubar=no,scrollbars=yes,resizable=yes");
	NewWindow.focus();
	NewWindow.resizeTo(sw, sh);
	NewWindow.moveTo(100,10);
}

// Shared <dialog> used by popupOpener instead of browser popup windows.
var axtpop = null;

function axtpopEnsure()
{
  if (axtpop)
    return axtpop;
  var dlg = document.createElement("dialog");
  dlg.id = "axtpop-dialog";
  dlg.style.cssText = "border:none;padding:0;border-radius:8px;max-width:94vw;max-height:92vh;box-shadow:0 8px 30px rgba(0,0,0,.35);";
  dlg.innerHTML = '<iframe id="axtpop-frame" style="border:none;display:block;width:min('
    + "calc(60vh + 60px)"
    + ',94vw);height:60vh;"></iframe>';
  document.body.appendChild(dlg);
  dlg.addEventListener("click", function(e) {
    if (e.target === dlg)
      axtpopClose();
  });
  dlg.addEventListener("cancel", function(e) {
    if (window.dirtybit) {
      e.preventDefault();
      if (!window.confirm("Please Save or Cancel changes")) return;
    }
    axtpopClose();
  });
  axtpop = dlg;
  return dlg;
}

function axtpopClose()
{
  if (!axtpop || !axtpop.open)
    return;
  axtpop.close();
  var f = document.getElementById("axtpop-frame");
  if (f)
    f.src = "about:blank";
  // The dialog edits data behind the page, so refresh like the old
  // popups did via UpdateParent when they closed.
  window.location.href = window.location.href;
}

function popupOpener(thisURL,windowname,wsize,hsize)
{
  // Keep the old window.open path when the native dialog API is missing.
  var dlg = axtpopEnsure();
  if (!dlg.showModal) {
    newPopup = window.open(thisURL,windowname,"toolbar=no,width="+wsize+",height="+hsize+",location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=yes");
    newPopup.focus();
    return;
  }
  var frame = document.getElementById("axtpop-frame");
  frame.style.height = Math.min(hsize, Math.round(window.innerHeight * 0.9)) + "px";
  frame.style.width = Math.min(wsize, Math.round(window.innerWidth * 0.94)) + "px";
  frame.src = thisURL;
  dlg.showModal();
}

function popupOpenerMenus(thisURL,windowname,wsize,hsize)
{
  popupOpener(thisURL,windowname,wsize,hsize);
}
var dirtybit = 0;
function dirtyset()
{
  dirtybit = 1;
}
function dirtyclear()
{
  dirtybit = 0;
}
function frmCheck()
{
  var ok = 1;
  if (ok)
    return true;
  else
    return false;
}
function frmCheckDirty()
{
  if (dirtybit)
  {
    alert("Please Save or Cancel changes");
    return false;
  }
  else
    return true;
}
function deleteCheck()
{
  if (delbit)
  {
    var x = confirm("Warning: Delete action will destroy data. Continue?");
    if (x)
      return true;
    else
      return false;
  }
  else
    return true;
}
var delbit = 0;
function delSet()
{
  delbit = 1;
}
function delClear()
{
  delbit = 0;
}

// ---- Per-column grid filters ----
// Two cell types share the navigation helper:
//   input.input-gridfilter      — text or numeric filter (Enter applies)
//   .input-gridfiltersearch     — "Find..." box that narrows the option
//                                list next to it (select.select-gridfilteropts)
// The option select lives in the grid header, outside any form;
// choosing an option navigates, preserving the other filters and
// dropping the page number — like docs/INVENTORY.html.

function gridFilterNav(input)
{
  var url = new URL(window.location.href);
  if (input.value === "")
    url.searchParams.delete(input.name);
  else
    url.searchParams.set(input.name, input.value);
  url.searchParams.delete("pg");
  window.location.href = url.href;
}

document.addEventListener("DOMContentLoaded", function() {
  var inputs = document.querySelectorAll("input.input-gridfilter, select.input-gridfilter");
  for (var i = 0; i < inputs.length; i++)
  {
    (function(input) {
      input.addEventListener("keydown", function(e) {
        if (e.key === "Enter") { e.preventDefault(); gridFilterNav(input); }
      });
      input.addEventListener("search", function() { gridFilterNav(input); });
    })(inputs[i]);
  }

  // Option-list filters: the Find box narrows the sibling select's
  // options live; picking an option applies the filter immediately.
  var cells = document.querySelectorAll(".gridfilter-cell");
  for (var c = 0; c < cells.length; c++)
  {
    var find = cells[c].querySelector("input.input-gridfiltersearch");
    var sel = cells[c].querySelector("select.select-gridfilteropts");
    if (!find || !sel)
      continue;
    (function(find, sel) {
      find.addEventListener("input", function() {
        var q = find.value.toLowerCase();
        for (var o = 0; o < sel.options.length; o++)
        {
          var opt = sel.options[o];
          opt.hidden = (o > 0) && (opt.text.toLowerCase().indexOf(q) === -1);
        }
      });
      sel.addEventListener("change", function() { gridFilterNav(sel); });
    })(find, sel);
  }
});