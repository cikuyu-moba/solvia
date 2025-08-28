<?php
session_start();
include 'koneksi.php';

if (!isset($_SESSION['user_id']) || !isset($_SESSION['role'])) {
    header("Location: Login.php");
    exit;
}

$fullname = $_SESSION['full_name'] ?? 'User';
$role = $_SESSION['role'] ?? '';

// Ambil filter dari GET
$filter_tahun  = $_GET['tahun'] ?? '';
$filter_bulan  = $_GET['bulan'] ?? '';
$filter_bidang = $_GET['unit_name'] ?? '';
$filter_dept   = $_GET['dept1PIC'] ?? '';
$filter_biro   = $_GET['biro2PIC'] ?? '';

// Dropdown lists
$tahunList = [];
$bulanList = [];
$bidangList = [];
$deptList = [];
$biroList = [];

$result = $conn->query("SELECT DISTINCT YEAR(created_at) as tahun FROM solvia_reminders ORDER BY tahun DESC");
while ($row = $result->fetch_assoc()) $tahunList[] = $row['tahun'];

$result = $conn->query("SELECT DISTINCT MONTH(created_at) as bulan FROM solvia_reminders ORDER BY bulan");
while ($row = $result->fetch_assoc()) $bulanList[] = $row['bulan'];

$result = $conn->query("SELECT DISTINCT unit_name FROM solvia_users WHERE unit_name IS NOT NULL AND unit_name != ''");
while ($row = $result->fetch_assoc()) $bidangList[] = $row['unit_name'];

$result = $conn->query("SELECT DISTINCT dept1PIC FROM solvia_reminders WHERE dept1PIC IS NOT NULL AND dept1PIC != ''");
while ($row = $result->fetch_assoc()) $deptList[] = $row['dept1PIC'];

$result = $conn->query("SELECT DISTINCT biro2PIC FROM solvia_reminders WHERE biro2PIC IS NOT NULL AND biro2PIC != ''");
while ($row = $result->fetch_assoc()) $biroList[] = $row['biro2PIC'];

$namaBulan = [
    1 => 'Januari', 2 => 'Februari', 3 => 'Maret', 4 => 'April',
    5 => 'Mei', 6 => 'Juni', 7 => 'Juli', 8 => 'Agustus',
    9 => 'September', 10 => 'Oktober', 11 => 'November', 12 => 'Desember'
];

$query = "SELECT r.status 
          FROM solvia_reminders r
          LEFT JOIN solvia_users u ON r.user_id = u.user_id
          WHERE 1=1";

// Siapkan query filter
$query = "SELECT status FROM solvia_reminders WHERE 1=1";
$params = [];
$types = '';

if ($filter_tahun !== '') {
    $query .= " AND YEAR(created_at) = ?";
    $params[] = $filter_tahun;
    $types .= "i";
}
if ($filter_bulan !== '') {
    $query .= " AND MONTH(created_at) = ?";
    $params[] = $filter_bulan;
    $types .= "i";
}
if ($filter_bidang !== '') {
    $query .= " AND (unit_name = ? OR unit_name = ?)";
    $params[] = $filter_bidang;
    $params[] = $filter_bidang;
    $types .= "ss";
}
if ($filter_dept !== '') {
    $query .= " AND dept1PIC = ?";
    $params[] = $filter_dept;
    $types .= "s";
}
if ($filter_biro !== '') {
    $query .= " AND biro2PIC = ?";
    $params[] = $filter_biro;
    $types .= "s";
}

// Eksekusi query dengan filter
$stmt = $conn->prepare($query);
if (!empty($params)) {
    $stmt->bind_param($types, ...$params);
}
$stmt->execute();
$result = $stmt->get_result();

// Inisialisasi data
$statusCounts = [
    'Close' => 0,
    'BJT' => 0,
    'Continuous monitoring' => 0,
    'Revoke' => 0,
    'In Progress' => 0,
    'Open' => 0,
];

$JT_BJT_Breakdown = [
    'Progress_JT' => 0,
    'Progress_BJT' => 0,
    'Open_JT' => 0,
    'Open_BJT' => 0
];

$breakdownDetail = [
    'BSC' => ['JT' => 0, 'BJT' => 0],
    'BSU' => ['JT' => 0, 'BJT' => 0],
    'TBS' => ['JT' => 0, 'BJT' => 0],
];

