<?php
session_start();
include 'koneksi.php';
require 'vendor/autoload.php';

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

$role = $_SESSION['role'] ?? '';
$unit_name = $_SESSION['unit_name'] ?? ''; // ✅ pastikan unit_name diset waktu login


// ================== Kirim Email ==================
if (isset($_GET['kirim_id'])) {
    if ($role === 'ka_unit' || $role === 'auditor') { // ✅ hanya ka_unit & auditor bisa kirim
        $id = intval($_GET['kirim_id']);
        $result = mysqli_query($conn, "SELECT * FROM solvia_reminders WHERE reminder_id = $id");
        $data = mysqli_fetch_assoc($result);

        if ($data) {
            $mail = new PHPMailer(true);
            try {
                $mail->isSMTP();
                $mail->Host       = 'smtp.gmail.com';
                $mail->SMTPAuth   = true;
                $mail->Username   = 'ndaaputri41@gmail.com';
                $mail->Password   = 'ozlqdguczwzoziol';
                $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
                $mail->Port       = 587;

                $mail->setFrom('ndaaputri41@gmail.com', 'Reminder Solvia');
                $mail->addAddress($data['pic_email']);

                $mail->isHTML(false);
                $mail->Subject = "Reminder Tindak Lanjut - No. LHAF " . $data['no_lhaf'];
                $mail->Body    = "Reminder tindak lanjut:\n\n"
                            . "No LHAF: " . $data['no_lhaf'] . "\n"
                            . "Observasi: " . $data['observasi'] . "\n"
                            . "Rekomendasi: " . $data['rekomendasi'] . "\n"
                            . "Target Penyelesaian: " . $data['target'] . "\n\n"
                            . "Mohon tindak lanjut segera.";

                $mail->send();
                echo "<script>alert('Reminder berhasil dikirim ke {$data['pic_email']}'); window.location='Reminder.php';</script>";
            } catch (Exception $e) {
                echo "<script>alert('Gagal mengirim email: {$mail->ErrorInfo}'); window.location='Reminder.php';</script>";
            }
            exit;
        }
    }
}

// ================== Hapus Reminder ==================
if (isset($_GET['hapus_ids']) && is_array($_GET['hapus_ids'])) {
    if ($role === 'ka_unit' || $role === 'auditor') {
        $ids = array_map('intval', $_GET['hapus_ids']);
        $in = implode(',', $ids);
        mysqli_query($conn, "DELETE FROM solvia_reminders WHERE reminder_id IN ($in)");
        echo "<script>alert('Reminder yang dipilih berhasil dihapus'); window.location='Reminder.php';</script>";
        exit;
    }
}

// ================== Import CSV ==================
if (isset($_POST['import'])) {
    if ($role === 'ka_unit' || $role === 'auditor') { // ✅ hanya ka_unit & auditor bisa import
        $file = $_FILES['file_csv']['tmp_name'];

        if (($handle = fopen($file, "r")) !== FALSE) {
            $row = 0;
            $user_id = $_SESSION['user_id']; // ✅ ambil id user dari login

            while (($data = fgetcsv($handle, 1000, ",")) !== FALSE) {
                if ($row == 0) { 
                    $row++; 
                    continue; // skip header
                }

                $cols = array_map(fn($v) => mysqli_real_escape_string($conn, $v), $data);

                $query = "
                    INSERT INTO solvia_reminders 
                        (no_lhaf, observasi, sebab, akibat, keterangan, no_rekomendasi, rekomendasi, tanggapan, tindak_lanjut, target, pic_sap, name_pers, dept1PIC, biro2PIC, email, status, keterangan_status, user_id, unit_name)
                    VALUES 
                        ('$cols[0]', '$cols[1]', '$cols[2]', '$cols[3]', '$cols[4]', '$cols[5]', '$cols[6]', '$cols[7]', '$cols[8]', '$cols[9]', '$cols[10]', '$cols[11]', '$cols[12]', '$cols[13]', '$cols[14]', '$cols[15]', '$cols[16]', '$user_id', '$unit_name')
                ";

                mysqli_query($conn, $query);
                $row++;
            }

            fclose($handle);
            echo "<script>alert('Import CSV berhasil!'); window.location='Reminder.php';</script>";
            exit;
        }
    }
}


