<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="id">
<head>
    <title>Form Haji Furoda</title>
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
            background: white;
            width: 520px;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,.2);
        }
        h2 {
            text-align: center;
            color: #2e7d32;
            margin-bottom: 20px;
        }
        input, textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }
        .radio-group {
            margin-bottom: 15px;
        }
        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, #ff9800, #2e7d32);
            color: white;
            font-weight: bold;
            cursor: pointer;
        }
    </style>
</head>

<body>
<div class="card">
    <h2>Pendaftaran Haji Furoda</h2>

    <form method="POST" action="${pageContext.request.contextPath}/haji-furoda">

        <input type="text" name="nama" placeholder="Nama Lengkap" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="text" name="noHP" placeholder="No HP" required>

        <div class="radio-group">
            <label>
                <input type="radio" name="jenisKelamin" value="Laki-laki" required> Laki-laki
            </label>
            &nbsp;&nbsp;
            <label>
                <input type="radio" name="jenisKelamin" value="Perempuan"> Perempuan
            </label>
        </div>

        <input type="date" name="tanggalKeberangkatan" required>
        <input type="text" name="passport" placeholder="Nomor Paspor" required>

        <textarea name="alamat" placeholder="Alamat Lengkap" rows="3" required></textarea>

        <button type="submit">Daftar Haji Furoda</button>
    </form>
</div>
</body>
</html>
