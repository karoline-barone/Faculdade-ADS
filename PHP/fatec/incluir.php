<?php
include("conecta.php");
$user=$_REQUEST['usuario'];
$pass=$_REQUEST['senha'];
$inserir="Insert into usuarios(usuario,senha)values('$user','$pass')";
$resultado=mysqli_query($link,$inserir) or die("Erro no insert");
header("location:index.php"); //chama o index novamente
?>