<?php
session_start();
include 'koneksi.php';

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit;
}

$tahun   = $_GET['tahun']      ?? '';
$bulan   = $_GET['bulan']      ?? '';
$unit    = $_GET['unit_name']  ?? '';
$auditor = $_GET['auditor']    ?? '';

if (empty($auditor)) {
    echo "Parameter auditor tidak boleh kosong.";
    exit;
}


// --- Fungsi mapping unit ke nama tabel utama ---
function getNamaTabel($unit) {
    $unit = strtolower(trim($unit));
    return match ($unit) {
        'akuntansi & keuangan'          => 'nilai_auditor_keuangan',
        'komersial & tata kelola'       => 'nilai_auditor_komersial',
        'sistem manajemen & lingkungan' => 'nilai_auditor_manajemen',
        'teknik & operasi'              => 'nilai_auditor_teknik',
        default => null
    };
}

// Mapping unit ke nama tabel utama
$tabel_mapping = [
    'akuntansi & keuangan'          => 'nilai_auditor_keuangan',
    'teknik & operasi'              => 'nilai_auditor_teknik',
    'sistem manajemen & lingkungan' => 'nilai_auditor_manajemen',
    'komersial & tata kelola'       => 'nilai_auditor_komersial',
];

$nama_tabel    = null;
$nama_tabel_qa = null;

if (!empty($unit)) {
    $unit_key = strtolower(trim($unit));
    if (isset($tabel_mapping[$unit_key])) {
        $nama_tabel    = $tabel_mapping[$unit_key];
        $nama_tabel_qa = $nama_tabel . "_qa";
    }
}

// --- Definisi tabel utama (punya kolom foto) ---
$main_tables = [
    "nilai_auditor_keuangan",
    "nilai_auditor_teknik",
    "nilai_auditor_manajemen",
    "nilai_auditor_komersial",
];

// --- Definisi semua tabel (untuk nilai & giat) ---
$union_tables = [
    "nilai_auditor_keuangan",
    "nilai_auditor_teknik",
    "nilai_auditor_manajemen",
    "nilai_auditor_komersial",
    "nilai_auditor_keuangan_qa",
    "nilai_auditor_teknik_qa",
    "nilai_auditor_manajemen_qa",
    "nilai_auditor_komersial_qa",
];

// --- Ambil foto & nama auditor dari tabel utama saja ---
$foto = '';
$namaLengkap = $auditor;

foreach ($main_tables as $tbl) {
    $sqlAuditorInfo = "
        SELECT nama, foto 
        FROM $tbl 
        WHERE nama = '" . mysqli_real_escape_string($conn, $auditor) . "' 
        AND deleted_at IS NULL
        LIMIT 1
    ";
    $result_auditor = mysqli_query($conn, $sqlAuditorInfo);
    if ($result_auditor && mysqli_num_rows($result_auditor) > 0) {
        $dataAuditor  = mysqli_fetch_assoc($result_auditor);
        $foto         = $dataAuditor['foto'] ?? '';
        $namaLengkap  = $dataAuditor['nama'] ?? $auditor;
        break; // cukup ambil sekali
    }
}

$folder_foto = "foto_auditor/";
$foto_path   = __DIR__ . '/' . $folder_foto . $foto;
$foto_src    = (file_exists($foto_path) && !empty($foto)) ? $folder_foto . $foto : 'https://via.placeholder.com/600';

// --- Aspek penilaian ---
$aspek_penilaian = [
    "1. Kepatuhan terhadap Metodologi dan Standar Audit" => ["bobot"=>30,"poin"=>["Review Dokumentasi","Observasi Langsung"]],
    "2. Monitoring Penyelesaian Audit (Ketepatan Waktu)" => ["bobot"=>25,"poin"=>["Opening Meeting","Review IC","KKA","Review KKA","Draft LHAP","Klarifikasi Hasil Audit","LHAF"]],
    "3. Kualitas Temuan dan Rekomendasi Audit"          => ["bobot"=>25,"poin"=>["Efektivitas dan Efisiensi","Pengendalian Internal","Kepatuhan Terhadap Regulasi","Breakthrough (Terobosan dan Inovasi"]],
    "4. Respons Terhadap Umpan Balik Auditee"           => ["bobot"=>10,"poin"=>["Hasil Penilaian Auditee/Stakeholder"]],
    "5. Kolaborasi Tim dan Kontribusi Pengembangan Audit"=> ["bobot"=>10,"poin"=>["Penilaian Atasan Langsung","Penilaian Atasan Tidak Langsung"]]
];