// Proses hasil query
while ($row = $result->fetch_assoc()) {
    $status = $row['status'];

    // Progress JT
    if (in_array($status, ['BSC (JT)', 'BSU (JT)', 'TBS (JT)'])) {
        $statusCounts['In Progress']++;
        $JT_BJT_Breakdown['Progress_JT']++;

        if (str_starts_with($status, 'BSC')) $breakdownDetail['BSC']['JT']++;
        if (str_starts_with($status, 'BSU')) $breakdownDetail['BSU']['JT']++;
        if (str_starts_with($status, 'TBS')) $breakdownDetail['TBS']['JT']++;
    }

    // Progress BJT
elseif (in_array($status, ['BSC (BJT)', 'BSU (BJT)', 'TBS (BJT)'])) {
    // ⛔ tidak usah masuk ke In Progress
    $statusCounts['BJT']++; 
    $JT_BJT_Breakdown['Progress_BJT']++;

    if (str_starts_with($status, 'BSC')) $breakdownDetail['BSC']['BJT']++;
    if (str_starts_with($status, 'BSU')) $breakdownDetail['BSU']['BJT']++;
    if (str_starts_with($status, 'TBS')) $breakdownDetail['TBS']['BJT']++;
}

    // Open JT
    elseif ($status === 'Open (BT)') {
        $statusCounts['Open']++;
        $JT_BJT_Breakdown['Open_JT']++;
    }

    // Open BJT
elseif ($status === 'Open (BJT)') {
    // ⛔ tidak usah masuk ke Open
    $statusCounts['BJT']++; 
    $JT_BJT_Breakdown['Open_BJT']++;
}

    elseif ($status === 'Closed') {
        $statusCounts['Close']++;
    }

    elseif ($status === 'Revoke') {
        $statusCounts['Revoke']++;
    }

    elseif ($status === 'Continuous Monitoring') {
        $statusCounts['Continuous monitoring']++;
    }
}

$topUsers = [];
$userReminderCount = 0;

if ($role === 'kadep_audit' || $role === 'qa_audit_development') {
    // Ambil top 10 user berdasarkan jumlah input reminder
    $stmtTop = $conn->prepare("
        SELECT 
            u.user_id, 
            u.full_name, 
            COUNT(r.reminder_id) AS total_input
        FROM solvia_reminders r
        JOIN solvia_users u ON r.user_id = u.user_id
        GROUP BY u.user_id, u.full_name
        ORDER BY total_input DESC
        LIMIT 10
    ");
    $stmtTop->execute();
    $resultTop = $stmtTop->get_result();
    while ($row = $resultTop->fetch_assoc()) {
        $topUsers[] = $row;
    }

} elseif ($role === 'ka_unit' || $role === 'auditor') {
    // Hitung jumlah reminder milik user yang login
    $stmtCount = $conn->prepare("
        SELECT COUNT(*) AS total_input
        FROM solvia_reminders
        WHERE user_id = ?
    ");
    $stmtCount->bind_param("i", $_SESSION['user_id']);
    $stmtCount->execute();
    $resultCount = $stmtCount->get_result()->fetch_assoc();
    $userReminderCount = $resultCount['total_input'] ?? 0;
}

// Hitung statistik tambahan
$total_reminder = array_sum($statusCounts);
$outstanding = $total_reminder - $statusCounts['Close'] - $statusCounts['Revoke'];
$closed_ratio = $total_reminder > 0 ? round(($statusCounts['Close'] / $total_reminder) * 100, 2) : 0;

$nilai_kpi_nc = 0;
if ($total_reminder > 0) {
    $nilai_kpi_nc = (
        ($JT_BJT_Breakdown['Open_JT'] * 0) +
        ($JT_BJT_Breakdown['Progress_JT'] * 50) +
        (($statusCounts['Close'] + $statusCounts['Continuous monitoring']) * 100)
    ) / $total_reminder;
    $nilai_kpi_nc = round($nilai_kpi_nc, 2);
}
?>


<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Dashboard - Solvia</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <link rel="stylesheet" href="dashboard.css" />
  <style>
    body {
  margin: 0;
  font-family: Arial, sans-serif;
}

#toggleSidebarBtn {
  position: fixed;
  top: 15px;
  left: 15px;
  background-color: #060606ff;
  color: white;
  border: none;
  padding: 10px 12px;
  font-size: 18px;
  cursor: pointer;
  z-index: 1101;
  border-radius: 4px;
}

#toggleSidebarBtn.hidden {
  display: none;
}

