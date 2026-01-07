<%-- 
    Document   : edit_manasik
    Created on : Jan 7, 2026, 10:09:16 PM
    Author     : Zahro
--%>

<%--<%@page contentType="text/html" pageEncoding="UTF-8"%>--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Bimbingan Manasik - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">

<div class="container card shadow-sm p-4" style="max-width: 500px;">
    <h3 class="text-center text-success mb-4">Edit Data Manasik</h3>
    
    <form action="edit-manasik" method="POST">
        <input type="hidden" name="id" value="${manasik.id}">

        <div class="mb-3">
            <label class="form-label">Nama Lengkap</label>
            <input type="text" name="nama" class="form-control" value="${manasik.nama}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" value="${manasik.email}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">No HP</label>
            <input type="text" name="noHP" class="form-control" value="${manasik.noHp}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Jenis Manasik</label>
            <select name="pilihanManasik" class="form-select" required>
                <option value="Online" ${manasik.pilihanManasik == 'Online' ? 'selected' : ''}>Online</option>
                <option value="Offline" ${manasik.pilihanManasik == 'Offline' ? 'selected' : ''}>Offline</option>
            </select>
        </div>

        <div class="d-grid gap-2">
            <button type="submit" class="btn btn-success">Simpan Perubahan</button>
            <a href="admin-dashboard" class="btn btn-secondary">Batal</a>
        </div>
    </form>
</div>

</body>
</html>
