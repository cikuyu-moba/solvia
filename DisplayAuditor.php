<?php
session_start();
include 'koneksi.php';

// Pastikan user sudah login
if (!isset($_SESSION['full_name']) || !isset($_SESSION['role'])) {
    die("Akses ditolak. Silakan login terlebih dahulu.");
}
$role_session = $_SESSION['role'];
$unit_name_session = $_SESSION['unit_name'] ?? '';
$nama_session = $_SESSION['full_name'];

// Mapping unit name ke nama tabel
$tabel_mapping = [
    'Akuntansi & Keuangan' => 'nilai_auditor_keuangan',
    'Teknik & Operasi' => 'nilai_auditor_teknik',
    'Sistem Manajemen & Lingkungan' => 'nilai_auditor_manajemen',
    'Komersial & Tata Kelola' => 'nilai_auditor_komersial',
];

// Mapping unit name ke tabel QA
$tabel_mapping_qa = [
    'Akuntansi & Keuangan' => 'nilai_auditor_keuangan_qa',
    'Teknik & Operasi' => 'nilai_auditor_teknik_qa',
    'Sistem Manajemen & Lingkungan' => 'nilai_auditor_manajemen_qa',
    'Komersial & Tata Kelola' => 'nilai_auditor_komersial_qa',
];

$unit_key = trim($unit_name_session);
$tabel = $tabel_mapping[$unit_key] ?? '';
$tabel_qa = $tabel_mapping_qa[$unit_key] ?? '';

// Inisialisasi variabel
$auditor_dipilih = '';
$unit_dipilih = '';
$giat_dipilih = $_POST['giat_audit'] ?? '';

if ($role_session === 'kadep_audit') {
    $unit_dipilih = $_POST['unit'] ?? '';
    $auditor_dipilih = $_POST['nama'] ?? '';

    if ($unit_dipilih && $auditor_dipilih) {
        $tabel = $tabel_mapping[$unit_dipilih] ?? '';
        $tabel_qa = $tabel_mapping_qa[$unit_dipilih] ?? '';
        $nama_session = $auditor_dipilih; // Kadep bisa pilih nama auditor
    }
} else {
    // Auditor hanya bisa lihat dirinya sendiri
    $unit_dipilih = trim($unit_name_session);
    $tabel = $tabel_mapping[$unit_dipilih] ?? '';
    $tabel_qa = $tabel_mapping_qa[$unit_dipilih] ?? '';
    $auditor_dipilih = $nama_session;
}

// Ambil daftar giat (objek audit)
$daftar_giat = [];
if (!empty($tabel)) {
    $sql_giat = "SELECT DISTINCT giat_audit FROM $tabel WHERE nama = ?";
    $stmt_giat = $conn->prepare($sql_giat);
    $stmt_giat->bind_param("s", $nama_session);
    $stmt_giat->execute();
    $result_giat = $stmt_giat->get_result();
    while ($row = $result_giat->fetch_assoc()) {
        if (!empty($row['giat_audit'])) {
            $daftar_giat[] = $row['giat_audit'];
        }
    }
    $stmt_giat->close();
}

$nilai_per_kegiatan = [];

// Ambil nilai dari Ka Unit
if (!empty($tabel)) {
    if ($giat_dipilih) {
        $stmt = $conn->prepare("SELECT poin, nilai, role_penilai FROM $tabel WHERE nama = ? AND giat_audit = ?");
        $stmt->bind_param("ss", $nama_session, $giat_dipilih);
    } else {
        $stmt = $conn->prepare("SELECT poin, nilai, role_penilai FROM $tabel WHERE nama = ?");
        $stmt->bind_param("s", $nama_session);
    }
    $stmt->execute();
    $result = $stmt->get_result();
    while ($row = $result->fetch_assoc()) {
        $kegiatan = strtolower(trim($row['poin']));
        $role = strtolower(str_replace(' ', '_', trim($row['role_penilai'])));
        $nilai_per_kegiatan[$kegiatan][$role] = $row['nilai'];
    }
    $stmt->close();
}

// Ambil nilai dari QA Audit Development
if (!empty($tabel_qa)) {
    if ($giat_dipilih) {
        $stmt2 = $conn->prepare("SELECT poin, nilai FROM $tabel_qa WHERE nama = ? AND giat_audit = ?");
        $stmt2->bind_param("ss", $nama_session, $giat_dipilih);
    } else {
        $stmt2 = $conn->prepare("SELECT poin, nilai FROM $tabel_qa WHERE nama = ?");
        $stmt2->bind_param("s", $nama_session);
    }
    $stmt2->execute();
    $result2 = $stmt2->get_result();
    while ($row = $result2->fetch_assoc()) {
        $kegiatan = strtolower(trim($row['poin']));
        $nilai_per_kegiatan[$kegiatan]['qa_audit_development'] = $row['nilai'];
    }
    $stmt2->close();
}

