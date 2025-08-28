<?php
session_start();
include 'koneksi.php';

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit;
}

// -------------------- Ambil parameter --------------------
$tahun = $_GET['tahun'] ?? '';
$bulan = $_GET['bulan'] ?? '';
$unit  = $_GET['unit_name'] ?? ''; // nama bidang (KA Unit)

if (empty($unit)) {
    echo "Parameter unit tidak lengkap.";
    exit;
}

// -------------------- Ambil semua daftar KA Unit (bidang + nama) --------------------
$allUnits = [];
$qUnits = mysqli_query($conn, "
    SELECT DISTINCT bidang, nama 
    FROM nilai_ka_unit 
    WHERE deleted_at IS NULL 
    ORDER BY nama ASC
");
while ($row = mysqli_fetch_assoc($qUnits)) {
    $allUnits[] = $row;
}

// -------------------- Ambil daftar GIAT AUDIT --------------------
$allGiat = [];
$qGiat = mysqli_query($conn, "
    SELECT DISTINCT giat_audit 
    FROM nilai_ka_unit 
    WHERE deleted_at IS NULL
    ORDER BY giat_audit ASC
");
while ($row = mysqli_fetch_assoc($qGiat)) {
    $allGiat[] = $row['giat_audit'];
}


// -------------------- Ambil info profil KA Unit --------------------
$result_kaunit = mysqli_query($conn, "
    SELECT bidang, foto 
    FROM nilai_ka_unit 
    WHERE bidang = '" . mysqli_real_escape_string($conn, $unit) . "' 
    AND deleted_at IS NULL 
    LIMIT 1
");
$dataKaUnit  = mysqli_fetch_assoc($result_kaunit);
$foto        = $dataKaUnit['foto'] ?? '';
$namaLengkap = "KA Unit " . ($dataKaUnit['bidang'] ?? $unit);

// Folder foto
// -------------------- Ambil info profil KA Unit --------------------
$result_kaunit = mysqli_query($conn, "
    SELECT bidang, foto, nama
    FROM nilai_ka_unit 
    WHERE bidang = '" . mysqli_real_escape_string($conn, $unit) . "'
      AND deleted_at IS NULL
    LIMIT 1
");
if (!$result_kaunit) {
    die("Query error (profil KA Unit): " . mysqli_error($conn));
}
$dataKaUnit  = mysqli_fetch_assoc($result_kaunit);
$namaOrang   = $dataKaUnit['nama'] ?? 'Nama KA Unit'; // nama orang KA Unit
$namaLengkap = "KA Unit " . (($dataKaUnit['bidang'] ?? '') !== '' ? $dataKaUnit['bidang'] : $unit);


// -------------------- Foto KA Unit (.png) --------------------
$folder_path = __DIR__ . '/foto_auditor/'; // lokasi di disk
$folder_url  = 'foto_auditor/';            // lokasi untuk <img src="...">

$foto = $dataKaUnit['foto'] ?? '';         // AMBIL dari $dataKaUnit
// tambahkan .png bila belum ada ekstensi
if ($foto !== '' && pathinfo($foto, PATHINFO_EXTENSION) === '') {
    $foto .= '.png';
}

$foto_fullpath = $folder_path . $foto;
$foto_src = (!empty($foto) && file_exists($foto_fullpath))
    ? $folder_url . $foto
    : 'https://via.placeholder.com/600';

// -------------------- Aspek penilaian --------------------
$aspek_penilaian = [
    "1. Kepatuhan Terhadap Metodologi dan Standar Audit" => ["bobot"=>30,"poin"=>["Review Dokumentasi","Observasi Langsung"]],
    "2. Monitoring Penyelesaian Audit (Ketepatan Waktu)" => ["bobot"=>25,"poin"=>["Opening Meeting","Review IC","KKA","Review KKA","Draft LHAP","Klarifikasi Hasil Audit","LHAF"]],
    "3. Kualitas Temuan dan Rekomendasi Audit"          => ["bobot"=>25,"poin"=>["Efektivitas dan Efisiensi","Pengendalian Internal","Kepatuhan Terhadap Regulasi","Breakthrough (Terobosan dan Inovasi"]],
    "4. Respons Terhadap Umpan Balik Auditee"           => ["bobot"=>10,"poin"=>["Hasil Penilaian Auditee/Stakeholder"]],
    "5. Kolaborasi Tim dan Kontribusi Pengembangan Audit"=> ["bobot"=>10,"poin"=>["Penilaian Atasan Langsung","Penilaian Atasan Tidak Langsung"]]
];

// -------------------- Ambil nilai KA Unit --------------------
$where = ["LOWER(bidang) = LOWER('" . mysqli_real_escape_string($conn, $unit) . "')"];
if (!empty($tahun)) $where[] = "YEAR(created_at) = " . intval($tahun);
if (!empty($bulan)) $where[] = "MONTH(created_at) = " . intval($bulan);
$where_sql = 'WHERE ' . implode(' AND ', $where);

$query = "
    SELECT aspek, poin, role_penilai, nilai 
    FROM nilai_ka_unit
    $where_sql
";
$result = mysqli_query($conn, $query);
if (!$result) {
    echo "Query error: " . mysqli_error($conn);
    exit;
}

// -------------------- Proses nilai --------------------
$nilai_per_kegiatan = [];
while ($row = mysqli_fetch_assoc($result)) {
    $aspek = $row['aspek'];
    $poin  = $row['poin'];
    $role  = strtolower(trim($row['role_penilai'])); // normalisasi role
    $nilai = is_numeric($row['nilai']) ? floatval($row['nilai']) : null;

    if ($nilai !== null) {
        // petakan berbagai kemungkinan nama role ke "qa" / "kadep"
        if (strpos($role, 'qa') !== false) {
            $role_key = 'qa';
        } elseif (strpos($role, 'kadep') !== false || strpos($role, 'kepala') !== false) {
            $role_key = 'kadep';
        } else {
            $role_key = $role; // fallback kalau ada role lain
        }

        $nilai_per_kegiatan[$aspek][$poin][$role_key] = $nilai;
    }
}

// -------------------- Hitung skor per aspek --------------------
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

            // 🔹 Khusus KA Unit: rata-rata QA + KADEP
            $nilai_qa    = $penilai['qa']    ?? null;
            $nilai_kadep = $penilai['kadep'] ?? null;

            if (is_numeric($nilai_qa) && is_numeric($nilai_kadep)) {
                $rata = ($nilai_qa + $nilai_kadep) / 2;
            } elseif (is_numeric($nilai_qa)) {
                $rata = $nilai_qa;
            } elseif (is_numeric($nilai_kadep)) {
                $rata = $nilai_kadep;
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


// -------------------- Siapkan data untuk grafik --------------------
$ordered_labels = array_keys($aspek_penilaian);
$ordered_values = [];
foreach ($ordered_labels as $label) {
    $ordered_values[] = $aspek_data[$label] ?? 0;
}

$totalSkor = array_sum($ordered_values);
$label_js  = json_encode($ordered_labels, JSON_UNESCAPED_UNICODE);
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
    max-width: 500px;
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
    <img src="<?= htmlspecialchars($foto_src) ?>" alt="Foto <?= htmlspecialchars($namaOrang) ?>">
    <?php if ($tahun && $bulan): ?>
        <div class="auditor-date"><?= htmlspecialchars("$bulan-$tahun") ?></div>
    <?php endif; ?>
    <div class="auditor-name"><?= htmlspecialchars($namaOrang) ?></div>
</div>

<form method="get" action="">
<div class="filter-box">
    <!-- Dropdown KA Unit -->
    <div class="filter-item">
        <select id="unit_name" name="unit_name" required onchange="this.form.submit()">
            <option value="">-- Pilih KA Unit --</option>
            <?php foreach ($allUnits as $u): ?>
                <option value="<?= htmlspecialchars($u['bidang']) ?>" <?= ($u['bidang'] == $unit ? 'selected' : '') ?>>
                    <?= htmlspecialchars($u['nama']) ?>
                </option>
            <?php endforeach; ?>
        </select>
    </div>

    <!-- Dropdown GIAT AUDIT -->
    <div class="filter-item">
        <select id="giat" name="giat" required onchange="this.form.submit()">
            <option value="">Objek Audit</option>
            <?php foreach ($allGiat as $g): ?>
                <option value="<?= htmlspecialchars($g) ?>" <?= ($g == ($_GET['giat'] ?? '') ? 'selected' : '') ?>>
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
    </form>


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