// --- Ambil daftar giat_audit distinct dari semua tabel ---
$giat_list = [];
$queryGiat = [];
foreach ($union_tables as $tbl) {
    $queryGiat[] = "SELECT DISTINCT giat_audit FROM $tbl WHERE deleted_at IS NULL";
}
$sqlGiat = implode(" UNION ", $queryGiat) . " ORDER BY giat_audit ASC";
$resGiat = mysqli_query($conn, $sqlGiat);
while ($row = mysqli_fetch_assoc($resGiat)) {
    if (!empty($row['giat_audit'])) {
        $giat_list[] = $row['giat_audit'];
    }
}

$giat_selected = $_GET['giat_audit'] ?? '';
$nama_tabel    = getNamaTabel($unit);

// --- Ambil data enum giat_audit ---
$giat_audit_options = [];
if ($nama_tabel) {
    $result_enum = mysqli_query($conn, "SHOW COLUMNS FROM `$nama_tabel` LIKE 'giat_audit'");
    if ($result_enum) {
        $row_enum = mysqli_fetch_assoc($result_enum);
        if (preg_match("/^enum\('(.*)'\)$/", $row_enum['Type'], $matches)) {
            $giat_audit_options = explode("','", $matches[1]);
        }
    }
}

// --- Ambil daftar auditor dari semua tabel ---
$auditor_list = [];
$queryAuditor = [];
foreach ($union_tables as $tbl) {
    $queryAuditor[] = "SELECT DISTINCT nama FROM $tbl WHERE deleted_at IS NULL";
}
$sqlAuditor = implode(" UNION ", $queryAuditor) . " ORDER BY nama ASC";
$resAuditor = mysqli_query($conn, $sqlAuditor);
while ($row = mysqli_fetch_assoc($resAuditor)) {
    if (!empty($row['nama'])) {
        $auditor_list[] = $row['nama'];
    }
}

// --- Union Query nilai (tanpa kolom foto) ---
$unionQueryParts = [];
foreach ($union_tables as $table) {
    $unionQueryParts[] = "
        SELECT nama, aspek, poin, nilai, role_penilai, created_at, giat_audit
        FROM $table
        WHERE deleted_at IS NULL
    ";
}
$unionQuery = implode("\nUNION ALL\n", $unionQueryParts);

// --- Filter ---
$where = [];
$where[] = "nama = '" . mysqli_real_escape_string($conn, $auditor) . "'";
if (!empty($tahun)) $where[] = "YEAR(created_at) = '" . intval($tahun) . "'";
if (!empty($bulan)) $where[] = "MONTH(created_at) = '" . intval($bulan) . "'";
if (!empty($giat_selected)) {
    $where[] = "giat_audit = '" . mysqli_real_escape_string($conn, $giat_selected) . "'";
}
$where_sql = 'WHERE ' . implode(' AND ', $where);

// --- Ambil nilai ---
$query  = "SELECT aspek, poin, role_penilai, nilai FROM ($unionQuery) AS gabungan $where_sql";
$result = mysqli_query($conn, $query);
if (!$result) {
    echo "Query error: " . mysqli_error($conn);
    exit;
}

$nilai_per_kegiatan = [];
while ($row = mysqli_fetch_assoc($result)) {
    $aspek = $row['aspek'];
    $poin  = $row['poin'];
    $role  = $row['role_penilai'];
    $nilai = is_numeric($row['nilai']) ? floatval($row['nilai']) : null;
    if ($nilai !== null) {
        $nilai_per_kegiatan[$aspek][$poin][$role] = $nilai;
    }
}

