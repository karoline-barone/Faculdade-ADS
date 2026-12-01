<?php
    $i=0;
    $valor=10;
    while($i<=50)
    {
        if($valor==15)
        {
            echo "Vou interromper o loop <br>";
            break;
        }
        $i++;
        $valor++;
        echo "O valor de \$i agora é : $i e o \$valor é: $valor <br>";
    }
    echo "Executei essa linha depois do break";
?>