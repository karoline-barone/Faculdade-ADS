<?php
    include("conecta.php");
    $user=$_REQUEST['usuario'];
    $pass=$_REQUEST['senha'];
    $alterar="Update usuarios SET usuario='$user', senha='$pass' where usuario='$user'";
    $resultado=mysqli_query($link,$alterar) or die("Erro no update");
    header("location:index.php");
?>