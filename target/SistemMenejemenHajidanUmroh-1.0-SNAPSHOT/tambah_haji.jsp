<%-- 
    Document   : tambah_haji
    Created on : Jan 7, 2026, 10:29:29 PM
    Author     : Zahro
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Tambah Haji Reguler - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">
<div class="container card shadow-sm p-4" style="max-width: 500px;">
    <h3 class="text-center text-success mb-4">Tambah Pendaftar Haji</h3>
    <form action="tambah-haji" method="POST">
        <div class="mb-3">
            <label class="form-label">Nama Lengkap</label>
            <input type="text" name="nama" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">No HP</label>
            <input type="text" name="noHP" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Jenis Kelamin</label><br>
            <input type="radio" name="jenisKelamin" value="Laki-laki" required> Laki-laki
            <input type="radio" name="jenisKelamin" value="Perempuan" class="ms-3"> Perempuan
        </div>
        <div class="mb-3">
            <label class="form-label">Tanggal Keberangkatan</label>
            <input type="date" name="tanggalKeberangkatan" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Alamat</label>
            <textarea name="alamat" class="form-control" rows="3" required></textarea>
        </div>
        <button type="submit" class="btn btn-success w-100">Simpan Data</button>
        <a href="admin-dashboard" class="btn btn-secondary w-100 mt-2">Batal</a>
    </form>
</div>
</body>
</html>