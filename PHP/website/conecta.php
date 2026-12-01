<?php
    $link=mysqli_connect("localhost", "root", "") or die ("Não encontrei o Mysql");
    mysqli_select_db($link,"login") or die ("Não encontrei o banco");
?>