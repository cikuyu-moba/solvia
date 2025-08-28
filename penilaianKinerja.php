<?php
session_start();
include 'koneksi.php';

if (!isset($_SESSION['user_id']) || !isset($_SESSION['role'])) {
    header("Location: login.php");
    exit;
}

$role_login = $_SESSION['role'];
$unit_login = trim(strtolower($_SESSION['unit_name']));
$username   = $_SESSION['username'];

$allowed_roles = ['ka_unit', 'qa_audit_development'];
if (!in_array($role_login, $allowed_roles)) {
    echo "Akses ditolak.";
    exit;
}

$keyword = isset($_GET['keyword']) ? $conn->real_escape_string($_GET['keyword']) : '';
$filter_bidang = isset($_GET['bidang']) ? $conn->real_escape_string($_GET['bidang']) : '';

function getTabelByUnit($unit) {
    $unit = strtolower(trim($unit));
    if (strpos($unit, 'keuangan') !== false) return 'nilai_auditor_keuangan';
    if (strpos($unit, 'komersial') !== false) return 'nilai_auditor_komersial';
    if (strpos($unit, 'manajemen') !== false) return 'nilai_auditor_manajemen';
    if (strpos($unit, 'teknik') !== false) return 'nilai_auditor_teknik';
    return null;
}

