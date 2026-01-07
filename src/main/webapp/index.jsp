<%-- 
    Document   : index
    Created on : Dec 15, 2025, 8:38:13 AM
    Author     : Zahro
--%>
<%

    model.User userLogin = (model.User) session.getAttribute("user");

  
    if (userLogin == null) {
      
        response.sendRedirect("login.jsp");
        return;
    }
%>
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

<body>

    
    <div id="spinner"
        class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
        <div class="spinner-border text-primary" role="status" style="width: 3rem; height: 3rem;"></div>
    </div>
    
    <!-- Top Bar -->
    <div class="container-fluid bg-secondary top-bar wow fadeIn" data-wow-delay="0.1s">
        <div class="row align-items-center h-100">
            <div class="col-lg-4 text-center text-lg-start">
                <a href="index.jsp">
                    <h1 class="display-5 text-primary m-0">MYHajiUmrah</h1>
                </a>
            </div>
            <div class="col-lg-8 d-none d-lg-block">
                <div class="row">
                    <div class="col-lg-4">
                        <div class="d-flex justify-content-end">
                            <div class="flex-shrink-0 btn-square bg-primary">
                                <i class="fa fa-phone-alt text-white"></i>
                            </div>
                            <div class="ms-2">
                                <h6 class="text-primary mb-0">Call Us</h6>
                                <span class="text-white">+6283128325883</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4">
                        <div class="d-flex justify-content-end">
                            <div class="flex-shrink-0 btn-square bg-primary">
                                <i class="fa fa-envelope-open text-white"></i>
                            </div>
                            <div class="ms-2">
                                <h6 class="text-primary mb-0">Mail Us</h6>
                                <span class="text-white">admin@gmail.com</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4">
                        <div class="d-flex justify-content-end">
                            <div class="flex-shrink-0 btn-square bg-primary">
                                <i class="fa fa-map-marker-alt text-white"></i>
                            </div>
                            <div class="ms-2">
                                <h6 class="text-primary mb-0">Address</h6>
                                <span class="text-white">123,INA</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Navigation -->
    <div class="container-fluid bg-secondary px-0 wow fadeIn" data-wow-delay="0.1s">
        <div class="nav-bar">
            <nav class="navbar navbar-expand-lg bg-primary navbar-dark px-4 py-lg-0">
                <a href="index.jsp" class="navbar-brand d-flex d-lg-none">
                    <h1 class="m-0 display-5 text-secondary">Haji dan Umrah</h1>
                </a>
                <button type="button" class="navbar-toggler me-0" data-bs-toggle="collapse"
                    data-bs-target="#navbarCollapse">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarCollapse">
                    <div class="navbar-nav me-auto">
                        <a href="index.jsp" class="nav-item nav-link active">Home</a>
                        <a href="about.jsp" class="nav-item nav-link">About</a>
                        <a href="service.jsp" class="nav-item nav-link">Service</a>
                         <a href="testimoni.jsp" class="nav-item nav-link">Testimoni</a>
                        <a href="contact.jsp" class="nav-item nav-link">Contact</a>
                    </div>
                    <div class="d-none d-lg-flex ms-auto">
                        <a class="btn btn-square btn-dark ms-2" href=""><i class="fab fa-twitter"></i></a>
                        <a class="btn btn-square btn-dark ms-2" href=""><i class="fab fa-facebook-f"></i></a>
                        <a class="btn btn-square btn-dark ms-2" href=""><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
            </nav>
        </div>
    </div>

    <!-- Carousel -->
    <div class="container-fluid p-0 wow fadeIn" data-wow-delay="0.1s">
        <div class="owl-carousel header-carousel py-5">
            <div class="container py-5">
                <div class="row g-5 align-items-center">
                    <div class="col-lg-6">
                        <div class="carousel-text">
                            <h1 class="display-1 text-uppercase mb-3">Sistem Manajemen Haji dan Umrah </h1>
                            <p class="fs-5 mb-5"> </p>
                            <div class="d-flex">
                                <a class="btn btn-primary py-3 px-4 me-3" href="register.jsp">Buat Akun</a>
                                <a class="btn btn-secondary py-3 px-4" href="login.jsp">Login</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="carousel-img">
                            <img class="w-100" src="resources/img/umroh1.jpg" alt="Image">
                        </div>
                    </div>
                </div>
            </div>
            <div class="container py-5">
                <div class="row g-5 align-items-center">
                    <div class="col-lg-6">
                        <div class="carousel-text">
                            <h1 class="display-1 text-uppercase mb-3">Sistem Manajemen Haji dan Umrah</h1>
                            <p class="fs-5 mb-5"> </p>
