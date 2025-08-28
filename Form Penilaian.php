<?php
session_start();
include 'koneksi.php';

// Gunakan array giat_audit langsung (ENUM list)
$giat_options = ['Audit 1', 'Audit 2', 'Audit 3', 'Audit 4', 'Audit 5', 'Audit 6'];

if (!isset($_SESSION['username']) || !isset($_SESSION['role'])) {
    die("Session tidak lengkap. Silakan login ulang.");
}

$username = $_SESSION['username'];
$role = $_SESSION['role'];
$unit_login = $_SESSION['unit_name'] ?? null;

function getNamaTabel($unit) {
    $unit = strtolower(trim($unit));
    return match ($unit) {
        'akuntansi & keuangan' => 'nilai_auditor_keuangan',
        'komersial & tata kelola' => 'nilai_auditor_komersial',
        'sistem manajemen & lingkungan' => 'nilai_auditor_manajemen',
        'teknik & operasi' => 'nilai_auditor_teknik',
        default => null
    };
}

$tabel_param = null;
$edit_data = [];
$tipe = '';

// Ambil data untuk edit jika ada
if (isset($_GET['edit'])) {
    $edit_id = (int)$_GET['edit'];

    if ($role === 'ka_unit' && $unit_login) {
        $tabel_param = getNamaTabel($unit_login);
        if ($tabel_param) {
            $res = mysqli_query($conn, "SELECT * FROM $tabel_param WHERE id='$edit_id'");
            if (mysqli_num_rows($res) > 0) {
                $edit_data = mysqli_fetch_assoc($res);
                $tipe = 'auditor';
            }
        }
    } elseif ($role === 'qa_audit_development') {
        $cek_tabel = [
            'nilai_auditor_keuangan_qa',
            'nilai_auditor_komersial_qa',
            'nilai_auditor_manajemen_qa',
            'nilai_auditor_teknik_qa'
        ];
        foreach ($cek_tabel as $tbl) {
            $q = mysqli_query($conn, "SELECT * FROM $tbl WHERE id='$edit_id'");
            if (mysqli_num_rows($q) > 0) {
                $tabel_param = $tbl;
                $edit_data = mysqli_fetch_assoc($q);
                $tipe = 'qa';
                break;
            }
        }
    }
}

