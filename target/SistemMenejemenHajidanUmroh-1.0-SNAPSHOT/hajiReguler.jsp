<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="id">
<head>
    <title>Form Haji Reguler</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #ff9800, #2e7d32);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .card {
            background: #ffffff;
            width: 500px;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            color: #2e7d32;
            margin-bottom: 20px;
        }
        label {
            font-weight: 600;
            color: #444;
        }
        input, textarea {
            width: 100%;
            padding: 10px;
            margin: 5px 0 15px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }
        button {
            width: 100%;
            background: linear-gradient(135deg, #ff9800, #2e7d32);
            color: white;
            border: none;
            padding: 12px;
            font-size: 16px;
            border-radius: 10px;
            cursor: pointer;
            font-weight: bold;
        }
    </style>
</head>

<body>
<div class="card">
    <h2>Form Pendaftaran Haji Reguler</h2>

  <form method="POST" action="${pageContext.request.contextPath}/haji-reguler">

        <label>Nama Lengkap</label>
        <input type="text" name="nama" required>

        <label>Email</label>
        <input type="email" name="email" required>

        <label>No HP</label>
        <input type="text" name="noHP" required>

        <label>Jenis Kelamin</label>
        <input type="radio" name="jenisKelamin" value="Laki-laki" required> Laki-laki
        <input type="radio" name="jenisKelamin" value="Perempuan"> Perempuan

        <label>Tanggal Keberangkatan</label>
        <input type="date" name="tanggalKeberangkatan" required>

        <label>Alamat</label>
        <textarea name="alamat" rows="3" required></textarea>

        <button type="submit">Daftar Haji</button>
    </form>
</div>
</body>
</html>