<!--                            <div class="d-flex mt-4">
                                <a class="btn btn-primary py-3 px-4 me-3" href="login">Login</a>
                                <a class="btn btn-secondary py-3 px-4" href="register">Daftar Sekarang</a>
                            </div>-->
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="carousel-img">
                            <img class="w-100" src="resources/img/silvia.png" alt="Image">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Video Section -->
    <div class="container-fluid bg-primary mb-5 wow fadeIn" data-wow-delay="0.1s">
        <div class="container">
            <div class="row g-0">
                <div class="col-lg-11">
                    <div class="h-100 py-5 d-flex align-items-center">
                        <button type="button" class="btn-play" data-bs-toggle="modal"
                            data-src="https://www.youtube.com/embed/DWRcNpR6Kdc" data-bs-target="#videoModal">
                            <span></span>
                        </button>
                        <h3 class="ms-5 mb-0 text-white">Sistem Manajemen Haji dan Umroh</h3>
                    </div>
                </div>
                <div class="d-none d-lg-block col-lg-1">
                    <div class="h-100 w-100 bg-secondary d-flex align-items-center justify-content-center">
                        <span class="text-white" style="transform: rotate(-90deg);">Scroll Down</span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Video Modal -->
    <div class="modal fade" id="videoModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content rounded-0">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Youtube Video</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="ratio ratio-16x9">
                        <iframe class="embed-responsive-item" src="" id="video" allowfullscreen
                            allowscriptaccess="always" allow="autoplay"></iframe>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- About Section -->
    <div class="container-fluid py-5">
        <div class="container">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6 wow fadeIn" data-wow-delay="0.2s">
                    <div class="umroh3.jpeg">
                        <img class="img-fluid w-100" src="resources/img/umroh3.jpeg" alt="umroh3.jpeg">
                    </div>
                </div>
                <div class="col-lg-6">
                    <p class="section-title bg-white text-start text-primary pe-3">About Us</p>
                    <h1 class="display-6 mb-4 wow fadeIn" data-wow-delay="0.2s">Trevel Haji & Umrah Terpercaya</h1>
                    <p class="mb-4 wow fadeIn" data-wow-delay="0.3s">Trevel Haji & Umrah yang sangat populer dan dipercayai oleh lebih dari 30.000 jamaah</p>
                    <div class="row g-4 pt-2">
                        <div class="col-sm-6 wow fadeIn" data-wow-delay="0.4s">
                            <div class="h-100">
                                <h3>Keunggulan Kita</h3>
                                <p></p>
                                <p class="text-dark"><i class="fa fa-check text-primary me-2">Bisa Berangkat Cepat</i>
                                     </p>
                                <p class="text-dark"><i class="fa fa-check text-primary me-2"></i>Fasilitas Semewah Mungkin</p>
                                <p class="text-dark mb-0"><i class="fa fa-check text-primary me-2"></i>Perjalanan Nyaman
                                    </p>
                            </div>
                        </div>
                        <div class="col-sm-6 wow fadeIn" data-wow-delay="0.5s">
                            <div class="h-100 bg-primary p-4 text-center">
                                <p class="fs-5 text-white">Daftar dibulan Januari akan mendapatkan potongan harga 20%</p>
                                <a class="btn btn-secondary py-2 px-4 mt-3" href=""></a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Services Section -->
    <div class="container-fluid py-5">
        <div class="container">
            <div class="row g-5">
                <div class="col-md-12 col-lg-4 col-xl-3 wow fadeIn" data-wow-delay="0.1s">
                    <div class="service-title">
                        <h1 class="display-6 mb-4">Layanan Yang Kami Sediakan</h1>
                        <p class="fs-5 mb-0"></p>
                    </div>
                </div>
                <div class="col-md-12 col-lg-8 col-xl-9">
                    <div class="row g-5">
                        <div class="col-sm-6 col-md-4 wow fadeIn" data-wow-delay="0.1s">
                            <div class="service-item h-100">
                                <div class="btn-square bg-light mb-4">
                                    <i class="fa fa-tint fa-2x text-secondary"></i>
                                </div>
                                <h3>Umrah Reguler</h3>
                                <p class="mb-2">Berangkat Umrah dengan harga yang terjangkau dan fasilitas yang bagus </p>
                                <a href="">Read More</a>
                            </div>
                        </div>
                        <div class="col-sm-6 col-md-4 wow fadeIn" data-wow-delay="0.3s">
                            <div class="service-item h-100">
                                <div class="btn-square bg-light mb-4">
                                    <i class="fa fa-hospital fa-2x text-secondary"></i>
                                </div>
                                <h3>Haji Reguler </h3>
                                <p class="mb-2">Brangkat Haji dengan Fasilitas yang nyaman dan harga yang terjangkau   </p>
                                <a href="">Read More</a>
                            </div>
                        </div>
                        <div class="col-sm-6 col-md-4 wow fadeIn" data-wow-delay="0.5s">
                            <div class="service-item h-100">
                                <div class="btn-square bg-light mb-4">
                                    <i class="fa fa-child fa-2x text-secondary"></i>
                                </div>
                                <h3>Haji Furoda</h3>
                                <p class="mb-2">Beangkiat Haji Secara Instan dan Terjamin</p>
                                <a href="">Read More</a>
                            </div>
                        </div>