// --- Hitung skor per aspek ---
$aspek_data = [];
foreach ($aspek_penilaian as $judul_aspek => $detail) {
    $poin_list = $detail['poin'];
    $bobot     = $detail['bobot'];
    $jumlah_nilai = 0;
    $jumlah_poin_dinilai = 0;

    foreach ($poin_list as $poin) {
        if (isset($nilai_per_kegiatan[$judul_aspek][$poin])) {
            $penilai = $nilai_per_kegiatan[$judul_aspek][$poin];
            $rata = null;

            $nilai_ka = $penilai['ka_unit'] ?? null;
            $nilai_qa = $penilai['qa_audit_development'] ?? null;

            if (is_numeric($nilai_ka) && is_numeric($nilai_qa)) {
                $rata = ($nilai_ka + $nilai_qa) / 2;
            } elseif (is_numeric($nilai_ka)) {
                $rata = $nilai_ka;
            } elseif (is_numeric($nilai_qa)) {
                $rata = $nilai_qa;
            }

            if ($rata !== null) {
                $jumlah_nilai += $rata;
                $jumlah_poin_dinilai++;
            }
        }
    }

    $rata_aspek = $jumlah_poin_dinilai > 0 ? $jumlah_nilai / $jumlah_poin_dinilai : 0;
    $skor_akhir = round($rata_aspek * ($bobot / 100), 2);
    $aspek_data[$judul_aspek] = $skor_akhir;
}

// --- Siapkan data untuk grafik ---
$ordered_labels = array_keys($aspek_penilaian);
$ordered_values = [];
foreach ($ordered_labels as $label) {
    $ordered_values[] = $aspek_data[$label] ?? 0;
}

$totalSkor = array_sum($ordered_values);
$label_js  = json_encode($ordered_labels);
$data_js   = json_encode($ordered_values);
?>


