<?php
session_start();
require_once 'conexion.php';

$mensaje = $_SESSION['mensaje'] ?? false;

if (isset($_POST['accion_update']) && $_POST['accion_update'] == "editar") {
    $alias = $_SESSION['alias'];
    $img_ruta = $_SESSION['img_ruta'];
    
    // Obtener datos de este usuario
    $select_datos = 'SELECT nombre_usuario,apellido_usuario,email_usuario FROM usuarios WHERE alias_usuario = :user';
    $respuesta_datos = $pdo->prepare($select_datos);
    $respuesta_datos->execute([
        ':user' => $alias
    ]);
    $resultado_datos = $respuesta_datos->fetch();
    
    $nombre_usuario = $resultado_datos['nombre_usuario'];
    $apellido_usuario = $resultado_datos['apellido_usuario'];
    $email_usuario = $resultado_datos['email_usuario'];

    $select_id = 'SELECT id_usuario FROM usuarios WHERE alias_usuario = :user';
    $respuesta_id = $pdo->prepare($select_id);
    $respuesta_id->execute([
        ':user' => $alias
    ]);
    $resultado_id = $respuesta_id->fetch();
    $_SESSION['id'] = $resultado_id['id_usuario'];
    $_SESSION['alias'] = $alias;
    
    unset($_SESSION['mensaje']);
    // header('Location: main.php');
    // exit();
}

?>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/script.js" defer></script>
</head>

<body>
    <?php require_once "header_main.php" ?>
    <main>
        <div class="index_main">
        <?php require_once "sectionleft.php" ?>
        <section id="reg_section" class="reg_section">
            <form action="update.php" method="POST" name="form_registro" id="form_registro" enctype="multipart/form-data">
                <h2>Formulario de actualizacion</h2>
                <div>
                    <label for="nombre" name="nombre">Nombre real:</label><br>
                    <input type="text" name="nombre" id="nombre" value="<?= $nombre_usuario ?>">
                </div>
                <div>
                    <label for="apellido" name="apellido">Apellido real:</label><br>
                    <input type="text" name="apellido" id="apellido"  value="<?= $apellido_usuario ?>">
                </div>
                <div>
                    <label for="email" name="email">Correo electrónico:</label><br>
                    <input type="email" name="email" id="email"  value="<?= $email_usuario ?>">
                    <p id="error-email"></p>
                </div>
                <div>
                    <label for="alias" name="alias">Alias de usuario:</label><br>
                    <input type="text" name="alias" id="alias" placeholder="no puede cambiar">
                </div>
                <div>
                    <label for="password" name="password">Contraseña:</label><br>
                    <input type="password" name="password" id="password" minlength="8" maxlength="10">
                    <p id="error-password"></p>
                </div>
                <div>
                    <label for="password2" >Confirmar contraseña:</label><br>
                    <input type="password" name="password2" id="password2" minlength="8" maxlength="10">
                    <p id="error-password"></p>
                </div>
                <div>
                    <label for="imagen">Imagen de perfil:</label>
                    <input type="file" name="imagen" id="imagen"
                        accept=".jpg,.jpeg,.png,.webp,.avif,image/jpeg,image/png,image/webp,image/avif"
                        required>
                </div>
                <div>
                <?php if($mensaje) : ?>
                    <p id="error_login"><?= $mensaje ?></p>
                <?php endif; ?>    
                </div>
                <div>
                    <button type="submit">Confirmar</button><br>
                    <a href="main.php">Cancelar Modificar</a>
                </div>
            </form>
        </section>
        </div>
    </main>
    <?php require_once "footer.php" ?>