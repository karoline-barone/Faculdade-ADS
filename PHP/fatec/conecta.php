<?php
    $link=mysqli_connect("localhost","root","","") or die("Não encontrei o Mysql");
    mysqli_select_db($link,"fatec") or die("Não encontrei o banco");
?>