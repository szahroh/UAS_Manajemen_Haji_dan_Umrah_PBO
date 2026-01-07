<%-- 
    Document   : edit_umroh
    Created on : Jan 7, 2026, 8:05:26 PM
    Author     : Zahro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Umroh Reguler</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">
    <div class="container card p-4 shadow-sm" style="max-width: 600px;">
        <h2 class="text-success text-center mb-4">Edit Pendaftaran Umroh</h2>
        
        <form action="edit-umroh" method="POST">
            <!-- ID Tersembunyi -->
            <input type="hidden" name="id" value="${umroh.id}">

            <div class="mb-3">
                <label class="form-label">Nama Lengkap</label>
                <input type="text" name="nama" class="form-control" value="${umroh.nama}" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" value="${umroh.email}" required>
            </div>

            <div class="mb-3">
                <label class="form-label">No HP</label>
                <input type="text" name="noHP" class="form-control" value="${umroh.noHP}" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Jenis Kelamin</label><br>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="jenisKelamin" value="Laki-laki" ${umroh.jenisKelamin == 'Laki-laki' ? 'checked' : ''}>
                    <label class="form-check-label">Laki-laki</label>
                </div>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="jenisKelamin" value="Perempuan" ${umroh.jenisKelamin == 'Perempuan' ? 'checked' : ''}>
                    <label class="form-check-label">Perempuan</label>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label">Tanggal Keberangkatan</label>
                <input type="date" name="tanggalKeberangkatan" class="form-control" value="${umroh.tanggalKeberangkatan}" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Alamat</label>
                <textarea name="alamat" class="form-control" rows="3" required>${umroh.alamat}</textarea>
            </div>

            <div class="d-grid gap-2">
                <button type="submit" class="btn btn-success">Update Data</button>
                <a href="admin-dashboard" class="btn btn-secondary">Batal</a>
            </div>
        </form>
    </div>
</body>
</html>