<!--                        <div class="col-sm-6 col-md-4 wow fadeIn" data-wow-delay="0.1s">
                            <div class="service-item h-100">
                                <div class="btn-square bg-light mb-4">
                                    <i class="fa fa-utensils fa-2x text-secondary"></i>
                                </div>-->
<!--                                <h3>Bimbingan Manasik </h3>
                                <p class="mb-2">We're creating programs that address urgent needs while fostering
                                    long-term solutions for sustainable change.</p>
                                <a href="">Read More</a>
                            </div>
                        </div>
                        <div class="col-sm-6 col-md-4 wow fadeIn" data-wow-delay="0.3s">
                            <div class="service-item h-100">
                                <div class="btn-square bg-light mb-4">
                                    <i class="fa fa-book-reader fa-2x text-secondary"></i>
                                </div>
                                <h3>Primary Education</h3>
                                <p class="mb-2">We're creating programs that address urgent needs while fostering
                                    long-term solutions for sustainable change.</p>
                                <a href="">Read More</a>
                            </div>
                        </div>
                        <div class="col-sm-6 col-md-4 wow fadeIn" data-wow-delay="0.5s">
                            <div class="service-item h-100">
                                <div class="btn-square bg-light mb-4">
                                    <i class="fa fa-home fa-2x text-secondary"></i>
                                </div>
                                <h3>Residence Facilities</h3>
                                <p class="mb-2">We're creating programs that address urgent needs while fostering
                                    long-term solutions for sustainable change.</p>
                                <a href="">Read More</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>-->
        </div>
    </div>

    <!-- Stats Section -->
    <div class="container-fluid py-5">
        <div class="container">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6">
                    <div class="rounded overflow-hidden">
                        <div class="row g-0">
                            <div class="col-sm-6 wow fadeIn" data-wow-delay="0.1s">
                                <div class="text-center bg-primary py-5 px-4 h-100">
                                    <i class="fa fa-users fa-3x text-white mb-3"></i>
                                    <h1 class="display-5 mb-0 text-white" data-toggle="counter-up">500</h1>
                                    <span class="text-white">Team Kami</span>
                                </div>
                            </div>
                            <div class="col-sm-6 wow fadeIn" data-wow-delay="0.3s">
                                <div class="text-center bg-secondary py-5 px-4 h-100">
                                    <i class="fa fa-award fa-3x text-white mb-3"></i>
                                    <h1 class="display-5 text-white mb-0" data-toggle="counter-up">70</h1>
                                    <span class="text-white">Penghargaan Trevel Terbaik</span>
                                </div>
                            </div>
                            <div class="col-sm-6 wow fadeIn" data-wow-delay="0.5s">
                                <div class="text-center bg-secondary py-5 px-4 h-100">
                                    <i class="fa fa-tasks fa-3x text-white mb-3"></i>
                                    <h1 class="display-5 text-white mb-0" data-toggle="counter-up">3000</h1>
                                    <span class="text-white">Jamaah Yang sudah berangkat</span>
                                </div>
                            </div>
                            <div class="col-sm-6 wow fadeIn" data-wow-delay="0.7s">
                                <div class="text-center bg-primary py-5 px-4 h-100">
                                    <i class="fa fa-comments fa-3x text-white mb-3"></i>
                                    <h1 class="display-5 mb-0 text-white" data-toggle="counter-up">7000</h1>
                                    <span class="text-white">Testimoni</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6">
                    <p class="section-title bg-white text-start text-primary pe-3">Why Us!</p>
