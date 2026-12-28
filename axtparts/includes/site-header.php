<div class="container container-header">
  <div class="container container-head-left">
    <span class="text-element text-head-siteheading"><?php print SYSTEMHEADING ?></span>
    <span class="text-element text-head-pagetitle"><?php print htmlentities((string)$page_title, ENT_QUOTES, "UTF-8") ?></span>
  </div>
  <div class="container container-head-right">
    <button type="button" class="btn-logout" onclick="javascript:top.location.href='logout.php'">Logout</button>
    <span class="text-element text-head-user"><?php print $myparts->SessionMeName() ?></span>
  </div>
</div>
