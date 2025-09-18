<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ParkEase - Web-Based Parking Management System</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #2C3E50;
            --secondary-color: #3498DB;
            --accent-color: #E74C3C;
            --success-color: #27AE60;
            --dark-color: #1A252F;
            --light-color: #ECF0F1;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            line-height: 1.6;
            color: var(--dark-color);
            overflow-x: hidden;
        }

        /* Animated Background */
        .hero-section {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            position: relative;
            overflow: hidden;
        }

        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 1000"><polygon fill="%23ffffff10" points="0,0 1000,300 1000,1000 0,700"/></svg>');
            background-size: cover;
            animation: float 20s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(1deg); }
        }

        .auth-btn {
            border-radius: 25px;
            padding: 8px 20px;
            font-weight: 500;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .btn-outline-primary {
            border-color: var(--secondary-color);
            color: var(--secondary-color);
        }

        .btn-outline-primary:hover {
            background-color: var(--secondary-color);
            border-color: var(--secondary-color);
            color: white;
            transform: translateY(-1px);
        }

        .btn-primary {
            background-color: var(--secondary-color);
            border-color: var(--secondary-color);
        }

        .btn-primary:hover {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            transform: translateY(-1px);
        }

        /* Navigation */
        .navbar {
            background: rgba(255, 255, 255, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
        }

        .navbar-brand {
            font-weight: 800;
            font-size: 1.8rem;
            color: var(--primary-color) !important;
        }

        .navbar-nav .nav-link {
            font-weight: 500;
            color: var(--primary-color) !important;
            margin: 0 10px;
            transition: all 0.3s ease;
            position: relative;
        }

        .navbar-nav .nav-link:hover {
            color: var(--secondary-color) !important;
            transform: translateY(-2px);
        }

        .navbar-nav .nav-link::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 50%;
            width: 0;
            height: 2px;
            background: var(--secondary-color);
            transition: all 0.3s ease;
            transform: translateX(-50%);
        }

        .navbar-nav .nav-link:hover::after {
            width: 80%;
        }

        /* Hero Section */
        .hero-content {
            position: relative;
            z-index: 2;
            padding: 120px 0;
            color: white;
        }

        .hero-title {
            font-size: 3.5rem;
            font-weight: 800;
            margin-bottom: 1.5rem;
            animation: fadeInUp 1s ease;
        }

        .hero-subtitle {
            font-size: 1.3rem;
            margin-bottom: 2rem;
            opacity: 0.9;
            animation: fadeInUp 1s ease 0.2s both;
        }

        .btn-hero {
            background: linear-gradient(135deg, var(--accent-color), #FF6B6B);
            border: none;
            padding: 15px 40px;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 50px;
            color: white;
            transition: all 0.3s ease;
            box-shadow: 0 10px 30px rgba(231, 76, 60, 0.3);
            animation: fadeInUp 1s ease 0.4s both;
        }

        .btn-hero:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(231, 76, 60, 0.4);
            color: white;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Features Section */
        .features-section {
            padding: 100px 0;
            background: #f8f9fa;
        }

        .feature-card {
            background: white;
            border-radius: 20px;
            padding: 40px 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.05);
            transition: all 0.4s ease;
            border: 1px solid rgba(0,0,0,0.05);
            position: relative;
            overflow: hidden;
        }

        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: linear-gradient(135deg, var(--secondary-color), var(--success-color));
            transform: scaleX(0);
            transition: transform 0.4s ease;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 60px rgba(0,0,0,0.1);
        }

        .feature-card:hover::before {
            transform: scaleX(1);
        }

        .feature-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--secondary-color), var(--success-color));
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: white;
            margin-bottom: 20px;
        }

        .feature-title {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 15px;
            color: var(--primary-color);
        }

        /* Stats Section */
        .stats-section {
            background: linear-gradient(135deg, var(--dark-color), var(--primary-color));
            color: white;
            padding: 80px 0;
            position: relative;
        }

        .stats-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="10" cy="10" r="1" fill="%23ffffff20"/><circle cx="90" cy="20" r="1" fill="%23ffffff20"/><circle cx="20" cy="80" r="1" fill="%23ffffff20"/><circle cx="80" cy="70" r="1" fill="%23ffffff20"/></svg>');
            background-size: 100px 100px;
            animation: drift 30s linear infinite;
        }

        @keyframes drift {
            from { background-position: 0 0; }
            to { background-position: 100px 100px; }
        }

        .stat-item {
            text-align: center;
            position: relative;
            z-index: 2;
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 800;
            color: var(--success-color);
            display: block;
        }

        .stat-label {
            font-size: 1.1rem;
            opacity: 0.9;
            margin-top: 10px;
        }

        /* How It Works Section */
        .process-section {
            padding: 100px 0;
            background: white;
        }

        .process-step {
            text-align: center;
            margin-bottom: 50px;
            position: relative;
        }

        .process-number {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--secondary-color), var(--success-color));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            font-weight: 800;
            color: white;
            margin: 0 auto 20px;
            position: relative;
            z-index: 2;
        }

        .process-step::after {
            content: '';
            position: absolute;
            top: 40px;
            left: 50%;
            width: 2px;
            height: 100px;
            background: linear-gradient(to bottom, var(--secondary-color), transparent);
            transform: translateX(-50%);
            z-index: 1;
        }

        .process-step:last-child::after {
            display: none;
        }

        /* CTA Section */
        .cta-section {
            background: linear-gradient(135deg, var(--accent-color), #FF6B6B);
            color: white;
            padding: 80px 0;
            text-align: center;
        }

        .cta-title {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 20px;
        }

        .btn-cta {
            background: white;
            color: var(--accent-color);
            padding: 15px 40px;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 50px;
            border: none;
            transition: all 0.3s ease;
            box-shadow: 0 10px 30px rgba(255,255,255,0.2);
        }

        .btn-cta:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(255,255,255,0.3);
            color: var(--accent-color);
        }

        /* Footer */
        .footer {
            background: var(--dark-color);
            color: white;
            padding: 60px 0 20px;
        }

        .footer-links a {
            color: #BDC3C7;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .footer-links a:hover {
            color: var(--secondary-color);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }

            .hero-subtitle {
                font-size: 1.1rem;
            }

            .feature-card {
                margin-bottom: 20px;
            }
        }
    </style>