/* Sidebar */
#sidebar {
  position: fixed;
  left: -250px;
  top: 0;
  width: 250px;
  height: 100%;
  background-color: #070707ff;
  color: white;
  transition: left 0.3s ease;
  z-index: 1000;
  overflow-y: auto;
  padding-top: 60px;
}

#sidebar.active {
  left: 0;
}

.sidebar .logo {
  display: block;
  margin: 0 auto 20px;
  width: 100px;
}

.menu-item, .submenu a {
  padding: 12px 20px;
  color: white;
  display: block;
  text-decoration: none;
  cursor: pointer;
}

.menu-item:hover, .submenu a:hover {
  background-color: #34495e;
}

.submenu {
  padding-left: 10px;
  display: none;
}

.menu-item.active {
  background-color: #1abc9c;
}

.submenu {
  display: none;
  flex-direction: column;
  background-color: #34495e;
}

.submenu.show {
  display: flex;
}

.submenu a {
  color: #fff;
  text-decoration: none;
  padding: 8px 32px;
  font-size: 0.9rem;
  cursor: pointer;
}

.submenu a:hover {
  background-color: #3d566e;
}

/* Statistik */
.stats-container {
  display: grid;
  grid-template-columns: repeat(3, 1fr); 
  gap: 20px;
  padding: 10px 10px; 
  width: 100%;
  box-sizing: border-box;
}

.stats-container {
    display: grid;
    gap: 20px;
    margin-bottom: 20px;
}
.top-row {
    grid-template-columns: repeat(4, 1fr);
}
.bottom-row {
    grid-template-columns: repeat(2, 1fr);
}
.stat-box {
    background: #f5f5f5;
    padding: 20px;
    text-align: center;
    border-radius: 8px;
}
/* Default stat-box */
.stat-box {
  background-color: #fff;
  border-radius: 10px;
  padding: 20px;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  text-align: center;
}

/* Khusus top-row biar lebih kecil tingginya */
.top-row .stat-box {
  height: auto;            /* Biar mengikuti isi */
  min-height: 150px;       /* Kasih sedikit tinggi minimal */
  padding: 20px 10px;      /* Padding lebih kecil */
}

.bottom-row {
  display: flex;
  gap: 20px;
  justify-content: center; /* Semua kotak rata kiri */
}

.bottom-row .stat-box {
  width: auto;       /* Lebar mengikuti isi */
  min-width: 250px;  /* Biar gak terlalu sempit */
  height: auto;      /* Tinggi mengikuti isi */
}

.bottom-row .stat-box.open,
.bottom-row .stat-box.in-progress {
  align-items:center; /* Isi rata kiri */
  text-align: left;
}

.stat-box.active-users {
    background-color: #fff;
    border-left: 8px solid #17a2b8;
}

.stat-box.active-users h3 {
    font-size: 1.2rem;
    color: #17a2b8;
    margin-bottom: 10px;
}

.stat-box.active-users ol {
    font-size: 0.95rem;
    line-height: 1.4;
}

.creative-list {
    list-style: none;
    padding: 0;
    margin: 15px 0 0;
}

.creative-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: #f8f9fa;
    margin-bottom: 8px;
    padding: 10px 14px;
    border-radius: 10px;
    font-size: 0.95rem;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.creative-item:hover {
    transform: translateY(-3px) scale(1.02);
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
}

