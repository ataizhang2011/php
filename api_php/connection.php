<?php

$ip = 'localhost';
$db = 'api_escuela';
$port = '3307';
$user = 'api_escuela';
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

