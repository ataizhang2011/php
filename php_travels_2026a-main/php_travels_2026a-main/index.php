<?php

// leer los datos del fichero json
$json_string = file_get_contents('travels.json');
$json_array = json_decode($json_string, true);


$title = "PHP TRAVELS";

?>

<!DOCTYPE html>
<html lang="es">
<?php require_once "head.php"; ?>

<body>
    <?php require_once "nav.php" ?>
    <div>
        <p id="mensaje-error" class="container">
            <?php

            if ($_GET) {
                if ($_GET['error'] == "no-trobat") {
                    echo "Destino no encontrado";
                }
                if ($_GET['error'] == "empty") {
                    echo "Por favor, escriba un destino en la casilla";
                }
            }
            ?>
        </p>


    </div>
    <main>
        <div class="container cards">

            <?php for ($i = 1; $i < count($json_array); $i++) { ?>
                <div class="card">
                    <h2><?= $json_array[$i]['nombre'] ?></h2>
                    <p><?= number_format($json_array[$i]['precio'], 2) . "€" ?></p>
                    <img src="<?= $json_array[$i]['img'] ?>" alt="<?= $json_array[$i]['lugar'] ?>">
                    <a href="destino.php?destino=<?= $json_array[$i]['lugar'] ?>">Más información</a>
                </div>

            <?php } ?>


        </div>
    </main>

    <?php require_once "footer.php" ?>
</body>

</html>