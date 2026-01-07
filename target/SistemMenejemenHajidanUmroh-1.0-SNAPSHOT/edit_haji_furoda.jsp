<%-- 
    Document   : edit_haji_furoda
    Created on : Jan 7, 2026, 9:58:40 PM
    Author     : Zahro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Edit Haji Furoda - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">

<div class="container card shadow-sm p-4" style="max-width: 600px;">
    <h3 class="text-center text-success mb-4">Edit Haji Furoda</h3>
    
    <form action="edit-haji-furoda" method="POST">
        <input type="hidden" name="id" value="${furoda.id}">

        <div class="mb-3">
            <label class="form-label">Nama Lengkap</label>
            <input type="text" name="nama" class="form-control" value="${furoda.nama}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" value="${furoda.email}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">No HP</label>
            <input type="text" name="noHP" class="form-control" value="${furoda.noHp}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Jenis Kelamin</label><br>
            <input type="radio" name="jenisKelamin" value="Laki-laki" ${furoda.jenisKelamin == 'Laki-laki' ? 'checked' : ''}> Laki-laki
            <input type="radio" name="jenisKelamin" value="Perempuan" ${furoda.jenisKelamin == 'Perempuan' ? 'checked' : ''} class="ms-3"> Perempuan
        </div>

        <div class="mb-3">
            <label class="form-label">Nomor Paspor</label>
            <input type="text" name="passport" class="form-control" value="${furoda.passportNumber}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Tanggal Keberangkatan</label>
            <input type="date" name="tanggalKeberangkatan" class="form-control" value="${furoda.tanggalKeberangkatan}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Alamat</label>
            <textarea name="alamat" class="form-control" rows="3" required>${furoda.alamat}</textarea>
        </div>

        <div class="d-grid gap-2">
            <button type="submit" class="btn btn-success">Update Data</button>
            <a href="admin-dashboard" class="btn btn-secondary">Batal</a>
        </div>
    </form>
</div>

</body>
</html>