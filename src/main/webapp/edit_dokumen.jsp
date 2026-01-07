<%-- 
    Document   : EditDocumentServlet
    Created on : Jan 7, 2026, 10:14:22 PM
    Author     : Zahro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Pengurusan Dokumen - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">

<div class="container card shadow-sm p-4" style="max-width: 500px;">
    <h3 class="text-center text-success mb-4">Edit Pengajuan Dokumen</h3>
    
    <form action="edit-dokumen" method="POST">
        <input type="hidden" name="id" value="${dokumen.id}">

        <div class="mb-3">
            <label class="form-label">Nama Lengkap</label>
            <input type="text" name="nama" class="form-control" value="${dokumen.nama}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" value="${dokumen.email}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">No HP</label>
            <input type="text" name="noHP" class="form-control" value="${dokumen.noHp}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Jenis Dokumen</label>
            <select name="jenisDokumen" class="form-select" required>
                <option value="Paspor" ${dokumen.jenisDokumen == 'Paspor' ? 'selected' : ''}>Paspor</option>
                <option value="Visa" ${dokumen.jenisDokumen == 'Visa' ? 'selected' : ''}>Visa</option>
                <option value="Vaksin" ${dokumen.jenisDokumen == 'Vaksin' ? 'selected' : ''}>Vaksin</option>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Keterangan Tambahan</label>
            <textarea name="keterangan" class="form-control" rows="3">${dokumen.keterangan}</textarea>
        </div>

        <div class="d-grid gap-2">
            <button type="submit" class="btn btn-success">Simpan Perubahan</button>
            <a href="admin-dashboard" class="btn btn-secondary">Batal</a>
        </div>
    </form>
</div>

</body>
</html>
