<?php
session_start();
session_destroy();
header("Location: dprdigitalinnovations.com/admin/login");
exit();
?>
