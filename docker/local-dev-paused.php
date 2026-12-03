<?php
/* Local Docker/development copy: keep Guardian auto-update paused so local
   edits to sy.php are never overwritten by the published GitHub raw file.
   The production file published on GitHub still ships with
   FM_UPDATE_PAUSED = false, so deployed copies keep auto-update enabled.
   The explicit "Check for updates now" button and DB backup/restore keep
   working; only the automatic remote apply is disabled here. */
if (!defined('FM_UPDATE_PAUSED')) {
    define('FM_UPDATE_PAUSED', true);
}
