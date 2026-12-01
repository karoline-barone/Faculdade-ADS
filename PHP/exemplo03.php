<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exemplo data e hora</title>
</head>
<body>
    <h1>Bem-vindo ao meu website</h1>
    <hr>
    <?php
        $data=date("d/m/Y", time());
        $hora=date("h:i",time());
    ?>
    <p align="center">Hoje é dia:
    <?php echo $data; ?></p>
    <p align="center">e agora são: 
    <?php echo $hora; ?></p>
</body>
</html>