// Ambil daftar nama auditor (untuk kadep)
$daftar_nama = [];
if ($role_session === 'kadep_audit' && $unit_dipilih && isset($tabel_mapping[$unit_dipilih])) {
    $tabel_lookup = $tabel_mapping[$unit_dipilih];
    $sql_nama = "SELECT DISTINCT nama FROM $tabel_lookup ORDER BY nama ASC";
    $result_nama = $conn->query($sql_nama);
    while ($row = $result_nama->fetch_assoc()) {
        $daftar_nama[] = $row['nama'];
    }
}

// Daftar aspek penilaian
$aspek_penilaian = [
    [
        "judul" => "1. Kepatuhan terhadap Metodologi dan Standar Audit",
        "bobot" => 30,
        "kegiatan" => [
            ["no" => 1, "nama" => "Review Dokumentasi", "skor" => 100],
            ["no" => 2, "nama" => "Observasi Langsung", "skor" => 100],
        ]
    ],
    [
        "judul" => "2. Monitoring Penyelesaian Audit (Ketepatan Waktu)",
        "bobot" => 25,
        "kegiatan" => [
            ["no" => 1, "nama" => "Opening Meeting", "skor" => 100],
            ["no" => 2, "nama" => "Review IC", "skor" => 100],
            ["no" => 3, "nama" => "KKA", "skor" => 100],
        ]
    ],
    [
        "judul" => "3. Kualitas Temuan dan Rekomendasi Audit",
        "bobot" => 20,
        "kegiatan" => [
            ["no" => 1, "nama" => "Temuan Audit yang Relevan", "skor" => 100],
            ["no" => 2, "nama" => "Rekomendasi Tindakan Korektif", "skor" => 100],
        ]
    ],
    [
        "judul" => "4. Komunikasi dan Pelaporan Audit",
        "bobot" => 15,
        "kegiatan" => [
            ["no" => 1, "nama" => "Diskusi dengan Auditee", "skor" => 100],
            ["no" => 2, "nama" => "Penyusunan Laporan Audit", "skor" => 100],
        ]
    ],
    [
        "judul" => "5. Kepatuhan terhadap Etika dan Independensi",
        "bobot" => 10,
        "kegiatan" => [
            ["no" => 1, "nama" => "Menjaga Kerahasiaan Data", "skor" => 100],
            ["no" => 2, "nama" => "Bebas dari Konflik Kepentingan", "skor" => 100],
        ]
    ],
];
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Penilaian Auditor - Solvia</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background: #f4f4f4;
        }
        .header {
            background: #000;
            color: #fff;
            padding: 16px 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h2 {
            margin: 0;
            font-size: 22px;
        }
        .back-button {
            background: #ffffff;
            color: #000;
            padding: 8px 14px;
            border: none;
            border-radius: 4px;
            font-weight: bold;
            text-decoration: none;
        }
        .container {
            padding: 30px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
            background: #fff;
        }
        th, td {
            border: 1px solid #aaa;
            padding: 8px 12px;
            text-align: center;
        }
        th {
            background: #2980b9;
            color: #fff;
        }
        tr:nth-child(even) {
            background: #f0f0f0;
        }
        .summary {
            background: #dff0d8;
            font-weight: bold;
        }
        h3 {
            color: #2c3e50;
            margin-top: 40px;
        }
        form {
            margin-bottom: 20px;
        }
        select, button {
            padding: 8px;
            margin-right: 10px;
            font-size: 14px;
        }
    </style>
</head>
<body>
<div class="header">
    <h2>Penilaian Auditor Berdasarkan Aspek</h2>
    <a class="back-button" href="Dashboard.php">&larr; Kembali</a>
</div>

<div class="container">
    <?php if ($role_session === 'kadep_audit'): ?>
        <form method="post">
            <label for="unit">Pilih Unit:</label>
            <select name="unit" id="unit" onchange="this.form.submit()">
                <option value="">-- Pilih Unit --</option>
                <?php foreach ($tabel_mapping as $unit => $tbl): ?>
                    <option value="<?= htmlspecialchars($unit) ?>" <?= $unit === $unit_dipilih ? 'selected' : '' ?>>
                        <?= $unit ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <label for="nama">Pilih Auditor:</label>
            <select name="nama" id="nama">
                <option value="">-- Pilih Auditor --</option>
                <?php foreach ($daftar_nama as $nama): ?>
                    <option value="<?= htmlspecialchars($nama) ?>" <?= $nama === $auditor_dipilih ? 'selected' : '' ?>>
                        <?= $nama ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <button type="submit">Tampilkan</button>
        </form>

        <?php if ($unit_dipilih && !$auditor_dipilih): ?>
            <p><strong>Silakan pilih auditor untuk melihat hasil penilaian.</strong></p>
        <?php endif; ?>
    <?php endif; ?>

    <!-- Filter Objek Audit (Muncul untuk Auditor & Kadep Audit jika sudah pilih auditor) -->
    <?php if (!empty($daftar_giat) && ($role_session === 'auditor' || ($role_session === 'kadep_audit' && $auditor_dipilih))): ?>
        <form method="post">
            <!-- Kirim ulang unit + auditor biar ga hilang -->
            <?php if ($role_session === 'kadep_audit'): ?>
                <input type="hidden" name="unit" value="<?= htmlspecialchars($unit_dipilih) ?>">
                <input type="hidden" name="nama" value="<?= htmlspecialchars($auditor_dipilih) ?>">
            <?php endif; ?>

            <label for="giat_audit"></label>
            <select name="giat_audit" id="giat_audit" onchange="this.form.submit()">
                <option value="">-- Semua Objek Audit --</option>
                <?php foreach ($daftar_giat as $giat): ?>
                    <option value="<?= htmlspecialchars($giat) ?>" <?= $giat === $giat_dipilih ? 'selected' : '' ?>>
                        <?= $giat ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </form>
    <?php endif; ?>

    <?php if (!empty($nilai_per_kegiatan)): ?>
        <h3>Menampilkan penilaian untuk: <?= htmlspecialchars($nama_session) ?></h3>
        <?php foreach ($aspek_penilaian as $aspek): ?>
            <h3><?= htmlspecialchars($aspek['judul']) ?></h3>
            <table>
                <thead>
                <tr>
                    <th>No</th>
                    <th>Kegiatan</th>
                    <th>Skor Maksimum</th>
                    <th>Nilai Rata-rata</th>
                </tr>
                </thead>
                <tbody>
                <?php
                $jumlah_nilai = 0;
                $jumlah_diisi = 0;
                foreach ($aspek['kegiatan'] as $k):
                    $kegiatan = strtolower(trim($k['nama']));
                    $nilai_ka = $nilai_per_kegiatan[$kegiatan]['ka_unit'] ?? null;
                    $nilai_qa = $nilai_per_kegiatan[$kegiatan]['qa_audit_development'] ?? null;


                    if (is_numeric($nilai_ka) && is_numeric($nilai_qa)) {
                        $nilai_rata = round(($nilai_ka + $nilai_qa) / 2, 2);
                    } elseif (is_numeric($nilai_ka)) {
                        $nilai_rata = $nilai_ka;
                    } elseif (is_numeric($nilai_qa)) {
                        $nilai_rata = $nilai_qa;
                    } else {
                        $nilai_rata = '';
                    }

                    if ($nilai_rata !== '') {
                        $jumlah_nilai += $nilai_rata;
                        $jumlah_diisi++;
                    }
                    ?>
                    <tr>
                        <td><?= $k['no'] ?></td>
                        <td style="text-align:left;"><?= htmlspecialchars($kegiatan) ?></td>
                        <td><?= $k['skor'] ?></td>
                        <td><?= $nilai_rata !== '' ? $nilai_rata : '-' ?></td>
                    </tr>
                <?php endforeach; ?>

                <?php
                $avg = $jumlah_diisi > 0 ? round($jumlah_nilai / $jumlah_diisi, 2) : '';
                $bobot_total = $avg !== '' ? round($avg * $aspek['bobot'] / 100, 2) . "%" : '-';
                ?>
                <tr class="summary">
                    <td colspan="3">Rata-rata Nilai</td>
                    <td><?= $avg !== '' ? $avg : '-' ?></td>
                </tr>
                <tr class="summary">
                    <td colspan="3">Bobot Total (<?= $aspek['bobot'] ?>%)</td>
                    <td><?= $bobot_total ?></td>
                </tr>
                </tbody>
            </table>
        <?php endforeach; ?>
    <?php elseif ($role_session === 'kadep_audit' && $_SERVER['REQUEST_METHOD'] === 'POST' && $auditor_dipilih): ?>
        <p><strong>Data tidak ditemukan untuk auditor yang dipilih.</strong></p>
    <?php endif; ?>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://html2canvas.hertzen.com/dist/html2canvas.min.js"></script>
<script>
    function exportPDF() {
        const { jsPDF } = window.jspdf;
        let doc = new jsPDF('p', 'pt', 'a4');
        
        html2canvas(document.querySelector(".container")).then(canvas => {
            const imgData = canvas.toDataURL('image/png');
            const imgProps= doc.getImageProperties(imgData);
            const pdfWidth = doc.internal.pageSize.getWidth();
            const pdfHeight = (imgProps.height * pdfWidth) / imgProps.width;
            doc.addImage(imgData, 'PNG', 0, 0, pdfWidth, pdfHeight);
            doc.save("penilaian_auditor.pdf");
        });
    }
</script>

<button onclick="exportPDF()">📄 Export PDF</button>

</div>
</body>
</html>
