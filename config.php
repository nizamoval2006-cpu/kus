<?php
// config.php
header('Content-Type: application/json; charset=utf-8');

$host = 'localhost';
$dbname = 'org_requisites';
$username = 'root';  // Стандартный пользователь OpenServer
$password = '';      // Пароль по умолчанию для OpenServer

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
} catch(PDOException $e) {
    die(json_encode(['error' => 'Ошибка подключения к БД: ' . $e->getMessage()]));
}
?>