</head>
<body>
<!-- Navigation -->
<nav class="navbar navbar-expand-lg navbar-light fixed-top">
    <div class="container">
        <a class="navbar-brand" href="#">
            <i class="fas fa-parking"></i> ParkEase
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="#home">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#features">Features</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#how-it-works">How It Works</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#contact">Contact</a>
                </li>
            </ul>
            <div class="d-flex">
                <a href="${pageContext.request.contextPath}/user-login" class="btn btn-outline-primary me-2 auth-btn">Login</a>
                <a href="${pageContext.request.contextPath}/user-signup" class="btn btn-primary auth-btn">Register</a>
            </div>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section id="home" class="hero-section">
    <div class="container hero-content">
        <div class="row align-items-center">
            <div class="col-lg-6">
                <h1 class="hero-title">Web-Based Parking Management</h1>
                <p class="hero-subtitle">Reserve, manage, and optimize your parking experience with our comprehensive web platform. Access from any browser, manage from anywhere.</p>
                <a href="#features" class="btn btn-hero">
                    <i class="fas fa-rocket me-2"></i>Explore Features
                </a>
            </div>
            <div class="col-lg-6">
                <div class="text-center">
                    <i class="fas fa-car" style="font-size: 15rem; opacity: 0.3;"></i>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Features Section -->
