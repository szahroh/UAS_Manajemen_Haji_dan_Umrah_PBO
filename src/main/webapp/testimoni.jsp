<%-- 
    Document   : testimonial
    Created on : Dec 15, 2025, 9:49:01 AM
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

<div class="container py-5">
    <div class="text-center mb-5">
        <h2>Kata Jamaah Kami</h2>
        <p class="text-muted">Pengalaman ibadah bersama kami</p>
    </div>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="card h-100 shadow border-0 text-center p-4">
                <i class="fas fa-quote-left fa-2x text-primary mb-3"></i>
                <p>
                    Alhamdulillah ibadah jadi tenang dan nyaman. Pembimbing sangat sabar.
                </p>
                <h5 class="mt-3 mb-0">Ahmad Fauzi</h5>
                <small>Jamaah Umroh</small>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card h-100 shadow border-0 text-center p-4">
                <i class="fas fa-quote-left fa-2x text-primary mb-3"></i>
                <p>
                    Pelayanan luar biasa, hotel dekat Masjidil Haram, makanan enak.
                </p>
                <h5 class="mt-3 mb-0">Siti Aminah</h5>
                <small>Jamaah Haji</small>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card h-100 shadow border-0 text-center p-4">
                <i class="fas fa-quote-left fa-2x text-primary mb-3"></i>
                <p>
                    Sangat direkomendasikan. Admin responsif dan profesional.
                </p>
                <h5 class="mt-3 mb-0">Muhammad Rizki</h5>
                <small>Jamaah Umroh</small>
            </div>
        </div>

    </div>

    <div class="text-center mt-5">
        <a href="index.jsp" class="btn btn-outline-primary">← Kembali ke Home</a>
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