// Sinkronisasi otomatis dari KA Unit ke *_qa
if ($role_login === 'qa_audit_development') {
    $unit_list = [
        'Akuntansi & Keuangan',
        'Komersial & Tata Kelola',
        'Sistem Manajemen & Lingkungan',
        'Teknik & Operasi'
    ];
    foreach ($unit_list as $unit) {
        $tabel_asli = getTabelByUnit($unit);
        $tabel_qa   = $tabel_asli . "_qa";

        $sql = "SELECT * FROM $tabel_asli WHERE role_penilai = 'ka_unit'";
        $res = $conn->query($sql);
        if ($res && $res instanceof mysqli_result) {
            while ($row = $res->fetch_assoc()) {
                $nama  = $conn->real_escape_string($row['nama']);
                $aspek = $conn->real_escape_string($row['aspek']);
                $skor  = floatval($row['skor']);
                $poin  = $conn->real_escape_string($row['poin']);
                $giat_audit = $conn->real_escape_string($row['giat_audit']);

                $cek = $conn->query("SELECT id FROM $tabel_qa 
                WHERE nama = '$nama' 
                AND aspek = '$aspek' 
                AND poin = '$poin' 
                AND giat_audit = '$giat_audit' 
                AND role_penilai = 'qa_audit_development'
                AND (nilai IS NOT NULL OR skor IS NOT NULL)");

                if ($cek && $cek->num_rows == 0) {
                    $conn->query("INSERT INTO $tabel_qa (nama, aspek, poin, skor, unit_name, role_penilai, giat_audit) 
                                VALUES ('$nama', '$aspek', '$poin', '$skor', '$unit', 'qa_audit_development', '$giat_audit')");
                }
            }
        }
    }
}

// Hapus data
if (isset($_GET['hapus']) && isset($_GET['unit'])) {
    $id = intval($_GET['hapus']);
    $unit = strtolower($_GET['unit']);
    $tabel = getTabelByUnit($unit);
    if ($tabel) {
        if ($role_login === 'qa_audit_development') $tabel .= "_qa";
        $sql = "DELETE FROM $tabel WHERE id = $id AND role_penilai = '$role_login'";
        $conn->query($sql);
        echo "<script>alert('Data berhasil dihapus.'); window.location.href='penilaianKinerja.php';</script>";
        exit;
    }
}

// Ambil data KA Unit
$result_kaunit = [];
if ($role_login === 'qa_audit_development') {
    $unit_list = [
        'Akuntansi & Keuangan',
        'Komersial & Tata Kelola',
        'Sistem Manajemen & Lingkungan',
        'Teknik & Operasi'
    ];
    foreach ($unit_list as $unit) {
        if (!empty($filter_bidang) && strtolower($filter_bidang) !== strtolower($unit)) continue;

        $tabel = getTabelByUnit($unit);
        if (!$tabel) continue;

        $sql = "SELECT * FROM $tabel WHERE role_penilai = 'ka_unit'";
        if (!empty($keyword)) {
            $sql .= " AND (nama LIKE '%$keyword%' OR aspek LIKE '%$keyword%' OR poin LIKE '%$keyword%' OR giat_audit LIKE '%$keyword%')";
        }
        $sql .= " ORDER BY id DESC";
        $res = $conn->query($sql);
        if ($res && $res instanceof mysqli_result) {
            while ($row = $res->fetch_assoc()) {
                $row['unit_name'] = ucwords($unit);
                $row['tabel'] = $tabel;
                $result_kaunit[] = $row;
            }
        }
    }
} else {
    $tabel_kaunit = getTabelByUnit($unit_login);
    if ($tabel_kaunit) {
        $sql_kaunit = "SELECT * FROM $tabel_kaunit WHERE role_penilai = 'ka_unit'";
        if (!empty($keyword)) {
            $sql_kaunit .= " AND (nama LIKE '%$keyword%' OR aspek LIKE '%$keyword%' OR poin LIKE '%$keyword%' OR giat_audit LIKE '%$keyword%')";
        }
        $sql_kaunit .= " ORDER BY id DESC";
        $res = $conn->query($sql_kaunit);
        if ($res && $res instanceof mysqli_result) {
            while ($row = $res->fetch_assoc()) {
                $row['unit_name'] = ucwords($unit_login);
                $row['tabel'] = $tabel_kaunit;
                $result_kaunit[] = $row;
            }
        }
    }
}

// Ambil data QA
$data_qa = [];
if ($role_login === 'qa_audit_development') {
    $unit_list = [
        'Akuntansi & Keuangan',
        'Komersial & Tata Kelola',
        'Sistem Manajemen & Lingkungan',
        'Teknik & Operasi'
    ];
    foreach ($unit_list as $unit) {
        if (!empty($filter_bidang) && strtolower($filter_bidang) !== strtolower($unit)) continue;
        $tabel = getTabelByUnit($unit) . "_qa";
        if (!$tabel) continue;

        $sql = "SELECT * FROM $tabel WHERE role_penilai = 'qa_audit_development'";
        if (!empty($keyword)) {
            $sql .= " AND (nama LIKE '%$keyword%' OR aspek LIKE '%$keyword%' OR poin LIKE '%$keyword%' OR giat_audit LIKE '%$keyword%')";
        }
        $sql .= " ORDER BY id DESC";
        $res = $conn->query($sql);
        if ($res && $res instanceof mysqli_result) {
            while ($row = $res->fetch_assoc()) {
                $row['unit'] = $unit;
                $row['tabel'] = $tabel;
                $data_qa[] = $row;
            }
        }
    }
}

// Hitung rata-rata
$average_scores = [];

foreach ($result_kaunit as $row) {
    $key = $row['nama'] . '||' . $row['aspek'] . '||' . $row['poin'] . '||' . $row['giat_audit'];
    $average_scores[$key] = [
        'nama' => $row['nama'],
        'aspek' => $row['aspek'],
        'poin' => $row['poin'],
        'giat_audit' => $row['giat_audit'],
        'unit' => $row['unit_name'],
        'nilai_ka' => $row['nilai'],
        'nilai_qa' => null,
    ];
}

foreach ($data_qa as $row) {
    $key = $row['nama'] . '||' . $row['aspek'] . '||' . $row['poin'] . '||' . $row['giat_audit'];
    if (isset($average_scores[$key])) {
        $average_scores[$key]['nilai_qa'] = $row['nilai'];
    } else {
        $average_scores[$key] = [
            'nama' => $row['nama'],
            'aspek' => $row['aspek'],
            'poin' => $row['poin'],
            'giat_audit' => $row['giat_audit'],
            'unit' => $row['unit'],
            'nilai_ka' => null,
            'nilai_qa' => $row['nilai'],
        ];
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Penilaian Kinerja - Solvia</title>
<style>
  body { font-family: Arial, sans-serif; margin: 0; background: linear-gradient(to bottom right, #cceaf4, #eaf8fb); }
  .top-bar { display: flex; justify-content: flex-end; padding: 10px 20px; background: #b8e9f1; }
  .btn-kembali { background: #fff; padding: 8px 16px; border-radius: 25px; text-decoration: none; font-weight: bold; }
  .btn-kembali:hover { background: #2ec66c; color: #fff; }
  .title-container { text-align: center; font-size: 24px; margin: 15px; color: #06666f; }
  form { text-align: center; margin-bottom: 10px; }
  input[type="text"], select { padding: 6px 10px; border-radius: 20px; border: 1px solid #ccc; }
  button { padding: 6px 12px; border-radius: 20px; background: #2ec66c; color: #fff; border: none; }
  .btn-edit { background: #2ec66c; color: white; }
  .btn-hapus { background: #f76b6b; color: white; }
  table { width: 90%; margin: 10px auto; border-collapse: collapse; background: #fff; box-shadow: 0 4px 8px rgba(0,0,0,0.1); border-radius: 10px; overflow: hidden; }
  th, td { padding: 10px; text-align: center; border: 1px solid #ccc; font-size: 13px; }
  th { background: #b8e9f1; }
  tr:nth-child(even) { background: #eaf8fb; }
  .add-button { text-align: right; margin: 10px 5%; }
  .add-button button { background: #2ec66c; }
  .title-container:last-of-type { margin-top: 30px; }
  table + .title-container { margin-top: 40px; }
</style>
</head>
<body>

<div class="top-bar">
    <a href="Dashboard.php" class="btn-kembali">Kembali</a>
</div>

<div class="title-container">Tabel Penilaian Oleh KA Unit</div>

<form method="GET">
    <?php if ($role_login === 'qa_audit_development'): ?>
    <select name="bidang">
        <option value="">-- Semua Bidang Unit --</option>
        <option value="Akuntansi & Keuangan" <?= $filter_bidang == 'Akuntansi & Keuangan' ? 'selected' : '' ?>>Akuntansi & Keuangan</option>
        <option value="Komersial & Tata Kelola" <?= $filter_bidang == 'Komersial & Tata Kelola' ? 'selected' : '' ?>>Komersial & Tata Kelola</option>
        <option value="Sistem Manajemen & Lingkungan" <?= $filter_bidang == 'Sistem Manajemen & Lingkungan' ? 'selected' : '' ?>>Sistem Manajemen & Lingkungan</option>
        <option value="Teknik & Operasi" <?= $filter_bidang == 'Teknik & Operasi' ? 'selected' : '' ?>>Teknik & Operasi</option>
    </select>
    <?php endif; ?>
    <input type="text" name="keyword" placeholder="Cari nama, aspek, poin..." value="<?= htmlspecialchars($keyword) ?>">
    <button type="submit">Cari</button>
</form>

<!-- Tabel KA Unit -->
<table>
  <thead>
    <tr>
      <th>No</th>
      <th>Nama</th>
      <th>Objek Audit</th>
      <th><?= $role_login === 'qa_audit_development' ? 'Bidang' : 'Unit' ?></th>
      <th>Aspek</th>
      <th>Skor</th>
      <th>Nilai</th>
      <th>Bobot (%)</th>
      <th>Poin</th>
      <?php if ($role_login !== 'qa_audit_development'): ?>
      <th>Aksi</th>
      <?php endif; ?>

    </tr>
  </thead>
  <tbody>
    <?php if (!empty($result_kaunit)): $no = 1; foreach ($result_kaunit as $row): ?>
    <tr>
      <td><?= $no++ ?></td>
      <td><?= htmlspecialchars($row['nama']) ?></td>
      <td><?= htmlspecialchars($row['giat_audit']) ?></td>
      <td><?= htmlspecialchars($row['unit_name']) ?></td>
      <td><?= htmlspecialchars($row['aspek']) ?></td>
      <td><?= $row['skor'] ?></td>
      <td><?= $row['nilai'] ?></td>
      <td><?= $row['bobot'] ?></td>
      <td><?= htmlspecialchars($row['poin']) ?></td>
    <?php if ($role_login !== 'qa_audit_development'): ?>
      <td>
  <a href="Form Penilaian.php?edit=<?= $row['id'] ?>&tipe=auditor" class="btn-edit">Edit</a>
  <a href="penilaianKinerja.php?hapus=<?= $row['id'] ?>&unit=<?= urlencode(strtolower($row['unit_name'])) ?>" onclick="return confirm('Apakah yakin?')" class="btn-hapus">Hapus</a>
</td>
<?php endif; ?>
    </tr>
    <?php endforeach; else: ?>
    <tr><td colspan="9">Data tidak ditemukan atau belum tersedia.</td></tr>
    <?php endif; ?>
  </tbody>
</table>

<?php if ($role_login === 'ka_unit'): ?>
<div class="add-button">
    <button type="button" onclick="window.location.href='Form Penilaian.php'">Tambah Penilaian KA</button>
</div>
<?php endif; ?>

<!-- Tabel QA -->
<?php if ($role_login === 'qa_audit_development'): ?>
<div class="title-container">Tabel Penilaian Oleh QA & Audit Development</div>
<table>
    <thead>
        <tr>
            <th>No</th>
            <th>Nama</th>
            <th>Objek Audit</th>
            <th>Bidang</th>
            <th>Aspek</th>
            <th>Skor</th>
            <th>Nilai</th>
            <th>Bobot (%)</th>
            <th>Poin</th>
            <th>Aksi</th>
        </tr>
    </thead>
    <tbody>
        <?php if ($data_qa): $no = 1; foreach($data_qa as $row): ?>
        <tr>
            <td><?= $no++ ?></td>
            <td><?= htmlspecialchars($row['nama']) ?></td>
            <td><?= htmlspecialchars($row['giat_audit']) ?></td>
            <td><?= htmlspecialchars($row['unit']) ?></td>
            <td><?= htmlspecialchars($row['aspek']) ?></td>
            <td><?= $row['skor'] ?></td>
            <td><?= $row['nilai'] ?></td>
            <td><?= $row['bobot'] ?></td>
            <td><?= htmlspecialchars($row['poin']) ?></td>
            <td>
                <a href="Form Penilaian.php?edit=<?= $row['id'] ?>&tipe=qa&tabel=<?= $row['tabel'] ?>" class="btn-edit">Edit</a>
                <a href="penilaianKinerja.php?hapus=<?= $row['id'] ?>&unit=<?= urlencode($row['unit']) ?>" onclick="return confirm('Yakin hapus?')" class="btn-hapus">Hapus</a>
            </td>
        </tr>
        <?php endforeach; else: ?>
        <tr><td colspan="9">Belum ada data penilaian QA.</td></tr>
        <?php endif; ?>
    </tbody>
</table>

<!-- Tabel Rata-rata -->
<div class="title-container">Tabel Rata-rata Penilaian Auditor (KA Unit + QA)</div>
<table>
    <thead>
        <tr>
            <th>No</th>
            <th>Nama</th>
            <th>Objek Audit</th>
            <th>Unit</th>
            <th>Aspek</th>
            <th>Poin</th>
            <th>Skor KA Unit</th>
            <th>Skor QA</th>
            <th>Rata-rata Skor</th>
        </tr>
    </thead>
    <tbody>
    <?php if (!empty($average_scores)): $no = 1; foreach ($average_scores as $row): 
        $avg = null;
        if (is_numeric($row['nilai_ka']) && is_numeric($row['nilai_qa'])) {
            $avg = number_format(($row['nilai_ka'] + $row['nilai_qa']) / 2, 2);
        } elseif (is_numeric($row['nilai_ka'])) {
            $avg = number_format($row['nilai_ka'], 2);
        } elseif (is_numeric($row['nilai_qa'])) {
            $avg = number_format($row['nilai_qa'], 2);
        }
    ?>
    <tr>
        <td><?= $no++ ?></td>
        <td><?= htmlspecialchars($row['nama']) ?></td>
        <td><?= htmlspecialchars($row['giat_audit'] ?? '-') ?></td>
        <td><?= htmlspecialchars($row['unit']) ?></td>
        <td><?= htmlspecialchars($row['aspek']) ?></td>
        <td><?= htmlspecialchars($row['poin']) ?></td>
        <td><?= is_null($row['nilai_ka']) ? '-' : $row['nilai_ka'] ?></td>
        <td><?= is_null($row['nilai_qa']) ? '-' : $row['nilai_qa'] ?></td>
        <td><strong><?= $avg ?? '-' ?></strong></td>
    </tr>
    <?php endforeach; else: ?>
    <tr><td colspan="8">Belum ada data untuk dihitung.</td></tr>
    <?php endif; ?>
</tbody>

</table>
<?php endif; ?>

</body>
</html>
