<?php
session_start();
require_once 'conexion.php';

$id = $_SESSION['id'];

// echo "<br>";
// echo "<pre>";
// print_r($_POST);
// echo "</pre>";
// echo "<br>";

if ($_SERVER['REQUEST_METHOD'] === "POST") {
    // Si registro.php detecta que se le ha enviado algo por POST ,entra aquí
    // SANEADO DE LOS DATOS RECIBIDOS
    $nombre_raw = trim($_POST['nombre']);
    $nombre_saneado = htmlspecialchars(strip_tags($nombre_raw), ENT_QUOTES, "UTF-8");

    $apellido_raw = trim($_POST['apellido']);
    $apellido_saneado = htmlspecialchars(strip_tags($apellido_raw), ENT_QUOTES, "UTF-8");

    $email_raw = trim($_POST['email']);
    $email_saneado = filter_var($email_raw, FILTER_SANITIZE_EMAIL);

    // $alias_raw = mb_strtolower(trim($_POST['alias']), 'UTF-8');
    $alias_saneado = $_SESSION['alias']; //  htmlspecialchars(strip_tags($alias_raw), ENT_QUOTES, "UTF-8");

    $password_raw = $_POST['password'];
    $password_saneada = $password_raw;

    // VALIDACIÓN 
    $patronalias = '/^[\p{L}]+$/u';
    $patronpass = '/^[= \p{L}0-9]+$/u';

    if (empty($alias_saneado) || !preg_match($patronalias, $alias_saneado)) {
        $_SESSION['mensaje'] = "El alia de usuario no es válido. Solo se permiten letras";
        header('location: modificar.php');
    }

    if (empty($password_saneada) || !preg_match($patronpass, $password_saneada)) {
        $_SESSION['mensaje'] = "La contraseña tendrá 8 caracteres como mínimo y 10 como máximo. Sólo puede contener letras, dígitos,espacios y el símbolo =";
        header('location: modificar.php');
    }

    // Encriptar la contraseña
    $password_encriptada = password_hash($password_saneada, PASSWORD_DEFAULT);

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
        echo "error de imagen";
        die("No se ha recibido ningún archivo.");
    }

    // Comprobar errores de subida
    if ($_FILES['imagen']['error'] !== UPLOAD_ERR_OK) {
        echo "Error al subir el archivo.";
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

    // update los datos a database
    try {
    // 1. Definir la query
        $update_datos = 'UPDATE usuarios SET nombre_usuario = :nombre, apellido_usuario = :apellido, email_usuario = :email, password_user = :password_usu,img_ruta = :img_ruta WHERE id_usuario = :id_user';
        // 2. Preparar la respuesta
        $respuesta_update = $pdo->prepare($update_datos);
        // 3. Realizar la petición
        $respuesta_update->execute([
            ':nombre' => $nombre_saneado,
            ':apellido' => $apellido_saneado,
            ':email' => $email_saneado,
            // ':alias' =>  $alias_saneado,
            ':password_usu' => $password_encriptada,
            ':img_ruta' => $ruta,
            ':id_user' => $id
        ]);
        // 4. Recuperar los datos de la consulta
        // $resultado_update = $respuesta_update->fetch();
   
    } catch (PDOException $err) {
        echo "Error -> " . $err->getMessage();
    }
    $pdo = null;
    header('Location: main.php');
}
