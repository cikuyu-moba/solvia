<?php
session_start();
include 'koneksi.php';

$unit_name = $_SESSION['unit_name'] ?? ''; 

// Ambil data auditi untuk autofill
$auditis = [];
$result_auditi = mysqli_query($conn, "SELECT * FROM solvia_auditi");
while ($row = mysqli_fetch_assoc($result_auditi)) {
    $auditis[] = $row;
}

// Ambil data jika mode edit
$reminder = null;
if (isset($_GET['id'])) {
    $id = intval($_GET['id']);
    $result = mysqli_query($conn, "SELECT * FROM solvia_reminders WHERE reminder_id = $id");
    $reminder = mysqli_fetch_assoc($result);
}

// Proses simpan (insert/update)
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id = isset($_POST['reminder_id']) ? intval($_POST['reminder_id']) : null;
    $no_lha = mysqli_real_escape_string($conn, $_POST['lha_number']);
    $no_rekomendasi = mysqli_real_escape_string($conn, $_POST['no_rekomendasi']);
    $observasi = mysqli_real_escape_string($conn, $_POST['observasi']);
    $sebab = mysqli_real_escape_string($conn, $_POST['sebab']);
    $akibat = mysqli_real_escape_string($conn, $_POST['akibat']);
    $keterangan = mysqli_real_escape_string($conn, $_POST['keterangan']);
    $rekomendasi = mysqli_real_escape_string($conn, $_POST['rekomendasi']);
    $tanggapan = mysqli_real_escape_string($conn, $_POST['tanggapan']);
    $tindak_lanjut = mysqli_real_escape_string($conn, $_POST['tindak_lanjut']);
    $target = mysqli_real_escape_string($conn, $_POST['target_date']);
    $status = mysqli_real_escape_string($conn, $_POST['status']);
    $pic_sap = mysqli_real_escape_string($conn, $_POST['pic_sap']);
    $name_pers = mysqli_real_escape_string($conn, $_POST['name_pers']);
    $email = mysqli_real_escape_string($conn, $_POST['email']);
    $keterangan_status = mysqli_real_escape_string($conn, $_POST['tambahan_keterangan']);
    $reminder_frequency = mysqli_real_escape_string($conn, $_POST['reminder_frequency']);
    $dept1PIC = mysqli_real_escape_string($conn, $_POST['dept1PIC']);
    $biro2PIC = mysqli_real_escape_string($conn, $_POST['biro2PIC']);
    $start_date = !empty($_POST['start_date']) ? "'" . mysqli_real_escape_string($conn, $_POST['start_date']) . "'" : "NULL";
    $realisasi_selesai = !empty($_POST['realisasi_selesai']) ? "'" . mysqli_real_escape_string($conn, $_POST['realisasi_selesai']) . "'" : "NULL";

    if ($id) {
        $query = "UPDATE solvia_reminders SET
            no_lhaf='$no_lha',
            observasi='$observasi',
            sebab='$sebab',
            akibat='$akibat',
            keterangan='$keterangan',
            no_rekomendasi='$no_rekomendasi',
            rekomendasi='$rekomendasi',
            tanggapan='$tanggapan',
            tindak_lanjut='$tindak_lanjut',
            target='$target',
            pic_sap='$pic_sap',
            name_pers='$name_pers',
            dept1PIC='$dept1PIC',
            biro2PIC='$biro2PIC',
            email='$email',
            status='$status',
            keterangan_status='$keterangan_status',
            reminder_frequency='$reminder_frequency',
            start_date=$start_date,
            realisasi_selesai = $realisasi_selesai,
            unit_name='$unit_name'
            WHERE reminder_id = $id";
    } else {
        $query = "INSERT INTO solvia_reminders 
        (no_lhaf, observasi, sebab, akibat, keterangan, no_rekomendasi, rekomendasi, tanggapan, tindak_lanjut, target, pic_sap, name_pers, dept1PIC, biro2PIC, email, status, keterangan_status, reminder_frequency, start_date, last_reminded_at, unit_name)
        VALUES 
        ('$no_lha', '$observasi', '$sebab', '$akibat', '$keterangan', '$no_rekomendasi', '$rekomendasi', '$tanggapan', '$tindak_lanjut', '$target', '$pic_sap', '$name_pers', '$dept1PIC', '$biro2PIC', '$email', '$status', '$keterangan_status', '$reminder_frequency', $start_date, NULL, '$unit_name')";
    }

    if (mysqli_query($conn, $query)) {
        echo "<script>alert('Reminder berhasil disimpan!'); window.location='Reminder.php';</script>";
        exit;
    } else {
        echo "<script>alert('Gagal menyimpan data.'); window.location='Form Reminder.php';</script>";
        exit;
    }
}
?>


<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <title>Form Reminder - Solvia</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="stylesheet" href="Form Reminder.css" />
</head>
<body>

<header>
  <img src="logo solvia.png" alt="Logo Solvia" class="logo" />
  <?= $reminder ? 'EDIT REMINDER' : 'FORM REMINDER BARU' ?>
</header>

