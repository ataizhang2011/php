<?php

if ($_GET) {

    // print_r($_GET);

    if (empty($_GET)) {
        header('Location: index.php');
        exit();
    }

    $viajeEncontrado = false;

    // leer los datos del fichero json
    $json_string = file_get_contents('travels.json');
    $json_array = json_decode($json_string, true);
    $destinoLower = trim(strtolower($_GET['destino']));

    if (empty($destinoLower)) {
        header('Location: index.php?error=empty');
    }

    // echo "Destino: " . $destinoLower . "<hr>";
    $arrayViaje = [];

    foreach ($json_array as $viaje) {
        if (str_contains(strtolower($viaje['lugar']), $destinoLower)) {
            $arrayViaje = $viaje;
            $viajeEncontrado = true;
            break;
        }
    }

    $title = $_GET['destino'];
    if (!$viajeEncontrado) {
        header('Location: index.php?error=no-trobat');
    }
} else {
    header('Location: index.php');
}

// print_r($arrayViaje);
?>

<!DOCTYPE html>
<html lang="es">

<?php require_once "head.php"; ?>

<body>
     <?php require_once "nav.php" ?>
     <main>
        <div class="container div_destino">
            <h2><?= $arrayViaje['nombre'] ?></h2>
            <div>
                <img src="<?= $arrayViaje['img'] ?>" alt="<?= $arrayViaje['nombre'] ?>">
                <div>
                    <p id="descripcion"><?= $arrayViaje['descripcion'] ?></p>
                    <p id="texto"><?= $arrayViaje['texto'] ?></p>
                    <p id="precio">Precio : ¡Solo <?= number_format($arrayViaje['precio'], 2) ?>€!</p>
                </div>
            </div>
        </div>
     </main>
    <?php require_once "footer.php" ?>
</body>

</html>