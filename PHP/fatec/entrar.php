<?php
include ("conecta.php");
$user=$_REQUEST['usuario'];
$pass=$_REQUEST['senha'];
$consulta="Select *from usuarios where usuario='$user' and senha='$pass'";
$resultado=mysqli_query($link,$consulta) or die ("Erro no select");
if(mysqli_num_rows($resultado)>0)
    header("principal.html");
else
    echo "usuario ou senha inválida!";
mysqli_close($link);
?>