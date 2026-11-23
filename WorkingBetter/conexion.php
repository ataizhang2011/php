<?php


// MYSQL_ADDON_URI=mysql://uzu9krz25uixy7pc:TkivFkTfixHq6sN15Taw@bv5jnpyhko3wyajwlfhn-mysql.services.clever-cloud.com:3306/bv5jnpyhko3wyajwlfhn
// $server_name = 'bv5jnpyhko3wyajwlfhn-mysql.services.clever-cloud.com';
// $server_name = 'bv5jnpyhko3wyajwlfhn-mysql.services.clever-cloud.com';
// $database = 'bv5jnpyhko3wyajwlfhn';
// $port = '3306';
// $charset = 'utf8mb4';
// $user = 'uzu9krz25uixy7pc';
// $pass = 'TkivFkTfixHq6sN15Taw';

$server_name = '127.0.0.1';
$server_name = 'localhost';
$database = 'organizador_chao';
$port = '3307';
$charset = 'utf8mb4';
$user = 'organizador_admin';
$pass = 'admin12345';

$dsn = "mysql:host=$server_name;port=$port;dbname=$database;charset=$charset;";

$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, // activa el modo de errores
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC, // devolver arrays asociativos
    PDO::ATTR_EMULATE_PREPARES => false
];

try {

    $pdo = new PDO ($dsn, $user, $pass, $options);

    // echo "Conexión establecida";
    // foreach( $pdo -> query('SELECT * FROM usuarios;') as $fila) {
    //     echo $fila['nombre_usuario'].'<br>';
    // }
    // echo "FIN.";
} catch (PDOException $err) {
    echo "Error en la conexión: ".$err->getMessage();
}