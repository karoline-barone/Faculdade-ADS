<?php
include("conecta.php");
$user=$_REQUEST['usuario'];
$excluir="Delete from usuarios where usuario='$user'";
$resultado=mysqli_query($link,$excluir) or die ("Erro no delete");
header("location:index.php");
?>