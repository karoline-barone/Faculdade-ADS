<?php
    $texto="Mogi Mirim";
    $identificador="cidade";
    $$identificador=$texto;
    echo "<h3>Moro em $cidade</h3>"; //Moro em Mogi Mirim porque identificador recebeu cidade, que recebeu texto Mogi Mirim
    echo '$cidade foi o nome da variavel criada dinamicamente';
?>