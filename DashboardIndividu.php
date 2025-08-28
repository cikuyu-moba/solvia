<?php
session_start();
include 'koneksi.php';

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit;
}

// Ambil filter dari GET
$filter_tahun   = $_GET['tahun']      ?? '';
$filter_bulan   = $_GET['bulan']      ?? '';
$filter_unit    = $_GET['unit_name']  ?? '';
$filter_auditor = $_GET['auditor']    ?? '';
$filter_giat    = $_GET['giat_audit'] ?? '';

// Gabungkan semua tabel penilaian (tambahkan giat_audit)
$unionQuery = "
    SELECT nama, unit_name, giat_audit, aspek, poin, nilai, created_at, 'ka_unit' as role_penilai FROM nilai_auditor_keuangan WHERE deleted_at IS NULL
    UNION ALL
    SELECT nama, unit_name, giat_audit, aspek, poin, nilai, created_at, 'qa' FROM nilai_auditor_keuangan_qa WHERE deleted_at IS NULL
    UNION ALL
    SELECT nama, unit_name, giat_audit, aspek, poin, nilai, created_at, 'ka_unit' FROM nilai_auditor_komersial WHERE deleted_at IS NULL
    UNION ALL
    SELECT nama, unit_name, giat_audit, aspek, poin, nilai, created_at, 'qa' FROM nilai_auditor_komersial_qa WHERE deleted_at IS NULL
    UNION ALL
    SELECT nama, unit_name, giat_audit, aspek, poin, nilai, created_at, 'ka_unit' FROM nilai_auditor_manajemen WHERE deleted_at IS NULL
    UNION ALL
    SELECT nama, unit_name, giat_audit, aspek, poin, nilai, created_at, 'qa' FROM nilai_auditor_manajemen_qa WHERE deleted_at IS NULL
    UNION ALL
    SELECT nama, unit_name, giat_audit, aspek, poin, nilai, created_at, 'ka_unit' FROM nilai_auditor_teknik WHERE deleted_at IS NULL
    UNION ALL
    SELECT nama, unit_name, giat_audit, aspek, poin, nilai, created_at, 'qa' FROM nilai_auditor_teknik_qa WHERE deleted_at IS NULL
";