<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Nilai Individu - <?= htmlspecialchars($namaLengkap) ?></title>
<style>
    :root{
        --accent-1:#81f0df;
        --accent-2:#2a4374;
    }
    *{box-sizing:border-box}
    body{
        margin:0;
        padding:0;
        font-family:'Segoe UI',sans-serif;
        color:#fff;
        background:#000;
        overflow-x:hidden;
    }
    /* Video background */
    #bg-video{
        position:fixed;
        top:0;left:0;
        min-width:100%;
        min-height:100%;
        z-index:-2;
        object-fit:cover;
    }
    /* Overlay gelap */
    body::before{
        content:"";
        position:fixed;
        inset:0;
        background:rgba(0,0,0,.5);
        z-index:-1;
    }

    /* Layout utama */
    .container{
        display:flex;
        flex-direction:row;
        height:100vh;
        position:relative;
        z-index:1;
        gap:2vw;
        padding-right:38vw; /* beri ruang untuk foto melayang di kanan */
    }
    .left-pane{
        flex:1;
        padding:40px;
        background:transparent;
        color:#fff;
    }

    /* Kartu info di kanan tanpa gambar (gambar dipisah & melayang) */
    .right-pane{
        position:absolute;
        right:3vw;
        bottom:4vh;
        width:min(34vw,520px);
        background:rgba(0,0,0,.35);
        backdrop-filter: blur(6px);
        color:#fff;
        display:flex;
        align-items:center;
        justify-content:center;
        flex-direction:column;
        padding:22px 24px;
        border-radius:14px;
        box-shadow:0 15px 35px rgba(0,0,0,.45);
        border:1px solid rgba(255,255,255,.12);
    }
    .info{ text-align:center; }
    h2{ margin:0 0 12px 0; }

    canvas.chart{
        max-width:100%;
        height:auto;
        background:transparent;
    }
    .btn-back{
        position: fixed;
        top: 20px;
        right: 20px;
        padding: 12px 20px;
        background: var(--accent-1);
        color: #0b1b35;
        text-decoration: none;
        font-weight: bold;
        border-radius: 8px;
        box-shadow: 0 3px 10px rgba(0,0,0,.25);
        border: 0;
        display: inline-block;
        z-index: 999;
    }
    .btn-back:hover{ background:#f8fafa; }

    .chart-wrapper{
        display:flex;
        flex-direction:column;
        gap:36px;
    }
    .chart-box{ flex:1; min-width:300px; background:transparent; }
    #totalChart{ max-width:220px; margin:0 auto; }

    .floating-photo {
    position: fixed;
    right: 5vw;
    top: 50%;
    transform: translateY(-50%);
    width: min(36vw, 520px);
    z-index: 2;
    pointer-events: none;
    animation: floatY 8s ease-in-out infinite;
    text-align: center;
    }

.floating-photo img {
    width: 80%;
    height: auto;
    display: block;
    -webkit-mask-image: radial-gradient(circle at 50% 50%, rgba(0,0,0,1) 62%, rgba(0,0,0,0) 78%);
    mask-image: radial-gradient(circle at 50% 50%, rgba(0,0,0,1) 62%, rgba(0,0,0,0) 78%);
    filter: drop-shadow(0 25px 35px rgba(0,0,0,.55));
    object-fit: cover;
    margin: 0 auto; /* pastikan foto benar2 center */
}

.floating-photo .auditor-name {
    position: absolute;
    bottom: -20px; /* atur jarak di bawah foto */
    left: 50%;
    transform: translateX(-50%);
    font-size: 1.3rem;
    font-weight: 600;
    color: #fff;
    text-shadow: 0 3px 8px rgba(0,0,0,0.6);
    white-space: nowrap;
}
.floating-photo .auditor-date {
    position: absolute;
    left: 50%;
    transform: translateX(-50%);
    background: rgba(0,0,0,0.5);
    color: #fff;
    padding: 4px 8px;
    border-radius: 6px;
    pointer-events: auto;
}


    /* Glow gradasi lembut di pinggir foto */
    .floating-photo::after{
        content:"";
        position:absolute;
        inset:-8%;
        background:
            radial-gradient(60% 60% at 50% 45%, rgba(129,240,223,.55) 0%, rgba(129,240,223,0) 70%),
            radial-gradient(65% 65% at 55% 55%, rgba(42,67,116,.45) 0%, rgba(42,67,116,0) 72%);
        filter: blur(28px);
        z-index:-1;
        border-radius:50%;
        opacity:.9;
    }

    /* Box filter */
.filter-box {
    display: flex;
    gap: 20px;
    margin: 20px auto 30px;
    padding: 18px 22px;
    background: rgba(0, 0, 0, 0.35);
    backdrop-filter: blur(6px);
    border-radius: 14px;
    justify-content: center;
    flex-wrap: wrap;
    max-width: 900px;
}


.filter-item select {
    padding: 10px 12px;
    border-radius: 8px;
    border: 1px solid rgba(255,255,255,.2);
    background: rgba(42, 67, 116, 0.55);
    color: #fff;
    font-size: 0.95rem;
    outline: none;
    cursor: pointer;
    transition: background .25s ease;
}

.filter-item select:hover {
    background: rgba(42, 67, 116, 0.75);
}



    @keyframes floatY{
        0%,100% { transform: translateY(-50%) translateX(0); }
        50%     { transform: translateY(calc(-50% - 10px)) translateX(0); }
    }

    /* Responsif */
    @media (max-width: 1100px){
        .container{ padding-right:0; }
        .floating-photo{
            position:absolute;
            top:12vh;
            right:50%;
            transform: translate(50%, 0);
            width:min(70vw,560px);
        }
        .right-pane{
            position:relative;
            right:auto; bottom:auto;
            margin: 0 auto 24px;
            width:min(92vw,720px);
        }
        .left-pane{ padding:20px; }
    }
</style>
</head>
<body>

<!-- Video background -->
<video autoplay muted loop id="bg-video">
    <source src="nilai_individu.mp4" type="video/mp4">
</video>

<!-- Tombol kembali di pojok kanan atas -->
<a href="DashboardIndividu.php" class="btn-back">← Kembali</a>

<!-- FOTO MELAYANG -->
<div class="floating-photo">
    <img src="<?= htmlspecialchars($foto_src) ?>" alt="Foto <?= htmlspecialchars($namaLengkap) ?>">
    <?php if ($tahun && $bulan): ?>
        <div class="auditor-date"><?= htmlspecialchars("$bulan-$tahun") ?></div>
    <?php endif; ?>
    <div class="auditor-name"><?= htmlspecialchars($namaLengkap) ?></div>
</div>

        <form method="get" action="">
<div class="filter-box">

    <!-- Dropdown Auditor -->
    <div class="filter-item">
        <select id="auditor" name="auditor" onchange="this.form.submit()">
            <option value="">-- Pilih Auditor --</option>
            <?php foreach ($auditor_list as $a): ?>
                <option value="<?= htmlspecialchars($a) ?>" <?= ($a == $auditor ? 'selected' : '') ?>>
                    <?= htmlspecialchars($a) ?>
                </option>
            <?php endforeach; ?>
        </select>
    </div>

    <!-- Dropdown Giat Audit -->
    <div class="filter-item">
        <select id="giat_audit" name="giat_audit" onchange="this.form.submit()">
            <option value="">-- Semua Giat --</option>
            <?php foreach ($giat_list as $g): ?>
                <option value="<?= htmlspecialchars($g) ?>" <?= ($g == $giat_selected ? 'selected' : '') ?>>
                    <?= htmlspecialchars($g) ?>
                </option>
            <?php endforeach; ?>
        </select>
    </div>
</div>
</form>

<div class="container">
    <div class="left-pane">
        <div class="chart-wrapper">
            <div class="chart-box">
                <h2>Total Skor</h2>
                <canvas id="totalChart" class="chart"></canvas>
            </div>
            <div class="chart-box">
                <h2>Grafik Nilai per Aspek</h2>
                <canvas id="nilaiChart" class="chart"></canvas>
            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    const aspek = <?= $label_js ?>;
    const nilai = <?= $data_js ?>;
    const totalSkor = <?= $totalSkor ?>;

    // Bar horizontal — garis grid diperjelas
    // Bar horizontal — tampilkan nilai langsung di dalam batang
new Chart(document.getElementById('nilaiChart'), {
    type: 'bar',
    data: {
        labels: aspek, // tetap dipakai untuk urutan
        datasets: [{
            data: nilai,
            backgroundColor: ['#00E5FF','#FFEB3B','#FF4081','#76FF03','#FF5722'],
            borderWidth: 1
        }]
    },
    options: {
        indexAxis: 'y',
        scales: {
            x: {
                beginAtZero: true,
                max: 30,
                ticks: { display: false }, // sembunyikan angka di sumbu X
                grid: {
                    color: 'rgba(255, 255, 255, 0.25)',
                    lineWidth: 1
                }
            },
            y: {
                ticks: { color: '#ffffff' }, // tetap tampilkan nama aspek
                grid: {
                    color: 'rgba(255, 255, 255, 0.25)',
                    lineWidth: 1
                }
            }
        },
        plugins: { 
            legend: { display: false },
            tooltip: { enabled: false } // matikan tooltip
        }
    },
    plugins: [{
        id: 'nilaiLabel',
        afterDatasetsDraw(chart) {
            const { ctx } = chart;
            ctx.save();
            chart.data.datasets.forEach((dataset, i) => {
                const meta = chart.getDatasetMeta(i);
                meta.data.forEach((bar, index) => {
                    const value = dataset.data[index];
                    ctx.fillStyle = "#fff";
                    ctx.font = "bold 14px Segoe UI";
                    ctx.textAlign = "center";
                    ctx.textBaseline = "middle";
                    
                    // posisi teks di tengah batang
                    const xPos = bar.x - (bar.width / 2) + (bar.width / 2);
                    const yPos = bar.y;
                    ctx.fillText(value + "%", xPos, yPos);
                });
            });
        }
    }]
});


    // Donut total skor
new Chart(document.getElementById('totalChart'), {
    type: 'doughnut',
    data: {
        labels: ['Total Skor', 'Sisa'],
        datasets: [{
            data: [totalSkor, Math.max(0, 100 - totalSkor)],
            backgroundColor: ['#2a4374', '#e0e0e0'],
            borderWidth: 0
        }]
    },
    options: {
        cutout: '65%', // tetap tebal normal
        plugins: { legend: { display: false } }
    },
    plugins: [{
        id: 'centerText',
        beforeDraw(chart) {
            const { width, height, ctx } = chart;
            ctx.restore();
            const fontSize = (height / 5).toFixed(2);
            ctx.font = fontSize + "px Segoe UI";
            ctx.textBaseline = "middle";
            ctx.fillStyle = "#fff";

            const text = totalSkor + "%";
            const textX = Math.round((width - ctx.measureText(text).width) / 2);
            const textY = height / 2;

            ctx.fillText(text, textX, textY);
            ctx.save();
        }
    }]
});

</script>

</body>
</html>
