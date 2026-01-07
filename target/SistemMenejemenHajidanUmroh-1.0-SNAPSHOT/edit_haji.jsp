<%-- 
    Document   : edit_haji
    Created on : Jan 7, 2026, 9:41:52 PM
    Author     : Zahro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Edit Data Haji Reguler - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: linear-gradient(135deg, #f8f9fa, #e9ecef); min-height: 100vh; display: flex; align-items: center; }
        .card { border-radius: 15px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .btn-update { background: linear-gradient(135deg, #198754, #146c43); color: white; font-weight: bold; border-radius: 10px; }
        .btn-update:hover { background: #146c43; color: white; }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card p-4">
                <div class="text-center mb-4">
                    <h2 class="fw-bold text-success"><i class="fas fa-user-edit"></i> Edit Data Haji</h2>
                    <p class="text-muted">Perbarui informasi jamaah haji reguler</p>
                </div>

                <form action="${pageContext.request.contextPath}/edit-haji" method="POST">
                    
                    <!-- PENTING: ID Tersembunyi (Hidden) agar servlet tahu data mana yang di-update -->
                    <input type="hidden" name="id" value="${haji.id}">

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Nama Lengkap</label>
                        <input type="text" name="nama" class="form-control" value="${haji.nama}" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Email</label>
                        <input type="email" name="email" class="form-control" value="${haji.email}" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">No HP</label>
                        <input type="text" name="noHP" class="form-control" value="${haji.noHp}" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Jenis Kelamin</label><br>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="jenisKelamin" value="Laki-laki" 
                                ${haji.jenisKelamin == 'Laki-laki' ? 'checked' : ''} required>
                            <label class="form-check-label">Laki-laki</label>
                        </div>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="jenisKelamin" value="Perempuan" 
                                ${haji.jenisKelamin == 'Perempuan' ? 'checked' : ''}>
                            <label class="form-check-label">Perempuan</label>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Tanggal Keberangkatan</label>
                        <input type="date" name="tanggalKeberangkatan" class="form-control" value="${haji.tanggalKeberangkatan}" required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold">Alamat</label>
                        <textarea name="alamat" class="form-control" rows="3" required>${haji.alamat}</textarea>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-update p-2">
                            <i class="fas fa-save"></i> Simpan Perubahan
                        </button>
                        <a href="admin-dashboard" class="btn btn-light rounded-pill">
                            <i class="fas fa-arrow-left"></i> Batal
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
