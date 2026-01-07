<%-- 
    Document   : AddDocumentServlet
    Created on : Jan 7, 2026, 11:03:31 PM
    Author     : Zahro
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Tambah Pengajuan Dokumen - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">

<div class="container card shadow p-4" style="max-width: 500px; border-radius: 15px;">
    <h3 class="text-center text-success fw-bold mb-4">Tambah Pengajuan Dokumen</h3>
    
    <form action="tambah-dokumen" method="POST">
        <div class="mb-3">
            <label class="form-label">Nama Lengkap</label>
            <input type="text" name="nama" class="form-control" placeholder="Nama pemilik dokumen" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" placeholder="email@contoh.com" required>
        </div>

        <div class="mb-3">
            <label class="form-label">No HP / WhatsApp</label>
            <input type="text" name="noHP" class="form-control" placeholder="08..." required>
        </div>

        <div class="mb-3">
            <label class="form-label">Jenis Dokumen</label>
            <select name="jenisDokumen" class="form-select" required>
                <option value="" disabled selected>-- Pilih Jenis Dokumen --</option>
                <option value="Paspor">Paspor</option>
                <option value="Visa">Visa</option>
                <option value="Vaksin">Vaksin</option>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Keterangan / Catatan</label>
            <textarea name="keterangan" class="form-control" rows="3" placeholder="Contoh: Paspor hilang, Perpanjang Visa, dll."></textarea>
        </div>

        <div class="d-grid gap-2 mt-4">
            <button type="submit" class="btn btn-success fw-bold">Simpan Data Dokumen</button>
            <a href="admin-dashboard" class="btn btn-secondary">Batal</a>
        </div>
    </form>
</div>

</body>
</html>