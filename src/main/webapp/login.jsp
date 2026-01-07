<%-- 
    Document   : Login
    Created on : Dec 28, 2025, 8:30:45 PM
    Author     : Zahro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <title>MYHajiUmrah - Sistem Manajemen Haji dan Umroh</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="haji, umroh, manajemen haji" name="keywords">
    <meta content="Sistem Manajemen Haji dan Umroh" name="description">

    <%-- DEBUG: Tampilkan context path --%>
    <% 
        String contextPath = request.getContextPath();
        if(contextPath.equals("")) {
            contextPath = "";
        }
    %>
   
    <link href="resources/img/favicon.ico" rel="icon">

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Josefin+Sans:wght@600;700&family=Open+Sans&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Bootstrap 5 CSS (CDN sebagai fallback) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Local CSS Files -->
    <link href="resources/css/bootstrap.min.css" rel="stylesheet">
    <link href="resources/lib/animate/animate.min.css" rel="stylesheet">
    <link href="resources/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="resources/lib/lightbox/css/lightbox.min.css" rel="stylesheet">
    <link href="resources/css/style.css" rel="stylesheet">
    
 
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-4">

            <div class="card shadow">
                <div class="card-body">
                    <h4 class="text-center mb-4">Login</h4>

                    <% if (request.getParameter("error") != null) { %>
                        <div class="alert alert-danger">
                            Email atau password salah!
                        </div>
                    <% } %>

                    <form action="login" method="post">
                        <div class="mb-3">
                            <label>Email</label>
                            <input type="email" name="email"
                                   class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label>Password</label>
                            <input type="password" name="password"
                                   class="form-control" required>
                        </div>

                        <button class="btn btn-success w-100" type="submit">
                            Login
                        </button>
                    </form>

                    <div class="text-center mt-3">
                        <a href="index.jsp">← Kembali ke Home</a>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>
   <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <!-- Bootstrap Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Local Library Scripts -->
    <script src="resources/lib/wow/wow.min.js"></script>
    <script src="resources/lib/easing/easing.min.js"></script>
    <script src="resources/lib/waypoints/waypoints.min.js"></script>
    <script src="resources/lib/owlcarousel/owl.carousel.min.js"></script>
    <script src="resources/lib/counterup/counterup.min.js"></script>
    <script src="resources/lib/parallax/parallax.min.js"></script>
    <script src="resources/lib/lightbox/js/lightbox.min.js"></script>

    <!-- Main JS -->
    <script src="resources/js/main.js"></script>

    <!-- Custom Script -->
    <script>
</body>
</html>
