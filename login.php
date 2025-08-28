<?php
session_start();
require "koneksi.php";

$error = "";

// Jika user sudah login, langsung ke dashboard
if (isset($_SESSION['user_id'])) {
    header("Location: Dashboard.php");
    exit;
}

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $email = strtolower(trim($_POST["email"]));
    $email = preg_replace('/\s+/', '', $email); // Hapus spasi tersembunyi
    $password = $_POST['password'];

    $query = "SELECT * FROM solvia_users WHERE email = ?";
    $stmt = $conn->prepare($query);
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows === 1) {
        $user = $result->fetch_assoc();

        if (password_verify($password, $user['password_hash'])) {
            // ✅ Simpan session lengkap
            $_SESSION['user_id'] = $user['user_id'];
            $_SESSION['full_name'] = $user['full_name'];
            $_SESSION['username'] = $user['username'];
            $_SESSION['role'] = $user['role'];
            $_SESSION['unit_name'] = $user['unit_name']; // ✅ FIXED: ambil dari $user

            header("Location: Dashboard.php");
            exit;
        } else {
            $error = "Password salah!";
        }
    } else {
        $error = "Email belum terdaftar. Silakan daftar terlebih dahulu.";
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Solvia</title>
    <link rel="stylesheet" href="Login.css"> 
</head>
<body>

    <img src="Semen_Tonasa_logo.png" class="logo-left" alt="Logo PT Semen Tonasa">
    <img src="SIG_Logo.svg" class="logo-right" alt="Logo SIG">

    <div class="container">
        <div class="left">
            <img src="logo solvia.png" class="logo-solvia" alt="Solvia">
        </div>

        <div class="right">
            <h2>LOGIN</h2>

            <!-- Tampilkan pesan error jika ada -->
            <?php if (!empty($error)): ?>
                <div style="color: red; margin-bottom: 10px;"><?= htmlspecialchars($error) ?></div>
            <?php endif; ?>

            <!-- FORM DIMULAI DI SINI -->
            <form action="login.php" method="post" autocomplete="off">
                
                <!-- Field tersembunyi untuk mencegah autofill -->
                <input type="text" name="fakeuser" style="display:none">
                <input type="password" name="fakepass" style="display:none">

                <div class="input-group">
                    <input type="email" placeholder="Email" name="email" autocomplete="off" required>
                </div>
                <div class="input-group">
                    <input type="password" placeholder="Password" name="password" autocomplete="new-password" required>
                </div>
                <button type="submit" class="login-btn">LOGIN</button>
            </form>

        </div>
    </div>

</body>
</html>
