<?php
session_start();

$error_login = $_SESSION['error_login'] ?? false;
?>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Working Better</title>
    <link rel="stylesheet" href="css/style.css">

</head>

<body>
    <?php require_once "header.php" ?>
<main>
    <div class="index_main">
        <?php require_once "sectionleft.php" ?>
        <section id="form_section">
            <form action="login.php" method="POST" name="form_login">
                <h2>Formulario de Inicio de Sesión</h2>
                <div>
                    <label for="user" name="user">Usuario:</label><br>
                    <input type="text" name="user" id="user">
                </div>
                <div>
                    <label for="pass" name="pass">Contraseña:</label><br>
                    <input type="password" name="pass" id="pass">
                </div>
                <div>
                    <p id="error_login"></p>
                    <?php if ($error_login) : ?>
                        <p><?= $error_login ?></p>
                    <?php endif; ?>
                </div>
                <div>
                    <button type="submit">Ingresar</button><br>
                    <a href="registro.php">¿No tienes cuenta?Registrate aquí</a>
                </div>
            </form>
        </section>
    </div>
</main>
    <?php require_once "footer.php" ?>