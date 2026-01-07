<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Form Pendaftaran Umroh Reguler</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background-color: #f8f9fa;
        }
        .header-bg {
            background: linear-gradient(135deg, #ff9800, #198754);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
        }
        .card {
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .card-header {
            background-color: #198754;
            color: white;
            border-radius: 15px 15px 0 0;
        }
        .btn-submit {
            background-color: #198754;
            color: white;
            font-weight: 600;
        }
        .required::after {
            content: " *";
            color: red;
        }
    </style>
</head>

<body>

<!-- HEADER -->
<div class="header-bg">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-2 text-center">
                <i class="fas fa-kaaba fa-3x"></i>
            </div>
            <div class="col-md-10">
                <h1 class="fw-bold">Pendaftaran Umroh Reguler</h1>
                <p class="lead mb-0">Lengkapi data jamaah dengan benar</p>
            </div>
        </div>
    </div>
</div>

<!-- FORM -->
<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-8">

            <div class="card">
                <div class="card-header text-center">
                    <h4><i class="fas fa-user-edit"></i> Data Jamaah</h4>
                </div>

                <div class="card-body">

                    <!-- 🔥 ACTION WAJIB PAKAI CONTEXT PATH 🔥 -->
                    <form action="${pageContext.request.contextPath}/umroh-reguler" method="post">

                        <div class="mb-3">
                            <label class="form-label required">Nama Lengkap</label>
                            <input type="text" name="nama" class="form-control" required>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label required">Email</label>
                                <input type="email" name="email" class="form-control" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label required">No HP</label>
                                <input type="text" name="noHP" class="form-control" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label required">Jenis Kelamin</label><br>
                            <label>
                                <input type="radio" name="jenisKelamin" value="Laki-laki" required>
                                Laki-laki
                            </label>
                            <label class="ms-3">
                                <input type="radio" name="jenisKelamin" value="Perempuan">
                                Perempuan
                            </label>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Paket</label>
                                <input type="text" class="form-control" value="Umroh Reguler" readonly>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label required">Tanggal Keberangkatan</label>
                                <input type="date" name="tanggalKeberangkatan" class="form-control" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label required">Alamat</label>
                            <textarea name="alamat" rows="3" class="form-control" required></textarea>
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/service.jsp" class="btn btn-secondary">
                                <i class="fas fa-arrow-left"></i> Kembali
                            </a>
                            <button type="submit" class="btn btn-submit">
                                <i class="fas fa-paper-plane"></i> Daftar
                            </button>
                        </div>

                    </form>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
