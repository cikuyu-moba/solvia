<?php
include "koneksi.php";

$keyword = isset($_GET['search']) ? $_GET['search'] : "";
$sql = "SELECT * FROM performance_reviews 
        WHERE notes LIKE '%$keyword%' OR score LIKE '%$keyword%'";
$result = $conn->query($sql);
?>

<a href="aspek.php"><button>Aspek Yang Dinilai</button></a>

<form method="GET" action="list_penilaian.php">
    <input type="text" name="search" placeholder="Cari..." value="<?= htmlspecialchars($keyword) ?>">
    <button type="submit">Cari</button>
</form>

<table border="1">
    <tr>
        <th>No</th>
        <th>Nama Auditor</th>
        <th>Bidang Audit</th>
        <th>Aspek Penilaian</th>
        <th>Skor</th>
        <th>Bobot</th>
        <th>Total</th>
        <th>Aksi</th>
    </tr>
    <?php
    $no = 1;
    while ($row = $result->fetch_assoc()) {
        echo "<tr>
            <td>{$no}</td>
            <td>{$row['reviewer_id']}</td>
            <td>{$row['target_user_id']}</td>
            <td>{$row['score']}</td>
            <td>{$row['notes']}</td>
            <td>20%</td>
            <td>" . round($row['score'] * 0.2) . "</td>
            <td>
                <a href='edit_penilaian.php?id={$row['review_id']}'><button>Edit</button></a>
                <a href='hapus_penilaian.php?id={$row['review_id']}' onclick=\"return confirm('Yakin?')\"><button>Hapus</button></a>
            </td>
        </tr>";
        $no++;
    }
    ?>
</table>

<a href="tambah_penilaian.php"><button>Tambah Penilaian Baru</button></a>
