<%-- 
    Document   : tambah_haji_furoda
    Created on : Jan 7, 2026, 10:44:51 PM
    Author     : Zahro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Tambah Haji Furoda - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">

<div class="container card shadow p-4" style="max-width: 600px; border-radius: 15px;">
    <h3 class="text-center text-success fw-bold mb-4">Tambah Pendaftar Haji Furoda</h3>
    
    <form action="tambah-haji-furoda" method="POST">
        <div class="mb-3">
            <label class="form-label">Nama Lengkap</label>
            <input type="text" name="nama" class="form-control" placeholder="Masukkan nama sesuai paspor" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" placeholder="email@contoh.com" required>
        </div>

        <div class="mb-3">
            <label class="form-label">No HP / WhatsApp</label>
            <input type="text" name="noHP" class="form-control" placeholder="0812..." required>
        </div>

        <div class="mb-3">
            <label class="form-label">Jenis Kelamin</label><br>
            <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="jenisKelamin" value="Laki-laki" required>
                <label class="form-check-label">Laki-laki</label>
            </div>
            <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="jenisKelamin" value="Perempuan">
                <label class="form-check-label">Perempuan</label>
            </div>
        </div>

        <div class="mb-3">
            <label class="form-label">Nomor Paspor</label>
            <input type="text" name="passport" class="form-control" placeholder="A1234567" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Tanggal Keberangkatan</label>
            <input type="date" name="tanggalKeberangkatan" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Alamat Lengkap</label>
            <textarea name="alamat" class="form-control" rows="3" placeholder="Alamat sesuai KTP..." required></textarea>
        </div>

        <div class="d-grid gap-2 mt-4">
            <button type="submit" class="btn btn-success fw-bold">Simpan Data Furoda</button>
            <a href="admin-dashboard" class="btn btn-secondary">Batal</a>
        </div>
    </form>
</div>

</body>
</html>
