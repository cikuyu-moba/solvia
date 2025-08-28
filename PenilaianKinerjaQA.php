<?php
session_start();

// Cek login
if (!isset($_SESSION['user_id']) || !isset($_SESSION['role'])) {
    header("Location: login.php");
    exit;
}

// Batasi akses hanya untuk role tertentu
if ($_SESSION['role'] !== 'kadep_audit') {
    echo "Akses ditolak: Anda tidak memiliki izin untuk membuka halaman ini.";
    exit;
}

include 'koneksi.php';

// Jika ada tombol tambah / back
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    if (isset($_POST["tambah"])) {
        header("Location: Form Penilaian.php");
        exit();
    }
    if (isset($_POST["back"])) {
        header("Location: Dashboard.php");
        exit();
    }
}

// Ambil data dari database
$result = mysqli_query($conn, "SELECT * FROM nilai_qa");
?>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Penilaian Kinerja QA Dan Audit Development</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      background: linear-gradient(to bottom right, rgba(30, 30, 31, 0.85), rgba(108, 111, 114, 0.85)),
        url('https://jurnalpost.com/wp-content/uploads/2023/11/Kantor-Semen-Tonasa.webp') no-repeat center center fixed;
      background-size: cover;
      color: #333;
      font-family: Arial, sans-serif;
    }
    .top-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      background-color: #8ad3f5;
      padding: 15px 20px;
      border-radius: 8px;
      margin: 20px;
    }
    .top-header h1 { margin: 0; font-size: 20px; }
    .top-header img { height: 40px; }
    .top-header-right button {
      background-color: #fff;
      border: none;
      padding: 6px 12px;
      border-radius: 5px;
      cursor: pointer;
    }
    h2 { text-align: center; color: #ffffff; }
    table {
      width: 95%;
      margin: 0 auto;
      border-collapse: collapse;
      background: #fff;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
      border-radius: 8px;
      overflow: hidden;
    }
    th, td {
      padding: 12px;
      text-align: center;
      border-bottom: 1px solid #ddd;
    }
    th { background-color: #e8f5fa; }
    .aksi-btn form { display: inline; }
    .aksi-btn button {
      margin: 2px;
      padding: 5px 10px;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      color: #fff;
    }
    .edit-btn { background-color: #4ca0af; }
    .hapus-btn { background-color: #f44336; }
    .tambah-btn {
      margin: 15px 40px;
      padding: 10px 20px;
      background-color: #2196f3;
      color: #fff;
      border: none;
      border-radius: 20px;
      cursor: pointer;
      float: right;
    }
  </style>
</head>
<body>

  <div class="top-header">
    <div style="display: flex; align-items: center; gap: 10px;">
      <img src="logo solvia.png" alt="Logo Solvia">
      <h1>Penilaian Kinerja QA Dan Audit Development</h1>
    </div>
    <div class="top-header-right">
      <form method="post">
        <button type="submit" name="back">Kembali</button>
      </form>
    </div>
  </div>

  <h2>Tabel Penilaian Kinerja</h2>

  <table>
    <thead>
      <tr>
        <th>No</th>
        <th>Nama</th>
        <th>Aspek Penilaian</th>
        <th>Poin Penilaian</th>
        <th>Skor</th>
        <th>Nilai</th> <!-- sebelumnya Bobot -->
        <th>Bobot (%)</th> <!-- sebelumnya Total -->
        <th>Aksi</th>
      </tr>
    </thead>
    <tbody>
      <?php $no=1; while($row = mysqli_fetch_assoc($result)): ?>
      <tr>
        <td><?= $no++ ?></td>
        <td><?= htmlspecialchars($row['nama']) ?></td>
        <td><?= htmlspecialchars($row['aspek']) ?></td>
        <td><?= htmlspecialchars($row['poin']) ?></td>
        <td><?= htmlspecialchars($row['skor']) ?></td>
        <td><?= htmlspecialchars($row['nilai']) ?></td> <!-- Nilai input manual -->
        <td><?= htmlspecialchars($row['bobot']) ?></td> <!-- Hasil akhir -->
        <td class="aksi-btn">
          <form action="Form Penilaian.php" method="get">
            <input type="hidden" name="edit" value="<?= $row['id'] ?>">
            <input type="hidden" name="tipe" value="qa">
            <button type="submit" class="edit-btn">Edit</button>
          </form>
          <form action="hapus_qaaudit.php" method="post" onsubmit="return confirm('Yakin ingin menghapus data ini?');">
            <input type="hidden" name="id" value="<?= $row['id'] ?>">
            <button type="submit" class="hapus-btn">Hapus</button>
          </form>
        </td>
      </tr>
      <?php endwhile; ?>
    </tbody>
  </table>

  <form method="post">
    <button class="tambah-btn" type="submit" name="tambah">Tambah Penilaian Baru</button>
  </form>

</body>
</html>
