<?php

// tarea 1 Crear la conexión a la base de datos 'world' para ese usuario.

$ip = 'localhost';
$db = 'World';
$port = '3307';
$user = 'world';
$pass = '1234';
$charset = 'utf8mb4';

$dsn = "mysql:host=$ip;dbname=$db;port=$port;charset=$charset";

$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false
];

try {
    $pdo = new PDO($dsn,$user,$pass,$options);
    // echo "Connection ok";
}catch(PDOException $e){
    echo "Error: ".$e->getMessage();
}

