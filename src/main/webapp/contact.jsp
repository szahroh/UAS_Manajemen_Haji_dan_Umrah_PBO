<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <title>Contact | MYHajiUmrah</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">

    <%-- Ambil context path --%>
    <% 
        String contextPath = request.getContextPath();
        if(contextPath.equals("")) {
            contextPath = "";
        }
    %>

    <!-- Favicon -->
    <link rel="icon" href="resources/img/favicon.ico">

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Josefin+Sans:wght@600;700&family=Open+Sans&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Libraries -->
    <link href="resources/lib/animate/animate.min.css" rel="stylesheet">

    <!-- Local CSS -->
    <link href="resources/css/bootstrap.min.css" rel="stylesheet">
    <link href="resources/css/style.css" rel="stylesheet">
    
    <!-- Custom Style untuk konsistensi -->
<!--    <style>
        /* Pastikan konsisten dengan halaman lain */
        :root {
            --primary-blue: #0d6efd;
            --light-blue: #e3f2fd;
            --dark-blue: #0a58ca;
            --white: #ffffff;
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
        
        /* Navbar styling */
        .navbar-dark.bg-primary {
            background-color: var(--primary-blue) !important;
        }
        
        .nav-item .nav-link {
            color: var(--white) !important;
        }
        
        .nav-item .nav-link.active {
            background-color: var(--dark-blue) !important;
            border-radius: 5px;
        }
        
        /* Contact form styling */
        .form-control:focus {
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.25);
        }
        
        /* Footer styling */
        .footer {
            background: linear-gradient(135deg, var(--primary-blue) 0%, var(--dark-blue) 100%);
            color: white;
        }
        
        .footer .btn-link {
            color: rgba(255,255,255,0.8);
            text-decoration: none;
            padding: 5px 0;
            display: block;
        }
        
        .footer .btn-link:hover {
            color: white;
            text-decoration: underline;
        }
        
        /* Back to top button */
        .back-to-top {
            position: fixed;
            bottom: 30px;
            right: 30px;
            z-index: 99;
            border-radius: 50%;
            width: 50px;
            height: 50px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 3px 10px rgba(0,0,0,0.2);
        }
        
        .back-to-top:hover {
            background-color: var(--dark-blue) !important;
            transform: translateY(-3px);
        }
        
        /* Map iframe */
        iframe {
            border-radius: 10px;
            border: 2px solid var(--primary-blue);
        }
        
        /* Gallery images */
        .img-fluid {
            border-radius: 5px;
            transition: transform 0.3s;
        }
        
        .img-fluid:hover {
            transform: scale(1.05);
        }
        
        /* Top bar text colors */
        .top-bar .text-white {
            color: #333 !important;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .top-bar .d-none.d-lg-block {
                display: none !important;
            }
            
            .col-lg-5, .col-lg-7 {
                margin-bottom: 30px;
            }
        }
    </style>-->
</head>

<body>

<!-- TOP BAR -->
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
                        <div class="btn-square bg-primary">
                            <i class="fa fa-phone-alt text-white"></i>
                        </div>
                        <div class="ms-2">
                            <h6 class="text-primary mb-0">Call Us</h6>
                            <span class="text-dark">+6283128325883</span>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4">
                    <div class="d-flex justify-content-end">
                        <div class="btn-square bg-primary">
                            <i class="fa fa-envelope text-white"></i>
                        </div>
                        <div class="ms-2">
                            <h6 class="text-primary mb-0">Mail Us</h6>
                            <span class="text-dark">admin@gmail.com</span>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4">
                    <div class="d-flex justify-content-end">
                        <div class="btn-square bg-primary">
                            <i class="fa fa-map-marker-alt text-white"></i>
                        </div>
                        <div class="ms-2">
                            <h6 class="text-primary mb-0">Address</h6>
                            <span class="text-dark">123,INA</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- NAVBAR -->
<div class="container-fluid bg-secondary px-0 wow fadeIn" data-wow-delay="0.1s">
    <nav class="navbar navbar-expand-lg bg-primary navbar-dark px-4 py-lg-0">
        <a href="index.jsp" class="navbar-brand d-flex d-lg-none">
            <h1 class="m-0 text-secondary">MYHajiUmrah</h1>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarCollapse">
            <div class="navbar-nav me-auto">
                <a href="index.jsp" class="nav-item nav-link">Home</a>
                <a href="about.jsp" class="nav-item nav-link">About</a>
                <a href="service.jsp" class="nav-item nav-link">Service</a>
                <a href="testimoni.jsp" class="nav-item nav-link active">Testimoni</a>
                <a href="contact.jsp" class="nav-item nav-link active">Contact</a>
            </div>
        </div>
    </nav>
