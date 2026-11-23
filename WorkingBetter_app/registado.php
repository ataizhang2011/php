<?php
session_start();
require_once 'conexion.php';

if ($_SERVER['REQUEST_METHOD'] === "POST") {
    // Si registro.php detecta que se le ha enviado algo por POST ,entra aquí
    $_SESSION['error_registro'] = '';

    // SANEADO DE LOS DATOS RECIBIDOS
    $nombre_raw = trim($_POST['nombre']);
    $nombre_saneado = htmlspecialchars(strip_tags($nombre_raw), ENT_QUOTES, "UTF-8");

    $apellido_raw = trim($_POST['apellido']);
    $apellido_saneado = htmlspecialchars(strip_tags($apellido_raw), ENT_QUOTES, "UTF-8");

    $email_raw = trim($_POST['email']);
    $email_saneado = filter_var($email_raw, FILTER_SANITIZE_EMAIL);

    $alias_raw = mb_strtolower(trim($_POST['alias']), 'UTF-8');
    $alias_saneado = htmlspecialchars(strip_tags($alias_raw), ENT_QUOTES, "UTF-8");

    $password_raw = $_POST['password'];
    $password_saneada = $password_raw;

    $password2_raw = $_POST['password2'];
    $password2_saneada = $password2_raw;

    // VALIDACIÓN 
    $patronalias = '/^[\p{L}]+$/u';
    $patronpass = '/^[= \p{L}0-9]+$/u';

    if (empty($alias_saneado) || !preg_match($patronalias, $alias_saneado)) {
        $_SESSION['error_registro'] = "El alia de usuario no es válido. Solo se permiten letras";
    }

    if (empty($password_saneada) || !preg_match($patronpass, $password_saneada)) {
        $_SESSION['error_registro'] = "La contraseña tendrá 8 caracteres como mínimo y 10 como máximo. Sólo puede contener letras, dígitos,espacios y el símbolo =";
    }
    if ($password_saneada != $password2_saneada) {
        $_SESSION['error_registro'] = "Las contraseñas no son iguales";
    }

    if (!empty($_SESSION['error_registro'])) {
        header("Location: registro.php");
        exit();
    }

    // Encriptar la contraseña
    $password_encriptada = password_hash($password_saneada, PASSWORD_DEFAULT);

    // Array asociativo con los datos del formulario
    $nuevo_usuario = [
        "nombre" => $nombre_saneado,
        "apellido" => $apellido_saneado,
        "email" => $email_saneado,
        "alias" => $alias_saneado,
        "password" => $password_encriptada
    ];

    // 1. Definir la query
    $select_alias = 'SELECT alias_usuario FROM usuarios WHERE alias_usuario = :alias';
    // 2. Preparar la respuesta
    $respuesta = $pdo->prepare($select_alias);
    // 3. Realizar la petición
    $respuesta->execute([
        ':alias' => $nombre_saneado
    ]);
    // 4. Recuperar los datos de la consulta
    $resultado = $respuesta->fetch();

    // Si el usuario ya existe NO hacemos el insert
    if ($resultado) {
        $_SESSION['alias_existe'] = true;
        header('Location: registro.php');
        exit();
    } else {

        // subir la foto
        // Carpeta donde se guardarán las imágenes
        $directorio = "img_users/";

        // Extensiones permitidas
        $extensionesPermitidas = [
            'jpg',
            'jpeg',
            'png',
            'webp',
            'avif'
        ];

        // Comprobar que se ha enviado un archivo
        if (!isset($_FILES['imagen'])) {
            die("No se ha recibido ningún archivo.");
        }

        // Comprobar errores de subida
        if ($_FILES['imagen']['error'] !== UPLOAD_ERR_OK) {
            die("Error al subir el archivo.");
        }

        // Obtener extensión
        $extension = strtolower(pathinfo($_FILES['imagen']['name'], PATHINFO_EXTENSION));

        // Validar extensión
        if (!in_array($extension, $extensionesPermitidas)) {
            die("Formato no permitido.");
        }

        // Comprobar que realmente es una imagen
        $mime = mime_content_type($_FILES['imagen']['tmp_name']);

        $mimesPermitidos = [
            'image/jpeg',
            'image/png',
            'image/webp',
            'image/avif'
        ];

        if (!in_array($mime, $mimesPermitidos)) {
            die("El archivo no es una imagen válida.");
        }

        // Crear nombre único
        $nombre = uniqid("$alias_saneado" . "_") . "." . $extension;

        // Ruta final
        $carpeta = $directorio . $nombre;
        $ruta = $carpeta;  // $ruta = '../'.$carpeta;

        // Mover archivo
        if (move_uploaded_file($_FILES['imagen']['tmp_name'], $ruta)) {

            echo "Imagen subida correctamente.";
        } else {

            echo "No se pudo guardar la imagen.";
        }
    // Insert los datos a database
        try {
            // Si no está los insertamos
            // 1. Definir la query
            $insert_usuario = 'INSERT INTO usuarios(nombre_usuario,apellido_usuario,email_usuario,alias_usuario,password_user,img_ruta)VALUES
             (:nombre, :apellido, :email, :alias, :pass, :img_ruta);';
            // 2. Preparar la respuesta
            $respuesta = $pdo->prepare($insert_usuario);
            // 3. Realizar la petición
            $respuesta->execute([
                ':nombre' => $nombre_saneado,
                ':apellido' => $apellido_saneado,
                ':email' => $email_saneado,
                ':alias' => $alias_saneado,
                ':pass' => $password_encriptada,
                ':img_ruta' => $ruta
            ]);
        } catch (PDOException $err) {
            echo "Error -> " . $err->getMessage();
        }
    }

    $pdo = null;
    session_destroy();
    header('Location: index_.php');
}