<!--                    <h1 class="display-6 mb-4 wow fadeIn" data-wow-delay="0.2s">Few Reasons Why People Choosing Us!</h1>
                    <p class="mb-4 wow fadeIn" data-wow-delay="0.3s">We believe in creating opportunities and empowering
                        communities through education, healthcare, and sustainable development. Your support helps us
                        bring smiles, hope, and a brighter future to those in need.</p>-->
                    <p class="text-dark wow fadeIn" data-wow-delay="0.4s"><i
                            class="fa fa-check text-primary me-2"></i>Legalitas Resmi Dari Kementrian agama</p>
                    <p class="text-dark wow fadeIn" data-wow-delay="0.5s"><i
                            class="fa fa-check text-primary me-2"></i>Pembimbing Jamaah Bersetifikat</p>
                    <p class="text-dark wow fadeIn" data-wow-delay="0.6s"><i
                            class="fa fa-check text-primary me-2"></i>Hotel di depan masjidil haram</p>
                    <div class="d-flex mt-4 wow fadeIn" data-wow-delay="0.7s">
<!--                        <a class="btn btn-primary py-3 px-4 me-3" href="">Donate Now</a>
                        <a class="btn btn-secondary py-3 px-4" href="">Join Us Now</a>-->
                    </div>
                </div>
            </div>
        </div>
    </div>
     <div class="container-fluid bg-primary py-5 mt-5 wow fadeIn" data-wow-delay="0.1s">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-7 text-center wow fadeIn" data-wow-delay="0.5s">
                    <h1 class="display-6 mb-4 text-white">Hubungi Kami</h1>
                    <div class="position-relative w-100 mb-2">
                        <input class="form-control border-0 w-100 ps-4 pe-5" type="text" placeholder="Enter Your Email"
                            style="height: 60px;">
                        <button type="button"
                            class="btn btn-lg-square shadow-none position-absolute top-0 end-0 mt-2 me-2"><i
                                class="fa fa-paper-plane text-primary fs-4"></i></button>
                    </div>
                    <p class="mb-0 text-white">Don't worry, we won't spam you with emails.</p>
                </div>
            </div>
        </div>
    </div>
    <div class="container-fluid footer py-5 wow fadeIn" data-wow-delay="0.1s">
        <div class="container">
            <div class="row g-5 py-5">
                <div class="col-lg-3 col-md-6">
                    <h4 class="text-light mb-4">Our Office</h4>
                    <p class="mb-2"><i class="fa fa-map-marker-alt me-3"></i>Jakarta Pusat, Indonesia</p>
                    <p class="mb-2"><i class="fa fa-phone-alt me-3"></i>+623128325883</p>
                    <p class="mb-2"><i class="fa fa-envelope me-3"></i>admin@gmail.com</p>
                    <div class="d-flex pt-3">
                        <a class="btn btn-square btn-primary me-2" href=""><i class="fab fa-x-twitter"></i></a>
                        <a class="btn btn-square btn-primary me-2" href=""><i class="fab fa-facebook-f"></i></a>
                        <a class="btn btn-square btn-primary me-2" href=""><i class="fab fa-youtube"></i></a>
                        <a class="btn btn-square btn-primary me-2" href=""><i class="fab fa-linkedin-in"></i></a>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <h4 class="text-light mb-4">Quick Links</h4>
                    <a class="btn btn-link" href="about.jsp">About Us</a>
                    <a class="btn btn-link" href="contact.jsp">Contact Us</a>
                    <a class="btn btn-link" href="service.jsp">Our Services</a>
                    <a class="btn btn-link" href="">Terms & Condition</a>
                    <a class="btn btn-link" href="">Support</a>
                </div>
                <div class="col-lg-3 col-md-6">
                    <h4 class="text-light mb-4">Business Hours</h4>
                    <p class="mb-1">Monday - Friday</p>
                    <h6 class="text-light">09:00 am - 07:00 pm</h6>
                    <p class="mb-1">Saturday</p>
                    <h6 class="text-light">09:00 am - 12:00 pm</h6>
                    <p class="mb-1">Sunday</p>
                    <h6 class="text-light">Closed</h6>
                </div>
                <div class="col-lg-3 col-md-6">
                    <h4 class="text-light mb-4">Gallery</h4>
                    <div class="row g-2">
                        <div class="col-4">
                            <img class="img-fluid w-100" src="resources/img/silvia.png" alt="">
                        </div>
                        <div class="col-4">
                            <img class="img-fluid w-100" src="resources/img/sifa.jpeg" alt="">
                        </div>
                        <div class="col-4">
                            <img class="img-fluid w-100" src="resources/img/riza.jpeg" alt="">
                        </div>
                        <div class="col-4">
                            <img class="img-fluid w-100" src="resources/img/roro.jpeg" alt="">
                        </div>
                        <div class="col-4">
                            <img class="img-fluid w-100" src="resources/img/awalin.jpeg" alt="">
                        </div>
                        <div class="col-4">
                            <img class="img-fluid w-100" src="resources/img/ivi.jpeg" alt="">
                        </div>
                    </div>
                </div>
            </div>