<section id="features" class="features-section">
    <div class="container">
        <div class="row">
            <div class="col-12 text-center mb-5">
                <h2 class="display-4 fw-bold mb-3">Why Choose Our Web Platform?</h2>
                <p class="lead">Experience comprehensive parking management through your browser</p>
            </div>
        </div>
        <div class="row">
            <div class="col-lg-4 col-md-6">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-globe"></i>
                    </div>
                    <h3 class="feature-title">Browser-Based Access</h3>
                    <p>Access our complete parking management system from any web browser. No installations needed - just login and manage your parking instantly.</p>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <h3 class="feature-title">Online Reservations</h3>
                    <p>Book parking spots in advance with our intuitive web interface. Real-time availability and flexible scheduling for all your parking needs.</p>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h3 class="feature-title">Analytics Dashboard</h3>
                    <p>Comprehensive web dashboard with detailed insights, occupancy tracking, and revenue analytics for data-driven parking management.</p>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-credit-card"></i>
                    </div>
                    <h3 class="feature-title">Online Payments</h3>
                    <p>Secure online payment processing with multiple payment methods. Instant transactions and automated billing through our web portal.</p>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-tasks"></i>
                    </div>
                    <h3 class="feature-title">Management Tools</h3>
                    <p>Comprehensive management suite with booking oversight, user administration, and operational controls accessible from any device.</p>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-user-cog"></i>
                    </div>
                    <h3 class="feature-title">User Portal</h3>
                    <p>Personalized user dashboard with booking history, preferences, account management, and notification settings all in one place.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Stats Section -->
<section class="stats-section">
    <div class="container">
        <div class="row">
            <div class="col-lg-3 col-md-6">
                <div class="stat-item">
                    <span class="stat-number">99%</span>
                    <div class="stat-label">System Uptime</div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6">
                <div class="stat-item">
                    <span class="stat-number">50K+</span>
                    <div class="stat-label">Web Bookings</div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6">
                <div class="stat-item">
                    <span class="stat-number">40%</span>
                    <div class="stat-label">Efficiency Increase</div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6">
                <div class="stat-item">
                    <span class="stat-number">24/7</span>
                    <div class="stat-label">Web Access</div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- How It Works Section -->
<section id="how-it-works" class="process-section">
    <div class="container">
        <div class="row">
            <div class="col-12 text-center mb-5">
                <h2 class="display-4 fw-bold mb-3">How Our Web Platform Works</h2>
                <p class="lead">Simple, efficient parking management in three steps</p>
            </div>
        </div>
        <div class="row">
            <div class="col-lg-4">
                <div class="process-step">
                    <div class="process-number">1</div>
                    <h3>Browse Available Spots</h3>
                    <p>Search for parking spots using our web interface. View real-time availability, locations, and pricing all in one dashboard.</p>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="process-step">
                    <div class="process-number">2</div>
                    <h3>Reserve Online</h3>
                    <p>Book your preferred parking spot through our secure web platform. Choose your duration and complete payment instantly online.</p>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="process-step">
                    <div class="process-number">3</div>
                    <h3>Manage Your Booking</h3>
                    <p>Access your reservation details through the web portal. Modify, extend, or cancel bookings with just a few clicks.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- CTA Section -->
