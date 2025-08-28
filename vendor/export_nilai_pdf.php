<?php
require 'vendor/autoload.php'; // pastikan DomPDF sudah di-install
include 'koneksi.php';

use Dompdf\Dompdf;
use Dompdf\Options;

$id = $_GET['id'] ?? 0;
$unit_name = $_SESSION['unit_name'] ?? $_GET['unit_name'] ?? '';

$tabel_mapping = [
    'keuangan' => 'nilai_auditor_keuangan',
    'teknik' => 'nilai_auditor_teknik',
    'manajemen' => 'nilai_auditor_manajemen',
    'komersial' => 'nilai_auditor_komersial',
];
$tabel = $tabel_mapping[strtolower($unit_name)];

$query = "SELECT nilai, role_penilai, kegiatan FROM $tabel WHERE id = ?";
$stmt = $conn->prepare($query);
$stmt->bind_param("i", $id);
$stmt->execute();
$result = $stmt->get_result();

$nilai_per_kegiatan = [];
while ($row = $result->fetch_assoc()) {
    $role = $row['role_penilai'];
    $kegiatan = $row['kegiatan'];
    $nilai_per_kegiatan[$kegiatan][$role] = $row['nilai'];
}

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
];

ob_start();
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Export PDF</title>
    <style>
        body { font-family: Arial, sans-serif; font-size: 12px; }
        h2 { background: #000; color: #fff; padding: 8px; text-align: center; }
        h3 { margin-top: 20px; color: #333; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { border: 1px solid #555; padding: 6px; text-align: center; }
        th { background: #2980b9; color: white; }
        .summary { background: #eee; font-weight: bold; }
    </style>
</head>
<body>
    <h2>Penilaian Auditor Berdasarkan Aspek</h2>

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
                    $kegiatan = $k['nama'];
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
                        <td><?= $nilai_rata !== '' ? $nilai_rata : '' ?></td>
                    </tr>
                <?php endforeach; ?>
                <?php
                    $avg = $jumlah_diisi > 0 ? round($jumlah_nilai / $jumlah_diisi, 2) : '';
                    $bobot_total = $avg !== '' ? round($avg * $aspek['bobot'] / 100, 2) . "%" : '';
                ?>
                <tr class="summary">
                    <td colspan="3">Rata-rata Nilai</td>
                    <td><?= $avg ?></td>
                </tr>
                <tr class="summary">
                    <td colspan="3">Bobot Total (<?= $aspek['bobot'] ?>%)</td>
                    <td><?= $bobot_total ?></td>
                </tr>
            </tbody>
        </table>
    <?php endforeach; ?>
</body>
</html>
<?php
$html = ob_get_clean();

$options = new Options();
$options->set('isHtml5ParserEnabled', true);
$options->set('defaultFont', 'Arial');

$dompdf = new Dompdf($options);
$dompdf->loadHtml($html);
$dompdf->setPaper('A4', 'portrait');
$dompdf->render();
$dompdf->stream("penilaian_auditor.pdf", ["Attachment" => false]);
exit;
?>
