<?php
session_start();
include 'koneksi.php';

// Hanya izinkan role tertentu
if (!isset($_SESSION['user_id']) || !in_array($_SESSION['role'], ['qa_audit_development', 'kadep_audit'])) {
    header("Location: login.php");
    exit;
}

$edit_id = $_GET['edit'] ?? null;
$edit_data = null;

if ($edit_id) {
    $result = mysqli_query($conn, "SELECT * FROM nilai_ka_unit WHERE id = '$edit_id'");
    if (mysqli_num_rows($result) > 0) {
        $edit_data = mysqli_fetch_assoc($result);
    }
}

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $nama       = mysqli_real_escape_string($conn, $_POST['nama']);
    $giat_audit = mysqli_real_escape_string($conn, $_POST['giat_audit']);
    $bidang     = mysqli_real_escape_string($conn, $_POST['bidang']);
    $aspek      = mysqli_real_escape_string($conn, $_POST['aspek']);
    $poin       = mysqli_real_escape_string($conn, $_POST['poin']);
    $skor       = 100;
    $nilai      = (float) $_POST['nilai'];
    $bobot      = (int) ($skor * ($nilai / 100));
    $role_penilai = $_SESSION['role'];

    if (isset($_POST['edit_id'])) {
        $id = $_POST['edit_id'];
        $query = "UPDATE nilai_ka_unit 
                  SET nama='$nama', giat_audit='$giat_audit', bidang='$bidang', aspek='$aspek', poin='$poin', skor='$skor', nilai='$nilai', bobot='$bobot', role_penilai='$role_penilai'
                  WHERE id='$id'";
    } else {
        $query = "INSERT INTO nilai_ka_unit (nama, giat_audit, bidang, aspek, poin, skor, nilai, bobot, role_penilai) 
                  VALUES ('$nama', '$giat_audit', '$bidang', '$aspek', '$poin', '$skor', '$nilai', '$bobot', '$role_penilai')";
    }

    if (mysqli_query($conn, $query)) {
        header("Location: penilaianKinerjaKA_Unit.php");
        exit;
    } else {
        echo "Error: " . mysqli_error($conn);
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Form Penilaian KA Unit</title>
  <style>
    * { box-sizing: border-box; }
    body {
      margin: 0; padding: 0; font-family: Arial, sans-serif;
      background: linear-gradient(to bottom right, rgba(30,30,31,0.85), rgba(108,111,114,0.85)),
                  url('https://jurnalpost.com/wp-content/uploads/2023/11/Kantor-Semen-Tonasa.webp') no-repeat center center fixed;
      background-size: cover; min-height: 100vh;
      display: flex; justify-content: center; align-items: flex-start; padding-top: 100px;
    }
    .top-header {
      position: fixed; top: 0; left: 0; width: 100%;
      padding: 15px 20px; background: #8ad3f5;
      display: flex; justify-content: space-between; align-items: center;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1); z-index: 1000; height: 70px;
    }
    .logo-container { display: flex; align-items: center; gap: 10px; }
    .logo-img { width: 60px; height: 60px; object-fit: contain; }
    .btn-kembali {
      background: #f8f7f7; color: #000; border: none;
      padding: 8px 16px; border-radius: 8px; cursor: pointer; transition: 0.3s;
    }
    .btn-kembali:hover { background: #06666f; color: #fff; }
    .form-container {
      background: #8ad3f5; padding: 30px 40px; border-radius: 15px;
      width: 90%; max-width: 420px; text-align: center;
    }
    h1 { margin-bottom: 20px; color: #fff; }
    select, input[type="text"], input[type="number"] {
      width: 100%; padding: 10px; margin: 10px 0;
      border: none; border-radius: 8px;
      background: #e6f0ff; font-size: 16px;
    }
    .submit-button {
      background: #fff; color: #000;
      padding: 10px 20px; border: none;
      border-radius: 20px; font-size: 16px;
      margin-top: 15px; cursor: pointer; transition: 0.3s;
    }
    .submit-button:hover { background: #00c1fc; }
  </style>
</head>
<body>
<header class="top-header">
  <div class="logo-container">
    <img src="Logo Solvia.png" alt="Logo Solvia" class="logo-img">
  </div>
  <button class="btn-kembali" onclick="window.location.href='penilaianKinerjaKA_Unit.php'">Kembali</button>
</header>

<div class="form-container">
  <h1><?= $edit_data ? 'Edit Penilaian KA Unit' : 'Tambah Penilaian KA Unit' ?></h1>
  <form method="POST">
    <?php if ($edit_data): ?>
      <input type="hidden" name="edit_id" value="<?= $edit_data['id'] ?>">
    <?php endif; ?>

    <input type="text" name="nama" placeholder="Nama" required value="<?= htmlspecialchars($edit_data['nama'] ?? '') ?>">

    <!-- Dropdown Giat Audit -->
    <select name="giat_audit" required>
      <option value="">-- Pilih Giat Audit --</option>
      <?php
      for ($i = 1; $i <= 10; $i++) {
          $val = "Audit $i";
          $selected = ($edit_data['giat_audit'] ?? '') === $val ? 'selected' : '';
          echo "<option value='$val' $selected>$val</option>";
      }
      ?>
    </select>

    <?php
    $bidangOptions = [
      "Akuntansi & Keuangan",
      "Komersial & Tata Kelola",
      "Sistem Manajemen & Lingkungan",
      "Teknik & Operasi"
    ];
    ?>

    <select name="bidang" required>
    <option value="">-- Pilih Kategori Unit / Bidang --</option>
    <?php foreach ($bidangOptions as $option): ?>
    <option value="<?= $option ?>" <?= trim(strtolower($edit_data['bidang'] ?? '')) === strtolower($option) ? 'selected' : '' ?>><?= $option ?></option>
    <?php endforeach; ?>
    </select>

    <!-- Aspek sama dengan Form Penilaian -->
    <select name="aspek" id="aspek" required onchange="updatePoin()">
      <option value="">Aspek Penilaian</option>
      <option value="1. Kepatuhan Terhadap Metodologi dan Standar Audit" <?= ($edit_data['aspek'] ?? '') === '1. Kepatuhan Terhadap Metodologi dan Standar Audit' ? 'selected' : '' ?>>1. Kepatuhan Terhadap Metodologi dan Standar Audit</option>
      <option value="2. Monitoring Penyelesaian Audit (Ketepatan Waktu)" <?= ($edit_data['aspek'] ?? '') === '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)' ? 'selected' : '' ?>>2. Monitoring Penyelesaian Audit (Ketepatan Waktu)</option>
      <option value="3. Kualitas Temuan dan Rekomendasi Audit" <?= ($edit_data['aspek'] ?? '') === '3. Kualitas Temuan dan Rekomendasi Audit' ? 'selected' : '' ?>>3. Kualitas Temuan dan Rekomendasi Audit</option>
      <option value="4. Respons Terhadap Umpan Balik Auditee" <?= ($edit_data['aspek'] ?? '') === '4. Respons Terhadap Umpan Balik Auditee' ? 'selected' : '' ?>>4. Respons Terhadap Umpan Balik Auditee</option>
      <option value="5. Kolaborasi Tim" <?= ($edit_data['aspek'] ?? '') === '5. Kolaborasi Tim' ? 'selected' : '' ?>>5. Kolaborasi Tim</option>
    </select>

    <select name="poin" id="poin" required>
      <option value="">Poin Penilaian</option>
    </select>

    <input type="number" name="skor" placeholder="Skor" value="100" readonly />
    <input type="number" name="nilai" placeholder="Nilai (%)" min="0" max="100" required value="<?= isset($edit_data['nilai']) ? htmlspecialchars($edit_data['nilai']) : '' ?>" oninput="hitungBobot()" />
    <input type="number" name="bobot" placeholder="Bobot (otomatis)" readonly value="<?= isset($edit_data['bobot']) ? htmlspecialchars($edit_data['bobot']) : '' ?>" />

    <button type="submit" class="submit-button">Simpan</button>
  </form>
</div>

<script>
const poinData = {
  "1. Kepatuhan Terhadap Metodologi dan Standar Audit": [
    "Review Dokumentasi", "Observasi Langsung"
  ],
  "2. Monitoring Penyelesaian Audit (Ketepatan Waktu)": [
    "Opening Meeting", "Review IC", "KKA", "Review KKA", "Draft LHAP", "Klarifikasi Hasil Audit", "LHAF"
  ],
  "3. Kualitas Temuan dan Rekomendasi Audit": [
    "Efektivitas dan Efisiensi", "Pengendalian Internal", "Kepatuhan Terhadap Regulasi", "Breakthrough (Terobosan dan Inovasi)"
  ],
  "4. Respons Terhadap Umpan Balik Auditee": [
    "Hasil Penilaian Auditee/Stakeholder"
  ],
  "5. Kolaborasi Tim": [
    "Penilaian Atasan Langsung", "Penilaian Atasan Tidak Langsung"
  ]
};

function updatePoin() {
  const aspek = document.getElementById("aspek").value;
  const poin = document.getElementById("poin");
  poin.innerHTML = "<option value=''>Poin Penilaian</option>";
  if (poinData[aspek]) {
    poinData[aspek].forEach(p => {
      const opt = document.createElement("option");
      opt.value = p;
      opt.textContent = p;
      poin.appendChild(opt);
    });
  }
}

function hitungBobot() {
  const nilai = parseFloat(document.querySelector('input[name="nilai"]').value) || 0;
  const bobot = 100 * (nilai / 100);
  document.querySelector('input[name="bobot"]').value = Math.round(bobot);
}

window.onload = function() {
  <?php if ($edit_data): ?>
    document.getElementById("aspek").value = "<?= $edit_data['aspek'] ?>";
    updatePoin();
    document.getElementById("poin").value = "<?= $edit_data['poin'] ?>";
  <?php endif; ?>
  hitungBobot();
};
</script>
</body>
</html>