<section class="cta-section">
    <div class="container">
        <div class="row">
            <div class="col-12 text-center">
                <h2 class="cta-title">Ready to Start Using Our Web Platform?</h2>
                <p class="lead mb-4">Join thousands of users managing their parking through our comprehensive web system</p>
                <a href="${pageContext.request.contextPath}/register" class="btn btn-cta me-3">
                    <i class="fas fa-user-plus me-2"></i>Create Account
                </a>
                <a href="#contact" class="btn btn-outline-light">
                    <i class="fas fa-envelope me-2"></i>Contact Support
                </a>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="footer" id="contact">
    <div class="container">
        <div class="row">
            <div class="col-lg-4 mb-4">
                <h5 class="mb-3">
                    <i class="fas fa-parking me-2"></i>ParkEase
                </h5>
                <p>Revolutionizing parking management with comprehensive web-based solutions for seamless parking experiences.</p>
                <div class="mt-3">
                    <a href="#" class="text-light me-3"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="text-light me-3"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="text-light me-3"><i class="fab fa-linkedin-in"></i></a>
                    <a href="#" class="text-light"><i class="fab fa-instagram"></i></a>
                </div>
            </div>
            <div class="col-lg-2 col-md-6 mb-4">
                <h6 class="mb-3">Platform</h6>
                <div class="footer-links">
                    <a href="#" class="d-block mb-2">Features</a>
                    <a href="#" class="d-block mb-2">Dashboard</a>
                    <a href="#" class="d-block mb-2">API Access</a>
                    <a href="#" class="d-block">Documentation</a>
                </div>
            </div>
            <div class="col-lg-2 col-md-6 mb-4">
                <h6 class="mb-3">Company</h6>
                <div class="footer-links">
                    <a href="#" class="d-block mb-2">About Us</a>
                    <a href="#" class="d-block mb-2">Careers</a>
                    <a href="#" class="d-block mb-2">News</a>
                    <a href="#" class="d-block">Blog</a>
                </div>
            </div>
            <div class="col-lg-2 col-md-6 mb-4">
                <h6 class="mb-3">Support</h6>
                <div class="footer-links">
                    <a href="#" class="d-block mb-2">Help Center</a>
                    <a href="#" class="d-block mb-2">Contact Us</a>
                    <a href="#" class="d-block mb-2">System Status</a>
                    <a href="#" class="d-block">Community</a>
                </div>
            </div>
            <div class="col-lg-2 col-md-6 mb-4">
                <h6 class="mb-3">Legal</h6>
                <div class="footer-links">
                    <a href="#" class="d-block mb-2">Privacy Policy</a>
                    <a href="#" class="d-block mb-2">Terms of Service</a>
                    <a href="#" class="d-block mb-2">Cookie Policy</a>
                    <a href="#" class="d-block">Compliance</a>
                </div>
            </div>
        </div>
        <hr class="my-4" style="border-color: #34495E;">
        <div class="row">
            <div class="col-12 text-center">
                <p class="mb-0">&copy; <%= new java.util.Date().getYear() + 1900 %> ParkEase Web Platform. All rights reserved. Made with ❤️ By PG-02</p>
            </div>
        </div>
    </div>
</footer>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script>
    // Smooth scrolling for navigation links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });

    // Navbar background on scroll
    window.addEventListener('scroll', function() {
        const navbar = document.querySelector('.navbar');
        if (window.scrollY > 50) {
            navbar.style.background = 'rgba(255, 255, 255, 0.98)';
            navbar.style.boxShadow = '0 2px 20px rgba(0,0,0,0.15)';
        } else {
            navbar.style.background = 'rgba(255, 255, 255, 0.95)';
            navbar.style.boxShadow = '0 2px 20px rgba(0,0,0,0.1)';
        }
    });

    // Animate stats when in view
    const observerOptions = {
        threshold: 0.7
    };

    const observer = new IntersectionObserver(function(entries) {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                const statNumbers = entry.target.querySelectorAll('.stat-number');
                statNumbers.forEach(stat => {
                    const finalNumber = stat.textContent;
                    const duration = 2000;

                    if (finalNumber !== '24/7') {
                        let current = 0;
                        const timer = setInterval(() => {
                            if (finalNumber === '99%') {
                                current += 1;
                                stat.textContent = current + '%';
                                if (current >= 99) clearInterval(timer);
                            } else if (finalNumber === '40%') {
                                current += 1;
                                stat.textContent = current + '%';
                                if (current >= 40) clearInterval(timer);
                            } else if (finalNumber === '50K+') {
                                current += 1000;
                                stat.textContent = (current/1000).toFixed(0) + 'K+';
                                if (current >= 50000) {
                                    stat.textContent = '50K+';
                                    clearInterval(timer);
                                }
                            }
                        }, 40);
                    }
                });
            }
        });
    }, observerOptions);

    const statsSection = document.querySelector('.stats-section');
    if (statsSection) {
        observer.observe(statsSection);
    }
</script>
</body>
</html>