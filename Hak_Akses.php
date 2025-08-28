<?php
session_start();
$loggedInUserRole = $_SESSION['role'];
$loggedInUserId   = $_SESSION['user_id'];

if ($loggedInUserRole == 'kadep_audit' || $loggedInUserRole == 'qa_audit' || $loggedInUserRole == 'audit_development') {
    // Tampilkan semua user untuk dinilai
    $query = "SELECT * FROM users WHERE user_id != $loggedInUserId";
} elseif ($loggedInUserRole == 'ka_unit') {
    // Hanya tampilkan auditor
    $query = "SELECT * FROM users WHERE role = 'auditor'";
} elseif ($loggedInUserRole == 'auditor') {
    // Tampilkan nilai dirinya sendiri
    $query = "SELECT * FROM penilaian_kinerja WHERE id_dinilai = $loggedInUserId";
}

function bolehMenilai($penilai_role, $dinilai_role) {
    $akses = [
        'kadep_audit'       => ['auditor', 'ka_unit', 'qa_audit', 'audit_development'],
        'qa_audit'          => ['auditor', 'ka_unit'],
        'audit_development' => ['auditor', 'ka_unit'],
        'ka_unit'           => ['auditor'],
        'auditor'           => [], // tidak bisa menilai siapa-siapa
    ];

    return in_array($dinilai_role, $akses[$penilai_role]);
}

?>
