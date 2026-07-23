<?php

$servername = "database-1.czu02eo2ohpy.ap-south-1.rds.amazonaws.com";
$username = "admin";
$password = "admin12345";
$database = "mit_media";

$conn = new mysqli($servername, $username, $password, $database);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// UTF8MB4 SUPPORT FOR EMOJIS
$conn->set_charset("utf8mb4");
mysqli_set_charset($conn, "utf8mb4");

// MYSQL SESSION
$conn->query("SET NAMES utf8mb4");
$conn->query("SET CHARACTER SET utf8mb4");
$conn->query("SET SESSION collation_connection = 'utf8mb4_unicode_ci'");

?>
