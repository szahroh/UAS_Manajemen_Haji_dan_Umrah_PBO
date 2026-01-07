<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Pengurusan Dokumen</title>

<style>
body {
    background: #f4f6f8;
    font-family: Arial;
}
.box {
    width: 450px;
    margin: 50px auto;
    background: white;
    padding: 25px;
    border-radius: 8px;
}
h2 {
    color: #198754;
}
button {
    background: #fd7e14;
    color: white;
    border: none;
    padding: 10px;
    width: 100%;
}
</style>
</head>

<body>

<div class="box">
<h2>Pengurusan Dokumen</h2>

<form action="${pageContext.request.contextPath}/pengurusan-dokumen" method="POST">

    Nama:<br>
    <input type="text" name="nama" required><br><br>

    Email:<br>
    <input type="email" name="email" required><br><br>

    No HP:<br>
    <input type="text" name="noHP" required><br><br>

    Jenis Dokumen:<br>
    <select name="jenisDokumen" required>
        <option>Paspor</option>
        <option>Visa</option>
        <option>Vaksin</option>
    </select><br><br>

    Keterangan:<br>
    <textarea name="keterangan"></textarea><br><br>

    <button type="submit">Ajukan Dokumen</button>
</form>

</div>

</body>
</html>