<div class="container">
  <h2><?= $reminder ? 'Edit Reminder' : 'Form Reminder Baru' ?></h2>
  <form method="POST">
    <?php if ($reminder): ?>
      <input type="hidden" name="reminder_id" value="<?= $reminder['reminder_id'] ?>">
    <?php endif; ?>

    <div class="row-2col">
      <div>
        <label>No. LHA</label>
        <input type="text" name="lha_number" required value="<?= $reminder['no_lhaf'] ?? '' ?>" />
      </div>
      <div>
        <label>No. Rekomendasi</label>
        <input type="text" name="no_rekomendasi" required value="<?= $reminder['no_rekomendasi'] ?? '' ?>" />
      </div>
    </div>

    <label>Observasi</label>
    <textarea name="observasi" required><?= $reminder['observasi'] ?? '' ?></textarea>

    <label>Sebab</label>
    <textarea name="sebab" required><?= $reminder['sebab'] ?? '' ?></textarea>

    <label>Akibat</label>
    <textarea name="akibat" required><?= $reminder['akibat'] ?? '' ?></textarea>

    <label>Keterangan</label>
    <textarea name="keterangan"><?= $reminder['keterangan'] ?? '' ?></textarea>

    <label>Rekomendasi</label>
    <textarea name="rekomendasi" required><?= $reminder['rekomendasi'] ?? '' ?></textarea>

    <label>Tanggapan</label>
    <textarea name="tanggapan"><?= $reminder['tanggapan'] ?? '' ?></textarea>

    <label>Tindak Lanjut</label>
    <textarea name="tindak_lanjut"><?= $reminder['tindak_lanjut'] ?? '' ?></textarea>

    <div class="row-2col">
      <div>
        <label>Target</label>
        <input type="date" name="target_date" required value="<?= $reminder['target'] ?? '' ?>" />
      </div>
      <div>
  <label>Status</label>
<select name="status" required>
  <?php
  $statuses = [
    'Open' => ['Open (BT)', 'Open (BJT)'],
    'In Progress' => [
      'BSC (JT)', 'BSU (JT)', 'TBS (JT)',
      'BSC (BJT)', 'BSU (BJT)', 'TBS (BJT)'
    ],
    'Closed',
    'Revoke',
    'Continuous Monitoring'
  ];

  foreach ($statuses as $key => $status) {
      if (is_array($status)) {
          echo "<optgroup label=\"$key\">";
          foreach ($status as $sub) {
              $selected = (isset($reminder['status']) && $reminder['status'] === $sub) ? 'selected' : '';
              echo "<option value=\"$sub\" $selected>$sub</option>";
          }
          echo "</optgroup>";
      } else {
          $selected = (isset($reminder['status']) && $reminder['status'] === $status) ? 'selected' : '';
          echo "<option value=\"$status\" $selected>$status</option>";
      }
  }
  ?>
</select>
    
</div>

    </div>

    <div class="row-2col">
      <div>
        <label>Nama PIC</label>
        <input list="auditi_list" name="name_pers" id="name_pers" value="<?= $reminder['name_pers'] ?? '' ?>" required />
        <datalist id="auditi_list">
          <?php foreach ($auditis as $a): ?>
            <option value="<?= $a['name_pers'] ?>"></option>
          <?php endforeach; ?>
        </datalist>
      </div>
      <div>
        <label>PIC SAP</label>
        <input type="text" name="pic_sap" id="pic_sap" value="<?= $reminder['pic_sap'] ?? '' ?>" readonly />
      </div>
    </div>

    <div class="row-2col">
      <div>
        <label>Unit Kerja Band 1 PIC </label>
        <input type="text" name="dept1PIC" id="dept1PIC" value="<?= $reminder['dept1PIC'] ?? '' ?>" readonly />
      </div>
      <div>
        <label>Unit Kerja Band 2 PIC </label>
        <input type="text" name="biro2PIC" id="biro2PIC" value="<?= $reminder['biro2PIC'] ?? '' ?>" readonly />
      </div>
    </div>

    <label>Email PIC</label>
    <input type="email" name="email" id="email" value="<?= $reminder['email'] ?? '' ?>" readonly />

    <label>Keterangan Status</label>
    <textarea name="tambahan_keterangan"><?= $reminder['keterangan_status'] ?? '' ?></textarea>

    <label>Frekuensi Reminder</label>
    <select name="reminder_frequency">
      <?php
      $frekuensi = ['none' => 'Tidak dijadwalkan', 'daily' => 'Setiap Hari', 'weekly' => 'Setiap Minggu', 'monthly' => 'Setiap Bulan'];
      foreach ($frekuensi as $value => $label) {
          $selected = (isset($reminder['reminder_frequency']) && $reminder['reminder_frequency'] === $value) ? 'selected' : '';
          echo "<option value=\"$value\" $selected>$label</option>";
      }
      ?>
    </select>

    <label>Tanggal Mulai Kirim Reminder</label>
    <input type="date" name="start_date" value="<?= $reminder['start_date'] ?? '' ?>" />

    <label>Realisasi Reminder Selesai</label>
    <input type="date" name="realisasi_selesai" value="<?= $reminder['realisasi_selesai'] ?? '' ?>" />

    <div class="button-group">
      <button type="submit" class="btn">Simpan</button>
      <button type="reset" class="btn btn-reset">Batal</button>
      <button type="button" class="btn btn-back" onclick="window.history.back()">Kembali</button>
    </div>
  </form>
</div>

<script>
const auditiData = <?= json_encode($auditis) ?>;

document.getElementById('name_pers').addEventListener('input', function () {
    const input = this.value.toLowerCase();
    const selected = auditiData.find(a => a.name_pers.toLowerCase() === input);
    if (selected) {
        document.getElementById('pic_sap').value = selected.pic_sap;
        document.getElementById('dept1PIC').value = selected.dept1PIC;
        document.getElementById('biro2PIC').value = selected.biro2PIC;
        document.getElementById('email').value = selected.email;
    }
});
</script>

</body>
</html>