<!--            <div class="copyright pt-5">
                <div class="row">
                    <div class="col-md-6 text-center text-md-start mb-3 mb-md-0">
                        &copy; <a class="fw-semi-bold text-light" href="index.jsp">MYHajiUmrah</a>, All Right Reserved.
                    </div>
                    <div class="col-md-6 text-center text-md-end">
                        Designed By <a class="fw-semi-bold text-light" href="https://htmlcodex.com">HTML Codex</a>. Distributed by
                        <a class="fw-semi-bold text-light" href="https://themewagon.com">ThemeWagon</a>
                    </div>
                </div>
            </div>-->
        </div>
    </div>
    <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>

    <!-- Scripts -->
    <!-- jQuery -->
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
//        // Remove spinner on load
//        window.onload = function() {
//            document.getElementById('spinner').style.display = 'none';
//            
//            // Debug: Log all loaded CSS
//            console.log('=== CSS LOAD CHECK ===');
//            var links = document.getElementsByTagName('link');
//            for(var i = 0; i < links.length; i++) {
//                if(links[i].rel === 'stylesheet') {
//                    console.log('CSS Loaded:', links[i].href);
//                }
//            }
//            
//            // Test if local CSS loaded
//            var localCssLoaded = false;
//            for(var i = 0; i < links.length; i++) {
//                if(links[i].href.includes('style.css') && links[i].href.includes('resources')) {
//                    localCssLoaded = true;
//                    console.log('✅ Local CSS LOADED:', links[i].href);
//                    break;
//                }
//            }
//            
//            if(!localCssLoaded) {
//                console.warn('⚠️ Local CSS mungkin tidak load. Periksa path resources/css/style.css');
//                
//                // Tampilkan debug info
//                var debugInfo = document.querySelector('.debug-info');
//                if(debugInfo) {
//                    debugInfo.style.display = 'block';
//                    debugInfo.innerHTML = 'CSS belum load. Cek: resources/css/style.css';
//                }
//            }
//        };
//        
//        // Video modal
//        document.addEventListener('DOMContentLoaded', function() {
//            var videoModal = document.getElementById('videoModal');
//            if(videoModal) {
//                videoModal.addEventListener('show.bs.modal', function (event) {
//                    var button = event.relatedTarget;
//                    var videoSrc = button.getAttribute('data-src');
//                    var iframe = this.querySelector('iframe');
//                    iframe.src = videoSrc;
//                });
//                
//                videoModal.addEventListener('hide.bs.modal', function () {
//                    var iframe = this.querySelector('iframe');
//                    iframe.src = '';
//                });
//            }
//        });
    </script>

</body>
</html>