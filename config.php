<?php
// Database configuration
$servername = "database-1.czu02eo2ohpy.ap-south-1.rds.amazonaws.com";
$username = "admin";
$password = "admin12345";
$database = "mit_media";


// Set PHP timezone to your local time
date_default_timezone_set('Asia/Kolkata'); // Change to your preferred timezone

// Create a connection
$conn = new mysqli($servername, $username, $password, $database);
$conn->set_charset("utf8mb4");


// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
} else {
    // Set MySQL session timezone (IST = +05:30)
    $conn->query("SET time_zone = '+05:30'");
}
?>