// Simpan data (insert/update)
if (isset($_POST['simpan'])) {
    $nilai = (float)$_POST['nilai'];
    $skor = 100;
    $bobot = (int)($skor * ($nilai / 100));
    $edit_id = $_POST['id'] ?? null;

    if ($role === 'ka_unit') {
        $nama = mysqli_real_escape_string($conn, $_POST['nama_auditor']);
        $aspek = mysqli_real_escape_string($conn, $_POST['aspek_penilaian']);
        $poin = mysqli_real_escape_string($conn, $_POST['poin_penilaian']);
        $giat_audit = mysqli_real_escape_string($conn, $_POST['giat_audit']);
        $unit = $unit_login;
        $role_penilai = $role;
        $tabel_auditor = getNamaTabel($unit);
        $tabel_qa = $tabel_auditor . "_qa";

        if (!$tabel_auditor || !$tabel_qa) die("Tabel tidak ditemukan untuk unit: $unit");

        if ($edit_id) {
            mysqli_query($conn, "UPDATE $tabel_auditor SET 
                nama='$nama', aspek='$aspek', poin='$poin', skor='$skor', 
                bobot='$bobot', nilai='$nilai', unit_name='$unit', role_penilai='$role_penilai', giat_audit='$giat_audit'
                WHERE id='$edit_id'") or die("Gagal update auditor: " . mysqli_error($conn));

            mysqli_query($conn, "UPDATE $tabel_qa SET 
                nama='$nama', aspek='$aspek', poin='$poin', skor='$skor',
                bobot=NULL, nilai=NULL, unit_name='$unit', role_penilai='$role_penilai', giat_audit='$giat_audit'
                WHERE id='$edit_id'") or die("Gagal update QA kosongkan nilai: " . mysqli_error($conn));
        } else {
            mysqli_query($conn, "INSERT INTO $tabel_auditor 
                (nama, aspek, poin, skor, bobot, nilai, unit_name, role_penilai, giat_audit)
                VALUES ('$nama', '$aspek', '$poin', '$skor', '$bobot', '$nilai', '$unit', '$role_penilai', '$giat_audit')") 
                or die("Gagal insert auditor: " . mysqli_error($conn));

            $last_id = mysqli_insert_id($conn);

            mysqli_query($conn, "REPLACE INTO $tabel_qa 
                (id, nama, aspek, poin, skor, unit_name, role_penilai, giat_audit)
                VALUES ('$last_id', '$nama', '$aspek', '$poin', '$skor', '$unit', '$role_penilai', '$giat_audit')")
                or die("Gagal insert/update QA kosongkan nilai: " . mysqli_error($conn));
        }

    } elseif ($role === 'qa_audit_development' && $edit_id && $tabel_param) {
        mysqli_query($conn, "UPDATE $tabel_param SET nilai='$nilai', bobot='$bobot' WHERE id='$edit_id'")
            or die("Gagal update nilai QA: " . mysqli_error($conn));
    }

    header("Location: penilaianKinerja.php");
    exit;
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Form Penilaian Kinerja</title>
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
  <button class="btn-kembali" onclick="window.location.href='penilaianKinerja.php'">Kembali</button>
</header>

<div class="form-container">
  <h1>Form Penilaian Kinerja</h1>
  <form method="POST">
    <input type="hidden" name="id" value="<?= $edit_data['id'] ?? '' ?>">
    <input type="hidden" name="tabel_param" value="<?= $tabel_param ?>">

    <input type="text" name="nama_auditor" placeholder="Nama" required
      value="<?= htmlspecialchars($edit_data['nama'] ?? '') ?>"
      <?= ($tipe === 'qa' && $role === 'qa_audit_development') ? 'readonly' : '' ?> />

    <select name="giat_audit" required>
      <option value="">Pilih Giat Audit</option>
      <?php foreach ($giat_options as $giat): ?>
        <option value="<?= htmlspecialchars($giat) ?>"
          <?= (isset($edit_data['giat_audit']) && $edit_data['giat_audit'] === $giat) ? 'selected' : '' ?>>
          <?= htmlspecialchars($giat) ?>
        </option>
      <?php endforeach; ?>
    </select>

    <select name="aspek_penilaian" id="aspek" required onchange="updatePoin()" 
      <?= ($tipe === 'qa' && $role === 'qa_audit_development') ? 'disabled' : '' ?>>
      <option value="">Aspek Penilaian</option>
      <option value="1. Kepatuhan Terhadap Metodologi dan Standar Audit">1. Kepatuhan Terhadap Metodologi dan Standar Audit</option>
      <option value="2. Monitoring Penyelesaian Audit (Ketepatan Waktu)">2. Monitoring Penyelesaian Audit (Ketepatan Waktu)</option>
      <option value="3. Kualitas Temuan dan Rekomendasi Audit">3. Kualitas Temuan dan Rekomendasi Audit</option>
      <option value="4. Respons Terhadap Umpan Balik Auditee">4. Respons Terhadap Umpan Balik Auditee</option>
      <option value="5. Kolaborasi Tim">5. Kolaborasi Tim</option>
    </select>

    <select name="poin_penilaian" id="poin" required 
      <?= ($tipe === 'qa' && $role === 'qa_audit_development') ? 'disabled' : '' ?>>
      <option value="">Poin Penilaian</option>
    </select>

    <input type="number" name="skor" placeholder="Skor" value="100" readonly />
    <input type="number" name="nilai" placeholder="Nilai (%)" min="0" max="100" required
      value="<?= htmlspecialchars($edit_data['nilai'] ?? '') ?>" oninput="hitungBobot()" />
    <input type="number" name="bobot" placeholder="Bobot (otomatis)" readonly
      value="<?= htmlspecialchars($edit_data['bobot'] ?? '') ?>" />
    <button type="submit" name="simpan" class="submit-button">Simpan</button>
  </form>
</div>

<script>
const poinData = {
  "1. Kepatuhan Terhadap Metodologi dan Standar Audit": [
    "Review Dokumentasi", "Observasi Langsung"
  ],
  "2. Monitoring Penyelesaian Audit (Ketepatan Waktu)": [
    "Opening Meeting", "Review IC", "KKA" , "Review KKA", "Draft LHAP", "Klarifikasi Hasil Audit", "LHAF"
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
      opt.value = p; opt.textContent = p;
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
  <?php if (!empty($edit_data)): ?>
    document.getElementById("aspek").value = "<?= $edit_data['aspek'] ?? '' ?>";
    updatePoin();
    document.getElementById("poin").value = "<?= $edit_data['poin'] ?? '' ?>";
  <?php endif; ?>
  hitungBobot();
};
</script>
</body>
</html>
