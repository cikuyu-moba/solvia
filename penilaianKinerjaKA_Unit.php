<?php 
session_start();
include 'koneksi.php';

// Cek login dan role
if (!isset($_SESSION['user_id']) || !in_array($_SESSION['role'], ['qa_audit_development', 'kadep_audit'])) {
    echo "Akses ditolak: Anda tidak memiliki izin untuk membuka halaman ini.";
    exit;
}

$role = $_SESSION['role'];

// Kembali ke dashboard
if (isset($_POST['back'])) {
    header("Location: Dashboard.php");
    exit;
}

// Hapus data jika tombol hapus ditekan (QA atau Kadep hanya hapus miliknya sendiri)
if ($_SERVER["REQUEST_METHOD"] === "POST" && isset($_POST["hapus_id"])) {
    $hapus_id = intval($_POST["hapus_id"]);
    $query = "DELETE FROM nilai_ka_unit WHERE id = $hapus_id AND role_penilai = '$role'";
    mysqli_query($conn, $query);
    header("Location: penilaianKinerjaKA_Unit.php");
    exit;
}

// Simpan nilai Kadep
if ($_SERVER["REQUEST_METHOD"] === "POST" && isset($_POST["submit_nilai_kadep"]) && $role === 'kadep_audit') {
    $nama   = $conn->real_escape_string($_POST["nama"]);
    $aspek  = $conn->real_escape_string($_POST["aspek"]);
    $poin   = $conn->real_escape_string($_POST["poin"]);
    $skor   = floatval($_POST["skor"]);
    $nilai  = floatval($_POST["nilai"]);
    $bobot  = floatval($_POST["bobot"]);
    $bidang = $conn->real_escape_string($_POST["bidang"]);

    $cek = mysqli_query($conn, "SELECT id FROM nilai_ka_unit WHERE role_penilai = 'kadep_audit' AND nama = '$nama' AND aspek = '$aspek'");
    if (mysqli_num_rows($cek) == 0) {
        mysqli_query($conn, "INSERT INTO nilai_ka_unit (nama, aspek, poin, skor, nilai, bobot, bidang, role_penilai) 
                             VALUES ('$nama', '$aspek', '$poin', $skor, $nilai, $bobot, '$bidang', 'kadep_audit')");
    }
    header("Location: penilaianKinerjaKA_Unit.php");
    exit;
}

// Ambil data
$data_qa = [];
if ($role === 'qa_audit_development') {
    $result = mysqli_query($conn, "SELECT * FROM nilai_ka_unit WHERE role_penilai = 'qa_audit_development'");
} else {
    $res_qa = mysqli_query($conn, "SELECT * FROM nilai_ka_unit WHERE role_penilai = 'qa_audit_development'");
    while ($row = mysqli_fetch_assoc($res_qa)) {
        $data_qa[] = $row;
    }

    $data_kadep = [];
    $res_kadep = mysqli_query($conn, "SELECT * FROM nilai_ka_unit WHERE role_penilai = 'kadep_audit'");
    while ($row = mysqli_fetch_assoc($res_kadep)) {
        $key = $row['nama'] . '||' . $row['aspek'];
        $data_kadep[$key] = $row;
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <title>Penilaian Kinerja KA Unit</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      background: linear-gradient(to bottom right, rgba(30,30,31,0.85), rgba(108,111,114,0.85)),
        url('https://jurnalpost.com/wp-content/uploads/2023/11/Kantor-Semen-Tonasa.webp') no-repeat center center fixed;
      background-size: cover;
      color: #333;
      font-family: Arial, sans-serif;
    }
    .top-header {
      display: flex; justify-content: space-between; align-items: center;
      background-color: #8ad3f5; padding: 15px 20px;
      border-radius: 8px; margin: 20px;
    }
    .top-header h1 { margin: 0; font-size: 20px; }
    .top-header img { height: 40px; }
    .top-header-right button {
      background-color: #fff; border: none; padding: 6px 12px;
      border-radius: 5px; cursor: pointer;
    }
    h2 { text-align: center; color: #ffffff; margin-top: 40px; }
    table {
      width: 95%; margin: 0 auto 20px; border-collapse: collapse;
      background: #fff; box-shadow: 0 2px 8px rgba(0,0,0,0.1);
      border-radius: 8px; overflow: hidden;
    }
    th, td {
      padding: 12px; text-align: center; border-bottom: 1px solid #ddd;
    }
    th { background-color: #e8f5fa; }
    .aksi-btn form { display: inline; }
    .aksi-btn button {
      margin: 2px; padding: 5px 10px; border: none;
      border-radius: 5px; cursor: pointer; color: #fff;
    }
    .edit-btn { background-color: #4ca0af; }
    .hapus-btn { background-color: #f44336; }
    .tambah-btn {
      margin-top: 20px;
      padding: 10px 20px;
      background-color: #2196f3; color: #fff; border: none;
      border-radius: 20px; cursor: pointer;
    }
    .tambah-wrapper {
      width: 95%; margin: 0 auto; text-align: right;
    }
    input[type="number"] {
      width: 80px;
    }
  </style>
</head>
<body>

<div class="top-header">
  <div style="display: flex; align-items: center; gap: 10px;">
    <img src="logo solvia.png" alt="Logo Solvia">
    <h1>Penilaian Kinerja KA Unit</h1>
  </div>
  <div class="top-header-right">
    <form method="post">
      <button type="submit" name="back">Kembali</button>
    </form>
  </div>
</div>

<?php if ($role === 'qa_audit_development'): ?>
<h2>Penilaian QA & Audit Development</h2>
<table>
  <thead>
    <tr>
      <th>No</th><th>Nama</th><th>Objek Audit</th><th>Kategori Unit</th><th>Aspek Penilaian</th>
      <th>Poin</th><th>Skor</th><th>Nilai</th><th>Aksi</th>
    </tr>
  </thead>
  <tbody>
    <?php $no = 1; while($row = mysqli_fetch_assoc($result)): ?>
    <tr>
      <td><?= $no++ ?></td>
      <td><?= htmlspecialchars($row['nama']) ?></td>
      <td><?= htmlspecialchars($row['giat_audit']) ?></td>
      <td><?= htmlspecialchars($row['bidang']) ?></td>
      <td><?= htmlspecialchars($row['aspek']) ?></td>
      <td><?= htmlspecialchars($row['poin']) ?></td>
      <td><?= htmlspecialchars($row['skor']) ?></td>
      <td><?= htmlspecialchars($row['nilai']) ?></td>
      <td class="aksi-btn">
        <form method="get" action="FormPenilaianKA.php">
          <input type="hidden" name="edit" value="<?= $row['id'] ?>">
          <input type="hidden" name="tipe" value="ka">
          <button type="submit" class="edit-btn">Edit</button>
        </form>
        <form method="post" onsubmit="return confirm('Yakin ingin menghapus data ini?');">
          <input type="hidden" name="hapus_id" value="<?= $row['id'] ?>">
          <button type="submit" class="hapus-btn">Hapus</button>
        </form>
      </td>
    </tr>
    <?php endwhile; ?>
  </tbody>
</table>

<div class="tambah-wrapper">
  <a href="FormPenilaianKA.php">
    <button class="tambah-btn">+ Tambah Penilaian Baru</button>
  </a>
</div>
<?php endif; ?>

<?php if ($role === 'kadep_audit'): ?>

<h2>Penilaian Kadep Audit</h2>
<table>
  <thead>
    <tr>
      <th>No</th><th>Nama</th><th>Objek Audit</th><th>Aspek</th><th>Poin</th><th>Skor QA</th>
      <th>Nilai QA</th><th>Nilai Kadep</th><th>Aksi</th>
    </tr>
  </thead>
  <tbody>
    <?php $no = 1; foreach ($data_qa as $row): 
      $key = $row['nama'] . '||' . $row['aspek'];
      $kadep_row = $data_kadep[$key] ?? null;
      $kadep_nilai = $kadep_row['nilai'] ?? null;
    ?>
    <tr>
      <td><?= $no++ ?></td>
      <td><?= htmlspecialchars($row['nama']) ?></td>
      <td><?= htmlspecialchars($row['giat_audit']) ?></td>
      <td><?= htmlspecialchars($row['aspek']) ?></td>
      <td><?= htmlspecialchars($row['poin']) ?></td>
      <td><?= $row['skor'] ?></td>
      <td><?= $row['nilai'] ?></td>
      <td>
        <?php if ($kadep_nilai !== null): ?>
          <?= $kadep_nilai ?>
        <?php else: ?>
          <form method="post" style="display:inline;">
            <input type="hidden" name="nama" value="<?= htmlspecialchars($row['nama']) ?>">
            <input type="hidden" name="giat_audit" value="<?= htmlspecialchars($row['giat_audit']) ?>">
            <input type="hidden" name="aspek" value="<?= htmlspecialchars($row['aspek']) ?>">
            <input type="hidden" name="poin" value="<?= htmlspecialchars($row['poin']) ?>">
            <input type="hidden" name="skor" value="<?= $row['skor'] ?>">
            <input type="hidden" name="bidang" value="<?= htmlspecialchars($row['bidang']) ?>">
            <input type="number" step="0.01" name="nilai" required>
        <?php endif; ?>
      </td>
      <td>
        <?php if ($kadep_nilai !== null): ?>
          <form method="post" onsubmit="return confirm('Yakin ingin menghapus nilai ini?');">
            <input type="hidden" name="hapus_id" value="<?= $kadep_row['id'] ?>">
            <button type="submit" class="hapus-btn">Hapus</button>
          </form>
        <?php else: ?>
            <button type="submit" name="submit_nilai_kadep">Simpan</button>
          </form>
        <?php endif; ?>
      </td>
    </tr>
    <?php endforeach; ?>
  </tbody>
</table>

<h2>Rata-rata Penilaian KA Unit (QA + Kadep)</h2>
<table>
  <thead>
    <tr>
      <th>No</th><th>Nama</th><th>Objek Audit</th><th>Aspek</th><th>Nilai QA</th><th>Nilai Kadep</th><th>Rata-rata</th>
    </tr>
  </thead>
  <tbody>
    <?php 
    $no = 1;
    foreach ($data_qa as $row):
      $key = $row['nama'] . '||' . $row['aspek'];
      $nilai_qa = $row['nilai'];
      $nilai_kadep = $data_kadep[$key]['nilai'] ?? null;

      if ($nilai_qa !== null || $nilai_kadep !== null):
        $avg = null;
        if (is_numeric($nilai_qa) && is_numeric($nilai_kadep)) {
          $avg = number_format(($nilai_qa + $nilai_kadep) / 2, 2);
        } elseif (is_numeric($nilai_qa)) {
          $avg = number_format($nilai_qa, 2);
        } elseif (is_numeric($nilai_kadep)) {
          $avg = number_format($nilai_kadep, 2);
        }
    ?>
    <tr>
      <td><?= $no++ ?></td>
      <td><?= htmlspecialchars($row['nama']) ?></td>
      <td><?= htmlspecialchars($row['giat_audit']) ?></td>
      <td><?= htmlspecialchars($row['aspek']) ?></td>
      <td><?= $nilai_qa ?? '-' ?></td>
      <td><?= $nilai_kadep ?? '-' ?></td>
      <td><strong><?= $avg ?? '-' ?></strong></td>
    </tr>
    <?php endif; endforeach; ?>
  </tbody>
</table>
<?php endif; ?>

</body>
</html>
