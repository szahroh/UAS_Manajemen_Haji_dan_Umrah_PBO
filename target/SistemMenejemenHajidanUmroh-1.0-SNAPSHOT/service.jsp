<%--
    Document   : service
    Created on : Dec 15, 2025
    Author     : Zahro
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <title>Layanan Haji & Umroh</title>
        <meta content="width=device-width, initial-scale=1.0" name="viewport">

        <%-- Ambil context path --%>
        <% 
            String contextPath = request.getContextPath();
            if(contextPath.equals("")) {
                contextPath = "";
            }
        %>

        <!-- Favicon -->
        <link href="resources/img/favicon.ico" rel="icon">

        <!-- Google Fonts -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Josefin+Sans:wght@600;700&family=Open+Sans&display=swap" rel="stylesheet">

        <!-- Icon -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

        <!-- Bootstrap CSS (Gunakan yang sama dengan index) -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">

        <!-- Local CSS Files (path relatif) -->
        <link href="resources/css/bootstrap.min.css" rel="stylesheet">
        <link href="resources/lib/animate/animate.min.css" rel="stylesheet">
        <link href="resources/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
        <link href="resources/css/style.css" rel="stylesheet">
        
        <!-- Tambah style biru putih konsisten -->
<!--        <style>
            /* Pastikan konsisten dengan index.jsp */
            :root {
                --primary-blue: #0d6efd;
                --light-blue: #e3f2fd;
                --dark-blue: #0a58ca;
                --white: #ffffff;
            }
            
            /* Hero Header */
            .hero-header {
                background: linear-gradient(rgba(13, 110, 253, 0.9), rgba(10, 88, 202, 0.9)), url('resources/img/carousel-1.jpg');
                background-position: center center;
                background-repeat: no-repeat;
                background-size: cover;
                padding: 120px 0 80px;
                color: white;
            }
            
            .hero-header h1 {
                font-size: 3.5rem;
                font-weight: 700;
                margin-bottom: 20px;
                text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            }
            
            .hero-header p {
                font-size: 1.2rem;
                max-width: 700px;
                margin: 0 auto;
                opacity: 0.9;
            }
            
            .breadcrumb {
                background: transparent;
                padding: 0;
                margin-bottom: 0;
            }
            
            .breadcrumb-item a {
                color: rgba(255,255,255,0.8);
                text-decoration: none;
            }
            
            .breadcrumb-item.active {
                color: white;
            }
            
            .breadcrumb-item+.breadcrumb-item::before {
                color: rgba(255,255,255,0.5);
            }
            
            .bg-primary {
                background-color: var(--primary-blue) !important;
            }
            
            .bg-secondary {
                background-color: var(--white) !important;
                border: 1px solid var(--primary-blue) !important;
            }
            
            .text-primary {
                color: var(--primary-blue) !important;
            }
            
            .btn-primary {
                background-color: var(--primary-blue) !important;
                border-color: var(--primary-blue) !important;
            }
            
            .btn-square {
                background-color: var(--primary-blue) !important;
            }
            
            .btn-square i {
                color: var(--white) !important;
            }
            
            .service-item {
                border: 1px solid var(--primary-blue);
                border-radius: 10px;
                transition: all 0.3s;
                height: 100%;
            }
            
            .service-item:hover {
                background-color: var(--light-blue);
                transform: translateY(-5px);
                box-shadow: 0 10px 25px rgba(13, 110, 253, 0.15);
            }
            
            .service-item .btn-square {
                width: 70px;
                height: 70px;
                display: flex;
                align-items: center;
                justify-content: center;
                border-radius: 10px;
            }
            
            /* Info boxes styling */
            .info-box {
                background: white;
                border-radius: 10px;
                padding: 20px;
                margin-bottom: 20px;
                border-left: 4px solid var(--primary-blue);
                box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            }
            
            .info-box i {
                font-size: 2rem;
                color: var(--primary-blue);
                margin-bottom: 15px;
            }
            
            /* Responsive */
            @media (max-width: 768px) {
                .hero-header {
                    padding: 80px 0 50px;
                }
                
                .hero-header h1 {
                    font-size: 2.5rem;
                }
                
                .service-item {
                    margin-bottom: 20px;
                }
            }
        </style>-->
    </head>

    <body>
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
        <div class="container-fluid bg-secondary px-0 wow fadeIn" data-wow-delay="0.1s">
            <div class="nav-bar">
                <nav class="navbar navbar-expand-lg bg-primary navbar-dark px-4 py-lg-0">
                    <a href="index.jsp" class="navbar-brand d-flex d-lg-none">
                        <h1 class="m-0 display-5 text-secondary">Layanan Kita</h1>
                    </a>
                    <button type="button" class="navbar-toggler me-0" data-bs-toggle="collapse"
                            data-bs-target="#navbarCollapse">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarCollapse">
                        <div class="navbar-nav me-auto">
                            <a href="index.jsp" class="nav-item nav-link">Home</a>
                            <a href="about.jsp" class="nav-item nav-link">About</a>
                            <a href="service.jsp" class="nav-item nav-link active">Service</a>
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

        <!-- HERO HEADER START -->
        <div class="container-fluid hero-header wow fadeIn" data-wow-delay="0.1s">
            <div class="container">
                <div class="row">
                    <div class="col-lg-10 mx-auto text-center">
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb justify-content-center">
                                <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                                <li class="breadcrumb-item active" aria-current="page">Services</li>
                            </ol>
                        </nav>
                        <h1 class="display-4 mb-4">Layanan Haji & Umroh Kami</h1>
                        <p class="lead mb-4">Kami menyediakan berbagai layanan lengkap untuk perjalanan ibadah Anda dengan fasilitas terbaik dan pelayanan maksimal</p>
                        
                        <!-- Quick Info Boxes -->
                        <div class="row mt-5">
                            <div class="col-md-4">
                                <div class="info-box text-center">
                                    <i class="fas fa-hands-helping"></i>
                                    <h5>Pelayanan Ramah</h5>
                                    <p>Tim kami siap membantu 24/7</p>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="info-box text-center">
                                    <i class="fas fa-shield-alt"></i>
                                    <h5>Aman & Terpercaya</h5>
                                    <p>Legalitas lengkap dan terdaftar</p>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="info-box text-center">
                                    <i class="fas fa-star"></i>
                                    <h5>Bersertifikat</h5>
                                    <p>Pembimbing ibadah bersertifikasi</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- HERO HEADER END -->

        <!-- SERVICES START -->
        <div class="container-fluid py-5">
            <div class="container">

                <!-- Title -->
                <div class="text-center mx-auto wow fadeIn" data-wow-delay="0.1s" style="max-width: 600px;">
                    <p class="section-title bg-white text-center text-primary px-3">Layanan</p>
                    <h1 class="display-6 mb-4">Layanan Haji & Umroh</h1>
                    <p>Kami menyediakan layanan resmi, aman, dan terpercaya untuk ibadah Anda</p>
                </div>

                <div class="row g-4 mt-4">
                    <!-- UMROH REGULER -->
                    <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay="0.1s">
                        <div class="service-item bg-light text-center h-100 p-4 shadow">
                            <div class="btn-square bg-primary mb-4 mx-auto">
                                <i class="fa fa-kaaba fa-2x text-white"></i>
                            </div>
                          <a href="formUmroh.jsp" class="text-decoration-none text-dark">
                                <h4 class="mb-3">Umroh Reguler </h4>
                            </a>
                            <p>
                                Program umroh reguler dengan jadwal pasti, hotel dekat Masjidil Haram serta pembimbing ibadah berpengalaman.
                            </p>
                        </div>
                    </div>


                    <!-- Haji Reguler -->
                    <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay="0.3s">
                        <div class="service-item bg-light text-center h-100 p-4 shadow">
                            <div class="btn-square bg-primary mb-4 mx-auto">
                                <i class="fas fa-mosque fa-2x text-white"></i>
                            </div>
                            <a href="hajiReguler.jsp" class="text-decoration-none text-dark">
                                <h4 class="mb-3">Haji Reguler</h4>
                            </a>
                            <p>
                                Program haji reguler dengan kuota pemerintah, akomodasi terjamin, dan bimbingan ibadah lengkap.
                            </p>
                        </div>
                    </div>

                    <!-- Haji Furoda -->
                    <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay="0.5s">
                        <div class="service-item bg-light text-center h-100 p-4 shadow">
                            <div class="btn-square bg-primary mb-4 mx-auto">
                                <i class="fa fa-star-and-crescent fa-2x text-white"></i>
                            </div>
                            <a href="hajiFuroda.jsp" class="text-decoration-none text-dark">
                                <h4 class="mb-3">Haji Furoda</h4>
                            </a>
                            <p>
                                Program haji tanpa antrian menggunakan visa mujamalah
                                dengan fasilitas eksklusif dan layanan premium.
                            </p>
                        </div>
                    </div>

                    <!-- Pengurusan Dokumen -->
                    <div class="col-lg-6 col-md-6 wow fadeIn" data-wow-delay="0.7s">
                        <div class="service-item bg-light text-center h-100 p-4 shadow">
                            <div class="btn-square bg-primary mb-4 mx-auto">
                                <i class="fa fa-passport fa-2x text-white"></i>
                            </div>
                            <a href="formDokumen.jsp" class="text-decoration-none text-dark">
                                <h4 class="mb-3">Pengurusan Dokumen</h4>
                            </a>
                            <p>
                                Pengurusan paspor, visa, vaksin, dan dokumen perjalanan
                                lainnya secara cepat, aman, dan terpercaya.
                            </p>
                        </div>
                    </div>

                    <!-- Bimbingan Manasik -->
                    <div class="col-lg-6 col-md-6 wow fadeIn" data-wow-delay="0.9s">
                        <div class="service-item bg-light text-center h-100 p-4 shadow">
                            <div class="btn-square bg-primary mb-4 mx-auto">
                                <i class="fa fa-user-check fa-2x text-white"></i>
                            </div>
                            <a href="formManasik.jsp" class="text-decoration-none text-dark">
                                <h4 class="mb-3">Bimbingan Manasik</h4>
                            </a>
                            <p>
                                Bimbingan manasik haji dan umroh secara teori & praktik
                                agar jamaah siap lahir dan batin.
                            </p>
                        </div>
                    </div>

                </div>
                
                <!-- Additional Info Section -->
                <div class="row mt-5 pt-5 wow fadeIn" data-wow-delay="0.1s">
                    <div class="col-lg-8 mx-auto text-center">
                        <div class="bg-light p-5 rounded" style="border: 2px solid var(--primary-blue);">
                            <h3 class="text-primary mb-4">Mengapa Memilih Layanan Kami?</h3>
                            <div class="row mt-4">
                                <div class="col-md-6 text-start">
                                    <p><i class="fas fa-check-circle text-primary me-2"></i> Tim berpengalaman lebih dari 10 tahun</p>
                                    <p><i class="fas fa-check-circle text-primary me-2"></i> Legalitas resmi dari Kementerian Agama</p>
                                    <p><i class="fas fa-check-circle text-primary me-2"></i> Hotel bintang 5 dekat Masjidil Haram</p>
                                </div>
                                <div class="col-md-6 text-start">
                                    <p><i class="fas fa-check-circle text-primary me-2"></i> Pembimbing ibadah bersertifikat</p>
                                    <p><i class="fas fa-check-circle text-primary me-2"></i> Transportasi eksklusif AC</p>
                                    <p><i class="fas fa-check-circle text-primary me-2"></i> Makanan halal dan bergizi</p>
                                </div>
                            </div>
                            <a href="contact.jsp" class="btn btn-primary btn-lg mt-4">Konsultasi Gratis</a>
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
        <!-- SERVICES END -->

        <!-- JS -->
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
        
        <!-- Local JS (path relatif) -->
        <script src="resources/lib/wow/wow.min.js"></script>
        <script src="resources/js/main.js"></script>

<!--        <script>
            new WOW().init();
            
            // Debug: cek apakah CSS terload
            window.addEventListener('load', function() {
                console.log('=== SERVICE.JSP CSS CHECK ===');
                var links = document.getElementsByTagName('link');
                for(var i = 0; i < links.length; i++) {
                    if(links[i].rel === 'stylesheet' && links[i].href.includes('style.css')) {
                        console.log('✅ CSS Loaded:', links[i].href);
                    }
                }
            });
        </script>-->

    </body>
</html>