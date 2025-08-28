<?php
session_start();

// ✅ Batasi akses hanya untuk qa_audit_development
if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'qa_audit_development') {
    header("Location: login.php");
    exit;
}

require "koneksi.php";

$error = "";

// Jalankan hanya jika method POST
if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $full_name = $_POST["full_name"];
    $username = $_POST["username"];
    $email = strtolower(trim($_POST["email"]));
    $password = $_POST["password"];
    $confirm_password = $_POST["confirm_password"];
    $role = $_POST["role"];
    $unit_name = $_POST["unit_name"];

    // Validasi umum
    if (empty($full_name) || empty($username) || empty($email) || empty($password) || empty($role)) {
        $error = "Field wajib tidak boleh kosong!";
    } elseif (!in_array($role, ['kadep_audit', 'qa_audit_development']) && empty($unit_name)) {
        $error = "Unit kerja harus diisi untuk role tersebut!";
    } elseif ($password !== $confirm_password) {
        $error = "Password dan konfirmasi password tidak cocok!";
    } else {
        if (in_array($role, ['kadep_audit', 'qa_audit_development'])) {
            $unit_name = null;
        }

        // Cek apakah email sudah digunakan
        $cek_email = $conn->prepare("SELECT email FROM solvia_users WHERE email = ?");
        $cek_email->bind_param("s", $email);
        $cek_email->execute();
        $cek_result = $cek_email->get_result();

        if ($cek_result->num_rows > 0) {
            $error = "Email sudah terdaftar! Silakan login.";
        } else {
            // Hash password dan simpan
            $hashed_password = password_hash($password, PASSWORD_DEFAULT);
            $query_sql = "INSERT INTO solvia_users (full_name, username, email, password_hash, role, unit_name)
                          VALUES (?, ?, ?, ?, ?, ?)";
            $stmt = $conn->prepare($query_sql);

            if ($stmt) {
                $stmt->bind_param("ssssss", $full_name, $username, $email, $hashed_password, $role, $unit_name);
                if ($stmt->execute()) {
                    header("Location: login.php?success=1");
                    exit;
                } else {
                    $error = "Pendaftaran gagal: " . $stmt->error;
                }
            } else {
                $error = "Query gagal dipersiapkan: " . $conn->error;
            }
        }
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sign Up - Solvia</title>
    <link rel="stylesheet" href="signup.css" />
</head>
<body>

<img src="Semen_Tonasa_logo.png" class="logo-left" alt="Logo PT Semen Tonasa">
<img src="SIG_Logo.svg" class="logo-right" alt="Logo SIG">

<div class="container">
    <div class="left">
        <img src="logo solvia.png" class="logo-solvia" alt="Solvia">
    </div>
    <div class="right">
        <h2>SIGN UP</h2>

        <!-- Pesan Error -->
        <?php if (!empty($error)): ?>
            <div style="color: red; margin-bottom: 10px;"><?= htmlspecialchars($error) ?></div>
        <?php endif; ?>

        <form action="signup.php" method="post" onsubmit="return validateForm()">
            <div class="input-group">
                <input type="text" name="full_name" placeholder="Nama Lengkap" required>
            </div>
            <div class="input-group">
                <input type="text" name="username" placeholder="Username" required>
            </div>
            <div class="input-group">
                <input type="email" name="email" placeholder="Email" required>
            </div>
            <div class="input-group">
                <input type="password" name="password" placeholder="Password" required>
            </div>
            <div class="input-group">
                <input type="password" name="confirm_password" placeholder="Konfirmasi Password" required>
            </div>
            <div class="input-group">
                <select name="role" id="role" required onchange="toggleUnitField()">
                    <option value="">-- Pilih Role --</option>
                    <option value="kadep_audit">Kadep Audit</option>
                    <option value="qa_audit_development">QA & Audit Development</option>
                    <option value="ka_unit">Ka Unit</option>
                    <option value="auditor">Auditor</option>
                </select>
            </div>
            <div class="input-group">
                <select name="unit_name" id="unit_name">
                    <option value="">-- Pilih Unit Kerja --</option>
                    <option value="Akuntansi & Keuangan">Akuntansi & Keuangan</option>
                    <option value="Komersial & Tata Kelola">Komersial & Tata Kelola</option>
                    <option value="Sistem Manajemen & Lingkungan">Sistem Manajemen & Lingkungan</option>
                    <option value="Teknik & Operasi">Teknik & Operasi</option>
                </select>
            </div>
            <button type="submit" class="signup-btn">SIGN UP</button>
        </form>

        <div class="login-link">
            Sudah punya akun? <a href="login.php">Login</a>
        </div>
    </div>
</div>

<script>
    function validateForm() {
        var password = document.getElementsByName('password')[0].value;
        var confirmPassword = document.getElementsByName('confirm_password')[0].value;
        var role = document.getElementById('role').value;
        var unit = document.getElementById('unit_name').value;

        if (password !== confirmPassword) {
            alert("Password dan Konfirmasi Password tidak sama!");
            return false;
        }

        if (role !== "kadep_audit" && role !== "qa_audit_development" && unit === "") {
            alert("Silakan pilih unit kerja.");
            return false;
        }

        return true;
    }

    function toggleUnitField() {
        var role = document.getElementById('role').value;
        var unitSelect = document.getElementById('unit_name');

        if (role === "kadep_audit" || role === "qa_audit_development") {
            unitSelect.disabled = true;
            unitSelect.value = "";
        } else {
            unitSelect.disabled = false;
        }
    }

    window.onload = toggleUnitField;
</script>

</body>
</html>