/* Rank Styles */
.creative-item.gold {
    background: linear-gradient(90deg, #FFD700, #FFEC8B);
    font-weight: bold;
}

.creative-item.silver {
    background: linear-gradient(90deg, #C0C0C0, #E8E8E8);
    font-weight: bold;
}

.creative-item.bronze {
    background: linear-gradient(90deg, #CD7F32, #E3A869);
    font-weight: bold;
}

.rank {
    font-weight: bold;
}

.name {
    flex: 1;
    margin-left: 8px;
}

.count {
    font-weight: bold;
    color: #007bff;
}


.stat-box h3 {
  font-size: 25px;
  margin-bottom: 10px;
  color: #333;
}

/* Semua angka status samakan besar dengan BJT */
.stat-box p {
  margin: 0;
  font-size: 3.5rem;  /* Sama dengan BJT */
  font-weight: bold;
  display: flex;
  align-items: center;
  justify-content: center;
  height: 100%;
}

.stat-box.total {
  border-left: 8px solid #007bff;
}

/* Tambahan warna status */

/* Close */ 
.stat-box.close h3 {
  font-size: 20px;
  color: #000000ff;
}
.stat-box.close p {
  color: #000000ff;
}

/* BJT */
.stat-box.bjt h3 {
  font-size: 20px;
  color: #121313ff;
}
.stat-box.bjt p {
  color: #070707ff;
}

/* Open */
.stat-box.open h3 {
  font-size: 20px;
  color: #040404ff;
}
.stat-box.open p {
  color: #151414ff;
}

/* In Progress */
.stat-box.in-progress h3 {
  font-size: 22px;
  color: #070707ff;
}
.stat-box.in-progress p {
  color: #070707ff;
}

/* Revoke */
.stat-box.revoke h3 {
  font-size: 20px;
  color: #856404;
}
.stat-box.revoke p {
  color: #ffc107;
}

/* Continuous Monitoring */
.stat-box.continuous-monitoring h3 {
  font-size: 21px;
  color: #004085;
}
.stat-box.continuous-monitoring p {
  color: #007bff;
}

/* Form filter */
form.filter-form {
  display: flex;
  flex-direction: column;
  gap: 12px;
  margin-bottom: 20px;
  max-width: 300px;
}

form.filter-form select {
  padding: 8px 10px;
  font-size: 0.95rem;
  border: 1px solid #ccc;
  border-radius: 6px;
  background-color: #eaf6ff;
  transition: all 0.3s ease;
}

form.filter-form select:nth-child(2n) {
  background-color: #f0f9ff;
}

form.filter-form select:focus {
  outline: none;
  border-color: #007bff;
  background-color: #ffffff;
}

form.filter-form button {
  padding: 8px 10px;
  font-size: 1rem;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 6px;
  cursor: pointer;
}

form.filter-form button:hover {
  background-color: #0056b3;
}

/* Profile dropdown */
.profile-dropdown {
  position: relative;
  display: inline-block;
}

.profile-submenu {
  display: none;
  position: absolute;
  right: 0;
  background-color: #34495e;
  min-width: 200px;
  z-index: 1001;
  border-radius: 6px;
  overflow: hidden;
  box-shadow: 0 4px 8px rgba(0,0,0,0.2);
}

.profile-submenu a {
  color: white;
  padding: 12px 16px;
  display: block;
  text-decoration: none;
  font-size: 0.95rem;
}

.profile-submenu a:hover {
  background-color: #3d566e;
}

.show-profile-submenu {
  display: block;
}

.profile-icon {
  cursor: pointer;
}


  </style>
</head>
<body>

<button id="toggleSidebarBtn"><i class="fas fa-bars"></i></button>

<div class="sidebar" id="sidebar">
  <img src="logo solvia.png" alt="Logo Solvia" class="logo">
  <div class="menu-item" onclick="window.location.href='Dashboard.php'">
    <i class="fas fa-home"></i> HOME
  </div>

  <?php if ($role === 'qa_audit_development' || $role === 'kadep_audit'): ?>
    <div class="menu-item" onclick="window.location.href='DashboardIndividu.php'">
      <i class="fas fa-user-circle"></i> DASHBOARD INDIVIDU
    </div>
  <?php endif; ?>

  <div class="menu-item" onclick="toggleSubmenu()">
    <i class="fas fa-clipboard-check"></i> PENILAIAN KINERJA
  </div>
  <div class="submenu" id="penilaianSubmenu">
    <?php if ($role === 'kadep_audit'): ?>
      <a href="penilaianKinerjaKA_Unit.php"><i class="fas fa-table"></i> Tabel Penilaian KA Unit</a>
      <a href="DisplayAuditor.php"><i class="fas fa-user"></i> Display Auditor</a>
      <a href="AspekYangDiNilai.html"><i class="fas fa-list"></i> Aspek yang Dinilai</a>
    <?php elseif ($role === 'qa_audit_development'): ?>
      <a href="penilaianKinerjaKA_Unit.php"><i class="fas fa-table"></i> Tabel Penilaian KA Unit</a>
      <a href="penilaianKinerja.php"><i class="fas fa-table"></i> Tabel Penilaian Auditor</a>
      <a href="AspekYangDiNilai.html"><i class="fas fa-list"></i> Aspek yang Dinilai</a>
    <?php elseif ($role === 'ka_unit'): ?>
      <a href="penilaianKinerja.php"><i class="fas fa-table"></i> Tabel Penilaian Auditor</a>
      <a href="AspekYangDiNilai.html"><i class="fas fa-list"></i> Aspek yang Dinilai</a>
    <?php elseif ($role === 'auditor'): ?>
      <a href="AspekYangDiNilai.html"><i class="fas fa-list"></i> Aspek yang Dinilai</a>
      <a href="DisplayAuditor.php"><i class="fas fa-user"></i> Display Auditor</a>
    <?php endif; ?>
  </div>
  <div class="menu-item" onclick="window.location.href='Reminder.php'">
    <i class="fas fa-bell"></i> REMINDER MTL
  </div>
</div>

<script>
  const toggleBtn = document.getElementById('toggleSidebarBtn');
  const sidebar = document.getElementById('sidebar');

  toggleBtn.addEventListener('click', () => {
    sidebar.classList.add('active');
    toggleBtn.classList.add('hidden');
  });

  // Tutup sidebar jika klik di luar
  document.addEventListener('click', function (e) {
    if (!sidebar.contains(e.target) && !toggleBtn.contains(e.target)) {
      if (sidebar.classList.contains('active')) {
        sidebar.classList.remove('active');
        toggleBtn.classList.remove('hidden');
      }
    }
  });

  function toggleSubmenu() {
    const submenu = document.getElementById("penilaianSubmenu");
    submenu.style.display = submenu.style.display === "block" ? "none" : "block";
  }
</script>


<div class="main-container">
  <div class="top-header">
    <div class="app-title"></div>
    <div class="user-area profile-dropdown">
      <img src="https://cdn-icons-png.flaticon.com/512/149/149071.png" 
           class="profile-icon" alt="User" id="profileImage" title="Klik untuk menu profil">
      <div class="profile-submenu" id="profileMenu">
        <?php if ($role === 'qa_audit_development'): ?>
          <a href="signup.php"><i class="fas fa-user-plus"></i> Tambah Pengguna Baru</a>
        <?php endif; ?>
        <a href="#" onclick="confirmLogout()"><i class="fas fa-sign-out-alt"></i> Logout</a>
      </div>
    </div>
  </div>

  <div class="main-content">
  <div style="text-align: center; margin-top: 20px;">
    <div class="welcome">Selamat Datang, <?= htmlspecialchars($fullname) ?></div>
    <p style="margin-top: 5px; font-size: 1rem; color: #444;" id="audit-info">
      Berikut adalah hasil tindak lanjut rekomendasi audit per <span id="tanggalWaktu"></span> WITA
    </p>

<script>
  function updateWaktu() {
    const now = new Date();
    const options = {
      day: '2-digit',
      month: 'long',
      year: 'numeric',
      hour: '2-digit',
      minute: '2-digit',
      hour12: false
    };
    const formatter = new Intl.DateTimeFormat('id-ID', options);
    const formatted = formatter.format(now);
    document.getElementById("tanggalWaktu").textContent = formatted;
  }

  updateWaktu(); 
  setInterval(updateWaktu, 60000); 
</script>

    <div style="display: flex; 
    flex-wrap: wrap; 
    justify-content: space-between; 
    gap: 30px; 
    margin-top: 20px; 
    margin-bottom: 30px;">
  
  <div style="flex: 1; min-width: 250px;">
    <form method="GET" class="filter-form" id="filterForm">
  <select name="tahun" onchange="document.getElementById('filterForm').submit()">
    <option value="">Semua Tahun</option>
    <?php foreach ($tahunList as $tahun): ?>
      <option value="<?= $tahun ?>" <?= $filter_tahun == $tahun ? 'selected' : '' ?>><?= $tahun ?></option>
    <?php endforeach; ?>
  </select>

  <select name="bulan" onchange="document.getElementById('filterForm').submit()">
    <option value="">Semua Bulan</option>
    <?php foreach ($bulanList as $bulan): ?>
      <option value="<?= $bulan ?>" <?= $filter_bulan == $bulan ? 'selected' : '' ?>><?= $namaBulan[$bulan] ?></option>
    <?php endforeach; ?>
  </select>

  <select name="unit_name" onchange="document.getElementById('filterForm').submit()">
    <option value="">Semua Bidang</option>
    <?php foreach ($bidangList as $b): ?>
      <option value="<?= $b ?>" <?= $filter_bidang == $b ? 'selected' : '' ?>><?= $b ?></option>
    <?php endforeach; ?>
  </select>

  <select name="dept1PIC" onchange="document.getElementById('filterForm').submit()">
    <option value="">Semua Departemen</option>
    <?php foreach ($deptList as $d): ?>
      <option value="<?= $d ?>" <?= $filter_dept == $d ? 'selected' : '' ?>><?= $d ?></option>
    <?php endforeach; ?>
  </select>

  <select name="biro2PIC" onchange="document.getElementById('filterForm').submit()">
    <option value="">Semua Biro</option>
    <?php foreach ($biroList as $br): ?>
      <option value="<?= $br ?>" <?= $filter_biro == $br ? 'selected' : '' ?>><?= $br ?></option>
    <?php endforeach; ?>
  </select>
</form>
  </div>

  <div style="background-color: #e0f7fa;
   padding: 35px; 
   border-radius: 8px; 
   text-align: center; 
   border-left: 6px solid #00bcd4;">
  <strong>Total Rekomendasi</strong>
  <p style="font-size: 2.9rem; margin-top: 50px; font-weight: bold;"><?= $total_reminder ?></p>
</div>
<div style="background-color: #fff3cd; padding: 35px; border-radius: 8px; text-align: center; border-left: 6px solid #ffc107;">
  <strong>Outstanding</strong>
  <p style="font-size: 2.9rem; margin-top: 50px; font-weight: bold;"><?= $outstanding ?></p>
</div>
<div style="background-color: #d4edda; padding: 35px; border-radius: 8px; text-align: center; border-left: 6px solid #28a745;">
  <strong>Closed Ratio</strong>
  <p style="font-size: 2.9rem; margin-top: 50px; font-weight: bold;"><?= $closed_ratio ?>%</p>
</div>

<div style="background-color: #f8d7da; padding: 35px; border-radius: 8px; text-align: center; border-left: 6px solid #dc3545;">
  <strong>Nilai KPI NC</strong>
  <p style="font-size: 2.9rem; margin-top: 50px; font-weight: bold;"><?= $nilai_kpi_nc ?></p>
</div>

    <?php
// Bagi status jadi dua grup
$topStatuses = ['Close', 'BJT', 'Revoke', 'Continuous monitoring'];
$bottomStatuses = ['Open', 'In Progress'];

// Fungsi untuk render kotak status
function renderStatusBox($status, $count, $JT_BJT_Breakdown, $breakdownDetail) {
    if ($status === 'In Progress') { ?>
        <div class="stat-box in-progress">
            <h3><?= htmlspecialchars($status) ?></h3>
            <p><?= $count ?></p>
            <div style="display: flex; justify-content: space-between; gap: 10px; margin-top: 10px;">
                <div style="flex: 1; background-color: #ee5b7d; padding: 10px; border-radius: 6px; text-align: center;">
                    <strong>JT</strong>
                    <p><?= $JT_BJT_Breakdown['Progress_JT'] ?? 0 ?></p>
                </div>
                <div style="flex: 1; background-color: #23e44d; padding: 10px; border-radius: 6px; text-align: center;">
                    <strong>BJT</strong>
                    <p><?= $JT_BJT_Breakdown['Progress_BJT'] ?? 0 ?></p>
                </div>
            </div>
            <div style="margin-top: 10px; display: flex; gap: 10px;">
                <?php foreach (['BSC', 'BSU', 'TBS'] as $area): ?>
                    <div style="flex: 1; background-color: #f2f2f2; padding: 8px; border-radius: 6px; text-align: center;">
                        <strong><?= $area ?></strong>
                        <div style="display: flex; justify-content: space-between; gap: 5px; margin-top: 5px;">
                            <div style="flex: 1; background-color: #ee5b7d; padding: 5px; border-radius: 4px;">
                                <small>JT</small>
                                <p><?= $breakdownDetail[$area]['JT'] ?? 0 ?></p>
                            </div>
                            <div style="flex: 1; background-color: #23e44d; padding: 5px; border-radius: 4px; text-align: center;">
                                <small>BJT</small>
                                <p><?= $breakdownDetail[$area]['BJT'] ?? 0 ?></p>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>
        </div>
    <?php 
    } elseif ($status === 'Open') { ?>
        <div class="stat-box open">
            <h3><?= htmlspecialchars($status) ?></h3>
            <p><?= $count ?></p>
            <div style="display: flex; justify-content: space-between; margin-top: 10px; gap: 10px;">
                <div style="flex: 1; background-color: #ee5b7d; padding: 65px; border-radius: 6px;">
                    <strong>JT</strong>
                    <p><?= $JT_BJT_Breakdown['Open_JT'] ?? 0 ?></p>
                </div>
                <div style="flex: 1; background-color: #23e44d; padding: 65px; border-radius: 6px;">
                    <strong>BJT</strong>
                    <p><?= $JT_BJT_Breakdown['Open_BJT'] ?? 0 ?></p>
                </div>
            </div>
        </div>
    <?php 
    } elseif ($status === 'BJT') { ?>
        <div class="stat-box bjt">
            <h3>BJT</h3>
            <p><?= $count ?></p>
        </div>
    <?php 
    } else { ?>
        <div class="stat-box">
            <h3><?= htmlspecialchars($status) ?></h3>
            <p><?= $count ?></p>
        </div>
    <?php }
}
?>

<!-- Baris pertama: 4 kolom -->
<div class="stats-container top-row">
<?php
foreach ($topStatuses as $status) {
    if (!isset($statusCounts[$status])) continue;
    $count = $statusCounts[$status];
    renderStatusBox($status, $count, $JT_BJT_Breakdown, $breakdownDetail);
}
?>
</div>

<!-- Baris kedua: 3 kolom -->
<div class="stats-container bottom-row" style="grid-template-columns: repeat(3, 1fr);">
<?php
foreach ($bottomStatuses as $status) {
    if (!isset($statusCounts[$status])) continue;
    $count = $statusCounts[$status];
    renderStatusBox($status, $count, $JT_BJT_Breakdown, $breakdownDetail);
}

if ($role === 'kadep_audit' || $role === 'qa_audit_development'): ?>
    <div class="stat-box active-users" style="min-width:300px;">
    <h3>🏆 Most Active Users</h3>
    <ol class="active-list">
        <?php foreach ($topUsers as $i => $user): 
            $rank = $i + 1;
            $class = '';
            $medal = '';

            if ($rank === 1) {
                $class = 'gold';
                $medal = '🥇';
            } elseif ($rank === 2) {
                $class = 'silver';
                $medal = '🥈';
            } elseif ($rank === 3) {
                $class = 'bronze';
                $medal = '🥉';
            }
        ?>
            <li class="creative-item <?= $class ?>">
                <span class="rank"><?= $medal ?> <?= $rank ?>.</span>
                <span class="name"><?= htmlspecialchars($user['full_name']) ?></span>
            </li>
        <?php endforeach; ?>
    </ol>
</div>

<?php elseif ($role === 'ka_unit' || $role === 'auditor'): ?>
    <div class="stat-box active-users" style="min-width:300px; text-align:center;">
        <h3>Jumlah Inputan Reminder</h3>
        <p style="font-size:2rem; margin-top:15px;"><?= $userReminderCount ?></p>
    </div>
<?php endif; ?>

<script>
document.getElementById('profileImage').addEventListener('click', function() {
    document.getElementById('profileMenu').classList.toggle('show-profile-submenu');
});

// Klik di luar dropdown untuk menutup
document.addEventListener('click', function(e) {
    if (!e.target.closest('.profile-dropdown')) {
        document.getElementById('profileMenu').classList.remove('show-profile-submenu');
    }
});

function confirmLogout() {
    if (confirm("Yakin mau logout?")) {
        window.location.href = "logout.php";
    }
}
</script>

</div>

</html>
</body>
</html>. 