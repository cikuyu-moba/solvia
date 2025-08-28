<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Kriteria Penilaian Audit</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f8fc;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 95%;
            margin: 20px auto;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            padding: 20px;
        }
        h2 {
            text-align: center;
            margin-bottom: 15px;
            color: #007acc;
        }
        .tabs {
            display: flex;
            border-bottom: 2px solid #007acc;
            margin-bottom: 15px;
            flex-wrap: wrap;
        }
        .tab {
            padding: 10px 20px;
            cursor: pointer;
            border: 1px solid #007acc;
            border-bottom: none;
            background: #e6f2ff;
            margin-right: 5px;
            border-radius: 10px 10px 0 0;
        }
        .tab.active {
            background: #007acc;
            color: white;
            font-weight: bold;
        }
        .tab-content {
            display: none;
            padding: 15px;
            border: 1px solid #007acc;
            border-radius: 0 10px 10px 10px;
        }
        .tab-content.active {
            display: block;
        }

        /* Accordion */
        .accordion {
            margin: 10px 0;
            border: 1px solid #ddd;
            border-radius: 6px;
        }
        .accordion-header {
            background: #f0f8ff;
            cursor: pointer;
            padding: 10px;
            border-bottom: 1px solid #ddd;
            font-weight: bold;
        }
        .accordion-content {
            display: none;
            padding: 10px;
            background: #fff;
        }
        .accordion.active .accordion-content {
            display: block;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin: 10px 0;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
            vertical-align: top;
        }
        th {
            background: #007acc;
            color: white;
            text-align: center;
        }
        td:first-child {
            width: 5%;
            text-align: center;
            font-weight: bold;
        }

        /* Box keterangan */
        .info-box {
            margin-top: 30px;
            padding: 15px;
            border: 1px solid #ccc;
            border-radius: 8px;
            background: #f9f9f9;
        }
        .info-box h3 {
            margin-top: 0;
            color: #007acc;
        }
        .info-box table th {
            background: #eaeaea;
            color: #000;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Kriteria Penilaian Audit</h2>
    
    <div class="tabs">
        <div class="tab active" data-tab="aspek1">Aspek 1</div>
        <div class="tab" data-tab="aspek2">Aspek 2</div>
        <div class="tab" data-tab="aspek3">Aspek 3</div>
        <div class="tab" data-tab="aspek4">Aspek 4</div>
        <div class="tab" data-tab="aspek5">Aspek 5</div>
    </div>

    <!-- Aspek 1 -->
    <div class="tab-content active" id="aspek1">
        <h3>Aspek 1 – Kepatuhan Terhadap Metodologi dan Standar Audit</h3>

        <!-- Sub A -->
        <div class="accordion">
            <div class="accordion-header">A. Review Dokumentasi</div>
            <div class="accordion-content">
                <table>
                    <tr>
                        <th>No</th>
                        <th>Kriteria Penilaian</th>
                        <th>Bobot (%)</th>
                        <th>Skala Maksimal</th>
                    </tr>
                    <tr>
                        <td>1</td>
                        <td>Kesesuaian antara temuan, kriteria, sebab, akibat, rekomendasi</td>
                        <td align="center">20</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td>Kelengkapan dokumentasi sesuai siklus audit</td>
                        <td align="center">20</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td>Kesesuaian Kertas Kerja Audit dengan Program Audit</td>
                        <td align="center">20</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>4</td>
                        <td>Kecukupan bukti audit yang mendukung temuan dan simpulan</td>
                        <td align="center">15</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>5</td>
                        <td>Konsistensi pelaksanaan metodologi audit internal</td>
                        <td align="center">15</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>6</td>
                        <td>Kepatuhan terhadap format dan template yang ditetapkan</td>
                        <td align="center">10</td>
                        <td align="center">5</td>
                    </tr>
                </table>
            </div>
        </div>

        <!-- Sub B -->
        <div class="accordion">
            <div class="accordion-header">B. Observasi Langsung</div>
            <div class="accordion-content">
                <table>
                    <tr>
                        <th>No</th>
                        <th>Kriteria Penilaian</th>
                        <th>Bobot (%)</th>
                        <th>Skala Maksimal</th>
                    </tr>
                    <tr>
                        <td>1</td>
                        <td>Kepatuhan terhadap langkah-langkah audit sesuai program kerja audit</td>
                        <td align="center">20</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td>Kemampuan menerapkan prosedur audit secara sistematis & logis</td>
                        <td align="center">20</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td>Ketelitian dalam pengumpulan data dan bukti audit</td>
                        <td align="center">20</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>4</td>
                        <td>Interaksi profesional dengan auditee</td>
                        <td align="center">10</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>5</td>
                        <td>Ketepatan waktu dalam pelaksanaan audit di lapangan</td>
                        <td align="center">10</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>6</td>
                        <td>Pemahaman terhadap risiko dan pengendalian</td>
                        <td align="center">15</td>
                        <td align="center">5</td>
                    </tr>
                    <tr>
                        <td>7</td>
                        <td>Penerapan prinsip dan etika audit</td>
                        <td align="center">15</td>
                        <td align="center">5</td>
                    </tr>
                </table>
            </div>
        </div>
    </div>

    <!-- Aspek 2 -->
    <div class="tab-content" id="aspek2">
        <h3>Aspek 2</h3>
        <p>Deskripsi Aspek 2 di sini...</p>
    </div>

    <!-- Aspek 3 -->
    <div class="tab-content" id="aspek3">
        <h3>Aspek 3</h3>
        <p>Deskripsi Aspek 3 di sini...</p>
    </div>

    <!-- Aspek 4 -->
    <div class="tab-content" id="aspek4">
        <h3>Aspek 4</h3>
        <p>Deskripsi Aspek 4 di sini...</p>
    </div>

    <!-- Aspek 5 -->
    <div class="tab-content" id="aspek5">
        <h3>Aspek 5</h3>
        <p>Deskripsi Aspek 5 di sini...</p>
    </div>

    <!-- Keterangan Penilaian -->
    <div class="info-box">
        <h3>📌 Keterangan Penilaian</h3>
        <p><b>Skor tiap kriteria</b> dihitung dengan rumus:</p>
        <p style="margin-left:20px; font-style:italic;">
            Skor = (Nilai Skala / Skala Maksimal) × Bobot (%)
        </p>

        <h4>Skala Penilaian (1–5)</h4>
        <table>
            <thead>
                <tr>
                    <th>Skala</th>
                    <th>Keterangan</th>
                </tr>
            </thead>
            <tbody>
                <tr><td align="center">1</td><td>Tidak sesuai</td></tr>
                <tr><td align="center">2</td><td>Kurang sesuai</td></tr>
                <tr><td align="center">3</td><td>Cukup sesuai</td></tr>
                <tr><td align="center">4</td><td>Sesuai</td></tr>
                <tr><td align="center">5</td><td>Sangat sesuai</td></tr>
            </tbody>
        </table>

        <h4>📊 Konversi Skor Akhir</h4>
        <table>
            <thead>
                <tr>
                    <th>Rentang Skor</th>
                    <th>Keterangan</th>
                </tr>
            </thead>
            <tbody>
                <tr><td align="center">91–100</td><td>Sangat Baik</td></tr>
                <tr><td align="center">76–90</td><td>Baik</td></tr>
                <tr><td align="center">61–75</td><td>Cukup</td></tr>
                <tr><td align="center">≤ 60</td><td>Perlu Perbaikan</td></tr>
            </tbody>
        </table>
    </div>

</div>

<script>
    // Tab navigation
    const tabs = document.querySelectorAll(".tab");
    const contents = document.querySelectorAll(".tab-content");

    tabs.forEach(tab => {
        tab.addEventListener("click", () => {
            tabs.forEach(t => t.classList.remove("active"));
            contents.forEach(c => c.classList.remove("active"));

            tab.classList.add("active");
            document.getElementById(tab.dataset.tab).classList.add("active");
        });
    });

    // Accordion
    const accordions = document.querySelectorAll(".accordion");

    accordions.forEach(acc => {
        acc.querySelector(".accordion-header").addEventListener("click", () => {
            acc.classList.toggle("active");
        });
    });
</script>

</body>
</html>
