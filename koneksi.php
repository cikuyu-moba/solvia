<?php
$host = "localhost";
$username = "root";      
$pass = "";              
$db = "solvia";          

$conn = new mysqli($host, $username, $pass, $db);

// Cek koneksi
if ($conn->connect_error) {
    die("Koneksi gagal: " . $conn->connect_error);
}
?>