// ================== Export CSV ==================
if (isset($_GET['export_csv'])) {
    if ($role === 'ka_unit' || $role === 'auditor') { // ✅ hanya ka_unit & auditor bisa export
        header('Content-Type: text/csv');
        header('Content-Disposition: attachment;filename=reminder_data.csv');

        $output = fopen('php://output', 'w');
        fputcsv($output, ['No LHAF', 'Observasi', 'Sebab', 'Akibat', 'Keterangan', 'No Rekomendasi', 'Rekomendasi', 'Tanggapan', 'Tindak Lanjut', 'Target', 'PIC SAP', 'name_pers', 'dept1PIC', 'biro2PIC', 'email', 'Status', 'Keterangan Status']);

        // Jika selected_ids dikirim
        if (isset($_GET['selected_ids']) && is_array($_GET['selected_ids'])) {
            $ids = array_map('intval', $_GET['selected_ids']);
            $in = implode(',', $ids);
            $query = "SELECT * FROM solvia_reminders WHERE reminder_id IN ($in)";
        } else {
            $query = "SELECT * FROM solvia_reminders";
        }

        $rows = mysqli_query($conn, $query);
        while ($row = mysqli_fetch_assoc($rows)) {
            fputcsv($output, [
                $row['no_lhaf'], $row['observasi'], $row['sebab'], $row['akibat'], $row['keterangan'],
                $row['no_rekomendasi'], $row['rekomendasi'], $row['tanggapan'], $row['tindak_lanjut'], $row['target'],
                $row['pic_sap'], $row['name_pers'], $row['dept1PIC'], $row['biro2PIC'], $row['email'], $row['status'], $row['keterangan_status']
            ]);
        }

        fclose($output);
        exit;
    }
}


