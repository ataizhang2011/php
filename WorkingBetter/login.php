<?php
session_start();
require_once 'conexion.php';

if ($_SERVER['REQUEST_METHOD'] === "POST") {

    $errores = [];

    // SANEADO DE LOS DATOS RECIBIDOS

    $user_raw = mb_strtolower(trim($_POST['user']), 'UTF-8');
    $user_saneado = htmlspecialchars(strip_tags($user_raw), ENT_QUOTES, "UTF-8");

    $pass_raw = $_POST['pass'];
    $pass_saneada = $pass_raw;

    // VALIDACIÓN 
    $patronalias = '/^[\p{L}]+$/u';
    $patronpass = '/^[= \p{L}0-9]+$/u';

    if (empty($user_saneado) || !preg_match($patronalias, $user_saneado)) {
        $errores[] = "El alia de usuario no es válido. Solo se permiten letras";
    };

    if (empty($pass_saneada) || !preg_match($patronpass, $pass_saneada)) {
        $errores[] = "La contraseña tendrá 8 caracteres como mínimo y 10 como máximo. Sólo puede contener letras, dígitos,espacios y el símbolo =";
    };

    if (count($errores) > 0) {
        header("Location: index_.php");
        exit();
    };

    $select_user = 'SELECT password_user FROM usuarios WHERE alias_usuario = :user';
    $respuesta_user = $pdo->prepare($select_user);
    $respuesta_user->execute([
        ':user' => $user_saneado
    ]);
    $resultado_user = $respuesta_user->fetch();

    $password_BD = $resultado_user['password_user'];

    $ok_password = password_verify($pass_saneada, $password_BD);

    if (!$ok_password) {
        $_SESSION['error_login'] = 'Error en el usuario o la contraseña';
        header('Location: index_.php');
        exit();
    }
    $_SESSION['alias'] = $_POST['user'];

    // Obtener ruta de img de este usuario
    $select_img_ruta = 'SELECT img_ruta FROM usuarios WHERE alias_usuario = :user';
    $respuesta_img_ruta = $pdo->prepare($select_img_ruta);
    $respuesta_img_ruta->execute([
        ':user' => $user_saneado
    ]);
    $resultado_img_ruta = $respuesta_img_ruta->fetch();

    // print_r($resultado_img_ruta);

    $_SESSION['img_ruta'] = $resultado_img_ruta['img_ruta'];

    header('Location: main.php');
    exit();
}