</div>

<!-- CONTACT -->
<div class="container-fluid py-5">
    <div class="container">
        <div class="row g-5">
            <div class="col-lg-5 wow fadeIn" data-wow-delay="0.1s">
                <p class="section-title bg-white text-start text-primary pe-3">Contact</p>
                <h1 class="display-6 mb-4">Hubungi Kami</h1>
                <p class="mb-4">Kami siap membantu Anda untuk informasi lebih lanjut mengenai layanan haji dan umroh kami. Jangan ragu untuk menghubungi kami.</p>
                
                <!-- Contact Info Boxes -->
                <div class="mb-4">
                    <div class="d-flex align-items-center mb-3">
                        <div class="btn-square bg-primary flex-shrink-0">
                            <i class="fa fa-phone-alt text-white"></i>
                        </div>
                        <div class="ms-3">
                            <h6 class="text-primary mb-0">Telepon</h6>
                            <p class="mb-0">+012 345 6789</p>
                        </div>
                    </div>
                    
                    <div class="d-flex align-items-center mb-3">
                        <div class="btn-square bg-primary flex-shrink-0">
                            <i class="fa fa-envelope text-white"></i>
                        </div>
                        <div class="ms-3">
                            <h6 class="text-primary mb-0">Email</h6>
                            <p class="mb-0">info@domain.com</p>
                        </div>
                    </div>
                    
                    <div class="d-flex align-items-center">
                        <div class="btn-square bg-primary flex-shrink-0">
                            <i class="fa fa-map-marker-alt text-white"></i>
                        </div>
                        <div class="ms-3">
                            <h6 class="text-primary mb-0">Alamat</h6>
                            <p class="mb-0">123 Street, Indonesia</p>
                        </div>
                    </div>
                </div>
                
                <iframe class="w-100"
                        src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3966.521260322283!2d106.8195613506864!3d-6.194741395493371!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x2e69f5390917b759%3A0x6b45e67356080477!2sJakarta%2C%20Indonesia!5e0!3m2!1sen!2s!4v1638957312905!5m2!1sen!2s"
                        style="height:300px;border:0;" allowfullscreen loading="lazy"></iframe>
            </div>

            <div class="col-lg-7 wow fadeIn" data-wow-delay="0.3s">
                <form>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" class="form-control" id="name" placeholder="Your Name">
                                <label for="name">Nama Lengkap</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="email" class="form-control" id="email" placeholder="Your Email">
                                <label for="email">Email</label>
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="form-floating">
                                <input type="text" class="form-control" id="subject" placeholder="Subject">
                                <label for="subject">Subjek</label>
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="form-floating">
                                <textarea class="form-control" placeholder="Leave a message here" id="message" style="height: 150px"></textarea>
                                <label for="message">Pesan</label>
                            </div>
                        </div>
                        <div class="col-12">
                            <button class="btn btn-primary py-3 px-5" type="submit">Kirim Pesan</button>
                        </div>
                    </div>
                </form>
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

<!-- BACK TO TOP -->
<a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top">
    <i class="bi bi-arrow-up"></i>
</a>

<!-- JS -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- Local JS -->
<script src="resources/lib/wow/wow.min.js"></script>
<script src="resources/js/main.js"></script>

<!--<script>
    // Initialize WOW.js
    new WOW().init();
    
    // Set current year in footer
    document.getElementById('currentYear').textContent = new Date().getFullYear();
    
    // Form validation
    document.addEventListener('DOMContentLoaded', function() {
        const form = document.querySelector('form');
        if(form) {
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                
                const name = document.getElementById('name').value;
                const email = document.getElementById('email').value;
                const message = document.getElementById('message').value;
                
                if(name && email && message) {
                    alert('Terima kasih! Pesan Anda telah dikirim. Kami akan menghubungi Anda segera.');
                    form.reset();
                } else {
                    alert('Harap lengkapi semua field yang diperlukan.');
                }
            });
        }
        
        // Debug: check CSS loading
        console.log('=== CONTACT.JSP CSS CHECK ===');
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