// Ambil daftar auditor + KA Unit
$auditor_list = [];
$auditor_query = mysqli_query($conn, "
  SELECT DISTINCT TRIM(nama) AS nama
  FROM (
    $unionQuery
  ) AS gabungan
  " . ($filter_unit != '' ? "WHERE TRIM(unit_name) = TRIM('$filter_unit')" : "") . "
  ORDER BY nama ASC
");

while ($row = mysqli_fetch_assoc($auditor_query)) {
  $auditor_list[] = $row['nama'];
}

// Buat WHERE kondisi untuk filter
// Filter untuk auditor (unit_name)
$where_auditor = [];
if ($filter_tahun != '') {
    $where_auditor[] = "YEAR(created_at) = '$filter_tahun'";
}
if ($filter_bulan != '') {
    $where_auditor[] = "MONTH(created_at) = '$filter_bulan'";
}
if ($filter_unit != '') {
    $where_auditor[] = "unit_name = '$filter_unit'";
}
if ($filter_auditor != '') {
    $where_auditor[] = "nama = '$filter_auditor'";
}
if ($filter_giat != '') {
    $where_auditor[] = "giat_audit = '$filter_giat'";
}
$where_sql_auditor = count($where_auditor) ? 'WHERE ' . implode(' AND ', $where_auditor) : '';

// Filter untuk ka_unit (bidang)
$where_kaunit = [];
if ($filter_tahun != '') {
    $where_kaunit[] = "YEAR(created_at) = '$filter_tahun'";
}
if ($filter_bulan != '') {
    $where_kaunit[] = "MONTH(created_at) = '$filter_bulan'";
}
if ($filter_unit != '') {
    $where_kaunit[] = "bidang = '$filter_unit'";
}
if ($filter_auditor != '') {
    $where_kaunit[] = "nama = '$filter_auditor'";
}
if ($filter_giat != '') {
    $where_kaunit[] = "giat_audit = '$filter_giat'";
}
$where_sql_kaunit = count($where_kaunit) ? 'WHERE ' . implode(' AND ', $where_kaunit) : '';


// Data unik untuk filter
$tahun_list = mysqli_query($conn, "
    SELECT DISTINCT YEAR(created_at) AS tahun
    FROM (
        $unionQuery
    ) AS gabungan
    ORDER BY tahun DESC
");

$bulan_list = mysqli_query($conn, "
    SELECT DISTINCT MONTH(created_at) AS bulan
    FROM (
        $unionQuery
    ) AS gabungan
    ORDER BY bulan ASC
");

$unit_list = mysqli_query($conn, "
    SELECT DISTINCT unit_name
    FROM (
        $unionQuery
        UNION ALL
        SELECT nama, bidang AS unit_name, giat_audit, aspek, poin, nilai, NOW() AS created_at, 'ka_unit' AS role_penilai
        FROM nilai_ka_unit
    ) AS gabungan
    ORDER BY unit_name ASC
");

$giat_list = mysqli_query($conn, "
    SELECT DISTINCT giat_audit
    FROM (
        $unionQuery
    ) AS gabungan
    ORDER BY giat_audit ASC
");

// ====================
// LOGIKA PERHITUNGAN
// ====================

// Bobot aspek
$bobot_aspek = [
    '1. Kepatuhan Terhadap Metodologi dan Standar Audit' => 30,
    '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)' => 25,
    '3. Kualitas Temuan dan Rekomendasi Audit' => 25,
    '4. Respons Terhadap Umpan Balik Auditee' => 10,
    '5. Kolaborasi Tim' => 10,
];

// --- Query Auditor ---
$nilai_auditor = []; // inisialisasi array kosong

$q_auditor = mysqli_query($conn, "
    SELECT unit_name, giat_audit, aspek, poin,
           AVG(nilai) AS avg_nilai, role_penilai
    FROM (
        $unionQuery
    ) AS gabungan
    $where_sql_auditor
    GROUP BY unit_name, giat_audit, aspek, poin, role_penilai
");

// --- Ambil data KA Unit ---
$q_kaunit = mysqli_query($conn, "
    SELECT bidang AS unit_name, giat_audit, aspek, poin,
           AVG(nilai) AS avg_kaunit
    FROM nilai_ka_unit
    $where_sql_kaunit
    GROUP BY bidang, giat_audit, aspek, poin
");

$nilai_kaunit = [];
while ($row = mysqli_fetch_assoc($q_kaunit)) {
    $key = strtolower(trim($row['unit_name']));
    $giat = $row['giat_audit'];
    $aspek = $row['aspek'];
    $poin = $row['poin'];
    $nilai_kaunit[$key][$giat][$aspek][$poin] = $row['avg_kaunit'];
}

// --- Hitung skor akhir ---
$hasil_per_unit = [];
foreach ($nilai_auditor as $unit => $giat_data) {
    foreach ($giat_data as $giat => $aspek_data) {
        foreach ($aspek_data as $aspek => $poin_data) {
            $bobot = $bobot_aspek[$aspek] ?? 0;

            foreach ($poin_data as $poin => $role_nilai) {
                if (isset($role_nilai['ka_unit']) && isset($role_nilai['qa'])) {
                    $avg_auditor = ($role_nilai['ka_unit'] + $role_nilai['qa']) / 2;
                } else {
                    $avg_auditor = array_sum($role_nilai) / count($role_nilai);
                }

                $hasil_per_unit[$unit][$giat]['auditor'][$aspek] =
                    ($hasil_per_unit[$unit][$giat]['auditor'][$aspek] ?? 0) + ($avg_auditor * ($bobot/100));
            }
        }
    }
}

// Tambahkan skor KA Unit
foreach ($nilai_kaunit as $unit => $giat_data) {
    foreach ($giat_data as $giat => $aspek_data) {
        foreach ($aspek_data as $aspek => $poin_data) {
            $bobot = $bobot_aspek[$aspek] ?? 0;
            foreach ($poin_data as $poin => $nilai) {
                $hasil_per_unit[$unit][$giat]['kaunit'][$aspek] =
                    ($hasil_per_unit[$unit][$giat]['kaunit'][$aspek] ?? 0) + ($nilai * ($bobot/100));
            }
        }
    }
}

// Kumpulkan semua giat_audit yang ada baik dari auditor maupun kaunit
$all_giat = [];

// dari auditor
if ($q_auditor && mysqli_num_rows($q_auditor) > 0) {
    mysqli_data_seek($q_auditor, 0);
    while ($row = mysqli_fetch_assoc($q_auditor)) {
        $all_giat[] = $row['giat_audit'];
    }
}

// dari kaunit
$q_all_giat_kaunit = mysqli_query($conn, "SELECT DISTINCT giat_audit FROM nilai_ka_unit");
while ($row = mysqli_fetch_assoc($q_all_giat_kaunit)) {
    $all_giat[] = $row['giat_audit'];
}

// buang duplikat
$all_giat = array_unique($all_giat);

// ====================
// HITUNG TOTAL UNTUK TABEL
// ====================
$unit_scores = [];
$hasil_aspek = [];
$hasil_giat  = [];

foreach ($hasil_per_unit as $unit => $giat_data) {
    foreach ($giat_data as $giat => $role_data) {
        $total_unit_giat = 0;

        foreach ($role_data as $role => $aspek_data) {
            foreach ($aspek_data as $aspek => $nilai) {
                $total_unit_giat += $nilai;
                $hasil_aspek[$aspek] = ($hasil_aspek[$aspek] ?? 0) + $nilai;
            }
        }

        $hasil_giat[$giat] = ($hasil_giat[$giat] ?? 0) + $total_unit_giat;
        $unit_scores[$unit] = ($unit_scores[$unit] ?? 0) + $total_unit_giat;
    }
}

// Mapping aspek panjang
$aspek_nama_panjang = [
    '1. Kepatuhan Terhadap Metodologi dan Standar Audit' => '1. Kepatuhan Terhadap Metodologi dan Standar Audit',
    '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)' => '2. Monitoring Penyelesaian Audit (Ketepatan Waktu)',
    '3. Kualitas Temuan dan Rekomendasi Audit' => '3. Kualitas Temuan dan Rekomendasi Audit',
    '4. Respons Terhadap Umpan Balik Auditee' => '4. Respons Terhadap Umpan Balik Auditee',
    '5. Kolaborasi Tim' => '5. Kolaborasi Tim'
];

$nama_bulan = [
    1=>'Januari', 2=>'Februari', 3=>'Maret', 4=>'April',
    5=>'Mei', 6=>'Juni', 7=>'Juli', 8=>'Agustus',
    9=>'September', 10=>'Oktober', 11=>'November', 12=>'Desember'
];
?>



<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <title>Dashboard Individu</title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; 
      margin: 0; 
      padding: 0; 
      background: linear-gradient(to right, #e3f2fd, #fce4ec); }
    header { 
      background-color: #90c6f4ff; 
      color: white; 
      padding: 15px 20px; 
      display: flex; 
      justify-content: space-between; 
      align-items: center; }
    header h1 { 
      font-size: 20px; 
      margin: 0; }
    .logo { 
      height: 60px; 
      width: auto; 
      border-radius: 6px; }
    .btn-kembali { 
      background-color: #2a4374; 
      color: white; 
      padding: 8px 16px; 
      border: none; 
      border-radius: 6px; 
      text-decoration: none; 
      font-weight: bold; 
    }
    .btn-kembali:hover { 
      background-color: #1c3057; }
    .container { 
      padding: 30px; }
    h2 { 
      color: #2a4374; 
      border-bottom: 2px solid #ccc; 
      padding-bottom: 5px; 
    }
    .dashboard-section { 
      margin-bottom: 30px; 
      background-color: #ffffffcc; 
      padding: 20px; 
      border-radius: 12px; 
      box-shadow: 0 4px 10px rgba(0,0,0,0.1); 
      backdrop-filter: blur(10px); }
    table { 
      width: 100%; 
      border-collapse: collapse; 
      margin-top: 10px; 
    }
    th, td { 
      padding: 10px 15px; 
      text-align: left; 
      border-bottom: 1px solid #ddd; }
    th { 
      background-color: #bbdefb; 
      color: #1e3d59; }
    tr:hover { 
      background-color: #e3f2fd; 
    }
    .filter-form { 
      margin-bottom: 20px; 
    }
    .filter-form select { 
      padding: 6px 10px; 
      margin-right: 10px; 
    }
    .filter-form button { 
      padding: 6px 16px; 
      background-color: #1e3d59; 
      color: white; 
      border: none; 
      border-radius: 4px; }
  </style>
</head>
<body>

<header>
  <div style="display: flex; align-items: center; gap: 10px;">
    <img src="logo solvia.png" class="logo" alt="Logo Solvia">
    <h1>Dashboard Individu</h1>
  </div>
  <a href="Dashboard.php" class="btn-kembali">Kembali</a>
</header>

<div class="container">

  <form method="GET" action="DashboardIndividu.php" class="filter-form" id="filterForm">
    <select name="tahun" onchange="this.form.submit()">
      <option value="">Tahun</option>
      <?php while ($row = mysqli_fetch_assoc($tahun_list)) {
        $selected = ($filter_tahun == $row['tahun']) ? 'selected' : '';
        echo "<option value='{$row['tahun']}' $selected>{$row['tahun']}</option>";
      } ?>
    </select>

    <select name="bulan" onchange="this.form.submit()">
      <option value="">Bulan</option>
      <?php mysqli_data_seek($bulan_list, 0); ?>
      <?php while ($row = mysqli_fetch_assoc($bulan_list)) {
        $val = $row['bulan'];
        $nama = $nama_bulan[$val];
        $selected = ($filter_bulan == $val) ? 'selected' : '';
        echo "<option value='$val' $selected>$nama</option>";
      } ?>
    </select>

    <select name="giat_audit" onchange="this.form.submit()">
    <option value="">Objek Audit</option>
    <?php mysqli_data_seek($giat_list, 0); // pastikan mulai dari awal ?>
    <?php while ($row = mysqli_fetch_assoc($giat_list)) {
        if (!empty($row['giat_audit'])) { // skip yang kosong
            $selected = ($filter_giat == $row['giat_audit']) ? 'selected' : '';
            echo "<option value='" . htmlspecialchars($row['giat_audit']) . "' $selected>" 
                 . htmlspecialchars($row['giat_audit']) . "</option>";
        }
    } ?>
</select>

<select name="unit_name" onchange="this.form.submit()">
    <option value="">Pilih Unit</option>
    <?php mysqli_data_seek($unit_list, 0); ?>
    <?php while ($row = mysqli_fetch_assoc($unit_list)) {
        if (!empty($row['unit_name'])) {
            $selected = ($filter_unit == $row['unit_name']) ? 'selected' : '';
            echo "<option value='{$row['unit_name']}' $selected>{$row['unit_name']}</option>";
        }
    } ?>
</select>

    <select name="auditor" id="auditor">
      <option value="">Pilih Auditor</option>
      <?php foreach ($auditor_list as $nama): 
        $sel = ($filter_auditor == $nama)? 'selected':''; ?>
        <option value="<?= htmlspecialchars($nama) ?>" <?= $sel ?>>
          <?= htmlspecialchars($nama) ?>
        </option>
      <?php endforeach; ?>
    </select>

    <!-- Tombol ini tidak submit form, tapi akan redirect ke NilaiIndividu.php -->
    <button type="button" onclick="goToNilaiIndividu()">Tampilkan</button>
</form>

<script>
function goToNilaiIndividu() {
    const tahun   = document.querySelector('[name="tahun"]').value;
    const bulan   = document.querySelector('[name="bulan"]').value;
    const unit    = document.querySelector('[name="unit_name"]').value;
    const auditor = document.querySelector('[name="auditor"]').value;

    if (auditor) {
        // cek apakah nama auditor = nama unit (artinya KA Unit)
        if (unit && auditor.trim().toLowerCase() === unit.trim().toLowerCase()) {
            // Redirect ke NilaiIndividuKA.php
            let url = 'NilaiIndividuKA.php?tahun=' + encodeURIComponent(tahun)
                    + '&bulan=' + encodeURIComponent(bulan)
                    + '&unit_name=' + encodeURIComponent(unit)
                    + '&ka_unit=' + encodeURIComponent(auditor);
            window.location.href = url;
        } else {
            // Redirect ke NilaiIndividu.php (auditor biasa)
            let url = 'NilaiIndividu.php?tahun=' + encodeURIComponent(tahun)
                    + '&bulan=' + encodeURIComponent(bulan)
                    + '&unit_name=' + encodeURIComponent(unit)
                    + '&auditor=' + encodeURIComponent(auditor);
            window.location.href = url;
        }
    } else if (unit) {
        // Kalau hanya pilih unit tanpa auditor
        let url = 'NilaiIndividuKA.php?tahun=' + encodeURIComponent(tahun)
                + '&bulan=' + encodeURIComponent(bulan)
                + '&unit_name=' + encodeURIComponent(unit);
        window.location.href = url;
    } else {
        alert('Silakan pilih auditor atau unit terlebih dahulu.');
    }
}
</script>

  <div class="dashboard-section">
  <h2>Skor Total Per Bidang</h2>
  <table>
    <tr>
      <th>Bidang</th>
      <th>Total Skor</th>
    </tr>
    <?php foreach($unit_scores as $unit => $total): ?>
      <tr>
        <td><?= htmlspecialchars(ucwords($unit)) ?></td>
        <td><?= number_format($total, 2) ?></td>
      </tr>
    <?php endforeach; ?>
  </table>
</div>

<div class="dashboard-section">
  <h2>Skor Per Aspek</h2>
  <table>
    <tr>
      <th>Aspek</th>
      <th>Total Poin</th>
    </tr>
    <?php foreach ($aspek_nama_panjang as $aspek => $nama_panjang): 
        $nilai = $hasil_aspek[$aspek] ?? 0; ?>
      <tr>
        <td><?= htmlspecialchars($nama_panjang) ?></td>
        <td><?= number_format($nilai, 2) ?></td>
      </tr>
    <?php endforeach; ?>
  </table>
</div>

<div class="dashboard-section">
  <h2>Skor Per Objek Audit</h2>
  <table>
    <tr>
      <th>Objek Audit</th>
      <th>Total Skor</th>
    </tr>
    <?php foreach($all_giat as $giat): 
    $total = $hasil_giat[$giat] ?? 0; ?>
  <tr>
    <td><?= htmlspecialchars($giat) ?></td>
    <td><?= number_format($total, 2) ?></td>
  </tr>
<?php endforeach; ?>

  </table>
</div>

</div>

</body>
</html>
