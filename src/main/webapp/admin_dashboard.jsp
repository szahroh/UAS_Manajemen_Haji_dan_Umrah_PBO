<%-- 
    Document   : admin_dashboard
    Created on : Jan 7, 2026, 4:36:56 PM
    Author     : Zahro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - MYHajiUmrah</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome untuk Icon -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .navbar { background: linear-gradient(135deg, #198754, #0b5134); }
        .nav-tabs .nav-link { color: #495057; font-weight: 600; border: none; }
        .nav-tabs .nav-link.active { color: #198754; border-bottom: 3px solid #198754; background: none; }
        .card { border-radius: 15px; border: none; }
        .table thead { background-color: #f1f3f5; }
        .btn-action { font-size: 1.1rem; text-decoration: none; margin: 0 5px; }
        .text-edit { color: #ffc107; } /* Kuning untuk Edit */
        .text-edit:hover { color: #e0a800; }
        .text-delete { color: #dc3545; } /* Merah untuk Hapus */
        .text-delete:hover { color: #a71d2a; }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark shadow-sm mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">
            <i class="fas fa-kaaba me-2"></i> MYHajiUmrah Admin
        </a>
        <div class="d-flex align-items-center">
            <span class="text-white me-3">Selamat Datang, <strong>${sessionScope.user.nama}</strong></span>
            <a href="logout" class="btn btn-sm btn-outline-light rounded-pill px-3">Logout</a>
        </div>
    </div>
</nav>

<div class="container">
    <h2 class="mb-4 fw-bold text-dark">Dashboard Manajemen</h2>

    <!-- NOTIFIKASI JIKA BERHASIL ADD/UPDATE/HAPUS -->
    <c:if test="${param.status == 'success_delete'}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            Data berhasil dihapus!
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>
    <c:if test="${param.status == 'success_update'}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            Data berhasil diperbarui!
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>
    <c:if test="${param.status == 'success_add'}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            Data baru berhasil ditambahkan!
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <!-- NAVIGATION TABS -->
    <ul class="nav nav-tabs mb-4" id="adminTab" role="tablist">
        <li class="nav-item">
            <button class="nav-link active" id="haji-tab" data-bs-toggle="tab" data-bs-target="#haji" type="button">Haji Reguler</button>
        </li>
        <li class="nav-item">
            <button class="nav-link" id="furoda-tab" data-bs-toggle="tab" data-bs-target="#furoda" type="button">Haji Furoda</button>
        </li>
        <li class="nav-item">
            <button class="nav-link" id="umroh-tab" data-bs-toggle="tab" data-bs-target="#umroh" type="button">Umroh Reguler</button>
        </li>
        <li class="nav-item">
            <button class="nav-link" id="manasik-tab" data-bs-toggle="tab" data-bs-target="#manasik" type="button">Manasik</button>
        </li>
        <li class="nav-item">
            <button class="nav-link" id="dokumen-tab" data-bs-toggle="tab" data-bs-target="#dokumen" type="button">Dokumen</button>
        </li>
    </ul>

    <!-- TAB CONTENT -->
    <div class="tab-content" id="adminTabContent">
        
        <!-- 1. HAJI REGULER -->
        <div class="tab-pane fade show active" id="haji">
            <div class="card shadow-sm p-3">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="text-success mb-0">Data Pendaftar Haji Reguler</h5>
                    <a href="tambah-haji" class="btn btn-success btn-sm">
                        <i class="fas fa-plus"></i> Tambah Haji
                    </a>
                </div>
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th>Nama</th>
                            <th>Email</th>
                            <th>No HP</th>
                            <th>Tgl Berangkat</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="h" items="${listHaji}">
                            <tr>
                                <td>${h.nama}</td>
                                <td>${h.email}</td>
                                <td>${h.noHp}</td>
                                <td>${h.tanggalKeberangkatan}</td>
                                <td class="text-center">
                                    <a href="edit-haji?id=${h.id}" class="btn-action text-edit" title="Edit"><i class="fas fa-edit"></i></a>
                                    <a href="hapus?type=haji&id=${h.id}" class="btn-action text-delete" title="Hapus" onclick="return confirm('Yakin hapus pendaftar ini?')"><i class="fas fa-trash"></i></a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- 2. HAJI FURODA -->
        <div class="tab-pane fade" id="furoda">
            <div class="card shadow-sm p-3">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="text-success mb-0">Data Pendaftar Haji Furoda</h5>
                    <a href="tambah-haji-furoda" class="btn btn-success btn-sm">
                        <i class="fas fa-plus"></i> Tambah Furoda
                    </a>
                </div>
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th>Nama</th>
                            <th>Email</th>
                            <th>Passport</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="f" items="${listFuroda}">
                            <tr>
                                <td>${f.nama}</td>
                                <td>${f.email}</td>
                                <td>${f.passportNumber}</td>
                                <td class="text-center">
                                    <a href="edit-haji-furoda?id=${f.id}" class="btn-action text-edit" title="Edit"><i class="fas fa-edit"></i></a>
                                    <a href="hapus?type=furoda&id=${f.id}" class="btn-action text-delete" title="Hapus" onclick="return confirm('Hapus pendaftar ini?')"><i class="fas fa-trash"></i></a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- 3. UMROH REGULER -->
        <div class="tab-pane fade" id="umroh">
            <div class="card shadow-sm p-3">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="text-success mb-0">Data Pendaftar Umroh Reguler</h5>
                    <a href="tambah-umroh" class="btn btn-success btn-sm">
                        <i class="fas fa-plus"></i> Tambah Umroh
                    </a>
                </div>
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th>Nama</th>
                            <th>Email</th>
                            <th>No HP</th>
                            <th>Tgl Berangkat</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="u" items="${listUmroh}">
                            <tr>
                                <td>${u.nama}</td>
                                <td>${u.email}</td>
                                <td>${u.noHP}</td>
                                <td>${u.tanggalKeberangkatan}</td>
                                <td class="text-center">
                                    <a href="edit-umroh?id=${u.id}" class="btn-action text-edit" title="Edit"><i class="fas fa-edit"></i></a>
                                    <a href="hapus?type=umroh&id=${u.id}" class="btn-action text-delete" title="Hapus" onclick="return confirm('Hapus data?')"><i class="fas fa-trash"></i></a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- 4. MANASIK -->
        <div class="tab-pane fade" id="manasik">
            <div class="card shadow-sm p-3">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="text-success mb-0">Data Bimbingan Manasik</h5>
                    <a href="tambah-manasik" class="btn btn-success btn-sm">
                        <i class="fas fa-plus"></i> Tambah Manasik
                    </a>
                </div>
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th>Nama</th>
                            <th>Email</th>
                            <th>Jenis Manasik</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="m" items="${listManasik}">
                            <tr>
                                <td>${m.nama}</td>
                                <td>${m.email}</td>
                                <td><span class="badge bg-success">${m.pilihanManasik}</span></td>
                                <td class="text-center">
                                    <a href="edit-manasik?id=${m.id}" class="btn-action text-edit" title="Edit"><i class="fas fa-edit"></i></a>
                                    <a href="hapus?type=manasik&id=${m.id}" class="btn-action text-delete" title="Hapus" onclick="return confirm('Yakin hapus data ini?')"><i class="fas fa-trash"></i></a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- 5. DOKUMEN -->
        <div class="tab-pane fade" id="dokumen">
            <div class="card shadow-sm p-3">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="text-success mb-0">Data Pengurusan Dokumen</h5>
                    <a href="tambah-dokumen" class="btn btn-success btn-sm">
                        <i class="fas fa-plus"></i> Tambah Dokumen
                    </a>
                </div>
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th>Nama</th>
                            <th>Email</th>
                            <th>Jenis Dokumen</th>
                            <th>Keterangan</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="d" items="${listDokumen}">
                            <tr>
                                <td>${d.nama}</td>
                                <td>${d.email}</td>
                                <td>${d.jenisDokumen}</td>
                                <td>${d.keterangan}</td>
                                <td class="text-center">
                                    <a href="edit-dokumen?id=${d.id}" class="btn-action text-edit" title="Edit"><i class="fas fa-edit"></i></a>
                                    <a href="hapus?type=dokumen&id=${d.id}" class="btn-action text-delete" title="Hapus" onclick="return confirm('Yakin hapus data ini?')"><i class="fas fa-trash"></i></a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>