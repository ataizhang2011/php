<!DOCTYPE html>
<html lang="es">

<head>
    <?php require_once 'vistas/modulos/meta.php'; ?>
    <title>Document</title>
</head>

<body>
    <?php require_once 'vistas/modulos/header.php'; ?>

    <main>

        <?php

        $vista = $_GET['color'] ?? 'rojo'; // rojo, verde, azul

        switch ($vista) {
            case 'rojo':
                require_once 'vistas/vista_1.php';
                break;
            case 'verde':
                require_once 'vistas/vista_2.php';
                break;
            case 'azul':
                require_once 'vistas/vista_3.php';
                break;
            default :
                require_once 'vistas/error404.php';
        }
        ?>
    </main>

    <?php require_once 'vistas/modulos/footer.php'; ?>
</body>

</html>