// ================== Ambil Data Reminder Sesuai Role ==================
if ($role === 'ka_unit' || $role === 'auditor') {
    // hanya lihat sesuai unit_name
    $stmt = $conn->prepare("SELECT * FROM solvia_reminders WHERE unit_name = ? ORDER BY reminder_id DESC");
    $stmt->bind_param("s", $unit_name);
    $stmt->execute();
    $reminders = $stmt->get_result();
} elseif ($role === 'qa_audit_development' || $role === 'kadep') {
    // bisa lihat semua, tapi tidak CRUD
    $reminders = mysqli_query($conn, "SELECT * FROM solvia_reminders ORDER BY reminder_id DESC");
} else {
    // role lain (misalnya admin) bisa lihat semua
    $reminders = mysqli_query($conn, "SELECT * FROM solvia_reminders ORDER BY reminder_id DESC");
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Reminder MTL - Solvia</title>
    <style>
        * {
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            margin: 0;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background: #f0f0f0;
        }

        .top-bar {
            position: relative;
            width: 134%;
            left: 0;
            margin: 0;
            padding: 10px 40px;
            background-color: #6f8080ff;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }

        .top-bar-left {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .top-bar-right {
            display: flex;
            align-items: center;
        }

        .top-bar h2 {
            margin: 0;
            font-size: 18px;
        }

        .table-container {
            padding: 20px;
            flex: 1;
        }

        .button-groups {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            margin-bottom: 20px;
            gap: 30px;
        }

        .right-buttons {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }

        .new-reminder-btn,
        .back-btn {
            background-color: #2ed25f;
            color: white;
            padding: 10px 20px;
            font-size: 12px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            text-decoration: none;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .import-btn {
            background-color: #50d1ec;
        }

        .export-btn {
            background-color: #13c9c2;
        }

        .action-btn {
            padding: 10px 20px;
            font-size: 12px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            color: white;
        }

        .edit-btn {
            background-color: #38c979;
        }

        .send-btn {
            background-color: #13c9c2;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            overflow: hidden;
            border: 1px solid #000;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            font-size: 12px;
            text-align: center;
        }

        th {
            background-color: #b0dce9;
            font-size: 13px;
        }

        tr:nth-child(even) {
            background-color: #d9ffe4;
        }

        tr:nth-child(odd) {
            background-color: #f9f9f9;
        }

        @media screen and (max-width:768px) {
            .top-bar h2 {
                font-size: 16px;
            }

            table {
                font-size: 11px;
            }

            .top-bar-right {
                flex-direction: column;
                align-items: flex-start;
            }
        }
    </style>
    <script>
        function getSelectedReminder() {
            const checkboxes = document.querySelectorAll('input[name="selected_reminder"]:checked');
            if (checkboxes.length === 0) {
                alert('Pilih salah satu reminder terlebih dahulu.');
                return null;
            }
            return checkboxes[0].value;
        }

        function editReminder() {
            const id = getSelectedReminder();
            if (id) window.location.href = "Form Reminder.php?id=" + id;
        }

        function sendReminder() {
            const id = getSelectedReminder();
            if (id) window.location.href = "Reminder.php?kirim_id=" + id;
        }

        function deleteReminder() {
    const checkboxes = document.querySelectorAll('input[name="selected_reminder"]:checked');
    if (checkboxes.length === 0) {
        alert('Pilih minimal satu reminder untuk dihapus.');
        return;
    }

    if (!confirm("Yakin ingin menghapus reminder yang dipilih?")) return;

    const selectedIds = Array.from(checkboxes).map(cb => cb.value);
    const query = selectedIds.map(id => `hapus_ids[]=${encodeURIComponent(id)}`).join('&');
    window.location.href = `Reminder.php?${query}`;
}
        

        // Validasi export
        function exportSelectedCSV() {
    const checkboxes = document.querySelectorAll('input[name="selected_reminder"]:checked');
    if (checkboxes.length === 0) {
        alert('Pilih minimal satu reminder untuk diekspor.');
        return;
    }

    const selectedIds = Array.from(checkboxes).map(cb => cb.value);
    const query = selectedIds.map(id => `selected_ids[]=${encodeURIComponent(id)}`).join('&');
    window.location.href = `Reminder.php?export_csv=1&${query}`;
}

    </script>
</head>
<body>

<div class="top-bar">
    <div class="top-bar-left">
        <?php if ($role === 'ka_unit' || $role === 'auditor'): ?>
            <form method="POST" enctype="multipart/form-data" style="display:flex; gap:5px;">
                <input type="file" name="file_csv" accept=".csv" required>
                <button type="submit" name="import" class="new-reminder-btn import-btn">Import CSV</button>
            </form>

           <button type="button" onclick="exportSelectedCSV()" class="new-reminder-btn export-btn">Export CSV</button>
        <?php endif; ?>
    </div>
    <div class="top-bar-right">
        <a href="Dashboard.php" class="back-btn">Kembali</a>
    </div>
</div>

<div class="table-container">
    <div class="button-groups">
        <?php if ($role === 'ka_unit' || $role === 'auditor'): ?>
            <div class="right-buttons">
                <a href="Form Reminder.php" class="new-reminder-btn">New Reminder</a>
                <button onclick="editReminder()" class="action-btn edit-btn">Edit Reminder</button>
                <button onclick="deleteReminder()" class="action-btn" style="background-color:#f44336;">Hapus Reminder</button>
                <button onclick="sendReminder()" class="action-btn send-btn">Kirim Reminder</button>
            </div>
        <?php endif; ?>
    </div>

    <div style="display: flex; justify-content: center; margin-top: 20px;">
        <h2 style="margin: 0;"></h2>
    </div>

    <table>
        <thead>
        <tr>
            <?php if ($role === 'ka_unit' || $role === 'auditor'): ?>
            <th>Pilih</th>
            <?php endif; ?>
            <th>No</th>
            <th>No. LHAF</th>
            <th>Observasi</th>
            <th>Sebab</th>
            <th>Akibat</th>
            <th>Keterangan</th>
            <th>No. Rekomendasi</th>
            <th>Rekomendasi</th>
            <th>Tanggapan</th>
            <th>Tindak Lanjut</th>
            <th>Target</th>
            <th>PIC SAP</th>
            <th>PIC Nama</th>
            <th>Band 1 PIC</th>
            <th>Band 2 PIC</th>
            <th>PIC Email</th>
            <th>Status</th>
            <th>Keterangan</th>
            <th>Realisasi Selesai</th>
        </tr>
        </thead>
        <tbody>
        <?php $no=1; while($row=mysqli_fetch_assoc($reminders)): ?>
            <tr>
                <?php if ($role === 'ka_unit' || $role === 'auditor'): ?>
                <td><input type="checkbox" name="selected_reminder" value="<?= $row['reminder_id'] ?>"></td>
                <?php endif; ?>
                <td><?= $no++ ?></td>
                <td><?= htmlspecialchars($row['no_lhaf']) ?></td>
                <td><?= htmlspecialchars($row['observasi']) ?></td>
                <td><?= htmlspecialchars($row['sebab']) ?></td>
                <td><?= htmlspecialchars($row['akibat']) ?></td>
                <td><?= htmlspecialchars($row['keterangan']) ?></td>
                <td><?= htmlspecialchars($row['no_rekomendasi']) ?></td>
                <td><?= htmlspecialchars($row['rekomendasi']) ?></td>
                <td><?= htmlspecialchars($row['tanggapan']) ?></td>
                <td><?= htmlspecialchars($row['tindak_lanjut']) ?></td>
                <td><?= htmlspecialchars($row['target']) ?></td>
                <td><?= htmlspecialchars($row['pic_sap']) ?></td>
                <td><?= htmlspecialchars($row['name_pers']) ?></td>
                <td><?= htmlspecialchars($row['dept1PIC']) ?></td>
                <td><?= htmlspecialchars($row['biro2PIC']) ?></td>
                <td><?= htmlspecialchars($row['email']) ?></td>
                <td><?= htmlspecialchars($row['status']) ?></td>
                <td><?= htmlspecialchars($row['keterangan_status']) ?></td>
                <td><?= htmlspecialchars($row['realisasi_selesai']) ?></td>
            </tr>
        <?php endwhile; ?>
        </tbody>
    </table>
</div>

</body>
</html>
