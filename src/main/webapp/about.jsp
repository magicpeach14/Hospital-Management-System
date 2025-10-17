<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - Hospital Management System</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #1a73e8;
            --primary-dark: #0d47a1;
            --secondary: #34a853;
            --accent: #fbbc05;
            --light: #f8f9fa;
            --dark: #202124;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: #333;
        }
        
        .navbar {
            background: rgba(255, 255, 255, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
        }
        
        .navbar-brand {
            font-weight: 700;
            color: var(--primary) !important;
            font-size: 1.5rem;
        }
        
        .about-hero {
            background: linear-gradient(135deg, rgba(26, 115, 232, 0.9), rgba(52, 168, 83, 0.9)),
                        url('https://images.unsplash.com/photo-1586773860418-d37222d8fce3?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 100px 0;
            text-align: center;
            margin-bottom: 50px;
        }
        
        .about-content {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            padding: 50px;
            margin-bottom: 50px;
            backdrop-filter: blur(10px);
        }
        
        .feature-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            height: 100%;
            border: 1px solid rgba(0, 0, 0, 0.05);
        }
        
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        }
        
        .feature-icon {
            font-size: 3rem;
            color: var(--primary);
            margin-bottom: 20px;
        }
        
        .stat-number {
            font-size: 3rem;
            font-weight: 700;
            color: var(--primary);
            display: block;
        }
        
        .stat-label {
            font-size: 1.1rem;
            color: #666;
            font-weight: 500;
        }
        
        .timeline {
            position: relative;
            padding-left: 30px;
        }
        
        .timeline::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 3px;
            background: var(--primary);
        }
        
        .timeline-item {
            position: relative;
            margin-bottom: 30px;
            padding-left: 30px;
        }
        
        .timeline-item::before {
            content: '';
            position: absolute;
            left: -38px;
            top: 5px;
            width: 15px;
            height: 15px;
            border-radius: 50%;
            background: var(--primary);
            border: 3px solid white;
            box-shadow: 0 0 0 3px var(--primary);
        }
        
        .team-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease;
            text-align: center;
        }
        
        .team-card:hover {
            transform: translateY(-5px);
        }
        
        .team-img {
            width: 100%;
            height: 250px;
            object-fit: cover;
        }
        
        .back-home {
            background: var(--primary);
            color: white;
            padding: 12px 30px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 2px solid var(--primary);
        }
        
        .back-home:hover {
            background: transparent;
            color: var(--primary);
        }
        
        .section-title {
            color: var(--primary);
            font-weight: 700;
            margin-bottom: 30px;
            position: relative;
            display: inline-block;
        }
        
        .section-title::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 0;
            width: 50%;
            height: 3px;
            background: var(--secondary);
        }
        
        .value-card {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            height: 100%;
            transition: transform 0.3s ease;
        }
        
        .value-card:hover {
            transform: scale(1.05);
        }
        
        .value-icon {
            font-size: 2.5rem;
            margin-bottom: 20px;
            color: var(--accent);
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-light sticky-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <i class="fas fa-hospital me-2"></i>MediCare System
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="index.jsp"><i class="fas fa-home me-1"></i>Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="about.jsp"><i class="fas fa-info-circle me-1"></i>About Us</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="contact.jsp"><i class="fas fa-phone me-1"></i>Contact</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="login.jsp"><i class="fas fa-sign-in-alt me-1"></i>Login</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="about-hero">
        <div class="container">
            <h1 class="display-3 fw-bold mb-4">About MediCare System</h1>
            <p class="lead fs-4">Transforming Healthcare Through Technology and Compassion</p>
        </div>
    </section>

    <!-- Main Content -->
    <div class="container">
        <!-- Mission & Vision -->
        <div class="about-content">
            <div class="row">
                <div class="col-lg-6 mb-4">
                    <h2 class="section-title">Our Mission</h2>
                    <p class="fs-5">To provide a comprehensive, integrated hospital management system that enhances patient care, streamlines medical operations, and empowers healthcare professionals to deliver exceptional service with efficiency and compassion.</p>
                </div>
                <div class="col-lg-6 mb-4">
                    <h2 class="section-title">Our Vision</h2>
                    <p class="fs-5">To be the leading healthcare management platform that revolutionizes patient care through innovative technology, creating a seamless experience for patients, doctors, and healthcare administrators alike.</p>
                </div>
            </div>
        </div>

        <!-- Statistics -->
        <div class="about-content">
            <h2 class="section-title text-center mb-5">Our Impact in Numbers</h2>
            <div class="row text-center">
                <div class="col-md-3 col-6 mb-4">
                    <span class="stat-number">50K+</span>
                    <span class="stat-label">Patients Served</span>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <span class="stat-number">500+</span>
                    <span class="stat-label">Medical Professionals</span>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <span class="stat-number">25+</span>
                    <span class="stat-label">Years of Excellence</span>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <span class="stat-number">99%</span>
                    <span class="stat-label">Satisfaction Rate</span>
                </div>
            </div>
        </div>

        <!-- Features -->
        <div class="about-content">
            <h2 class="section-title text-center mb-5">Why Choose Our System?</h2>
            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <i class="fas fa-clock feature-icon"></i>
                        <h4>24/7 Availability</h4>
                        <p>Round-the-clock access to medical services and support for all your healthcare needs.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <i class="fas fa-shield-alt feature-icon"></i>
                        <h4>Secure & Private</h4>
                        <p>Advanced security measures to protect patient data and ensure complete privacy.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <i class="fas fa-bolt feature-icon"></i>
                        <h4>Fast & Efficient</h4>
                        <p>Streamlined processes that reduce waiting times and improve service delivery.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <i class="fas fa-mobile-alt feature-icon"></i>
                        <h4>Mobile Friendly</h4>
                        <p>Access your medical records and book appointments from any device, anywhere.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <i class="fas fa-chart-line feature-icon"></i>
                        <h4>Real-time Analytics</h4>
                        <p>Comprehensive reporting and analytics for better healthcare decision-making.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card">
                        <i class="fas fa-hand-holding-heart feature-icon"></i>
                        <h4>Patient Centric</h4>
                        <p>Designed with patients in mind, ensuring comfort and convenience at every step.</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Core Values -->
        <div class="about-content">
            <h2 class="section-title text-center mb-5">Our Core Values</h2>
            <div class="row g-4">
                <div class="col-lg-3 col-md-6">
                    <div class="value-card">
                        <i class="fas fa-heart value-icon"></i>
                        <h4>Compassion</h4>
                        <p>Putting patients first with empathy and understanding in all interactions.</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="value-card">
                        <i class="fas fa-star value-icon"></i>
                        <h4>Excellence</h4>
                        <p>Striving for the highest standards in healthcare delivery and service.</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="value-card">
                        <i class="fas fa-users value-icon"></i>
                        <h4>Collaboration</h4>
                        <p>Working together as a team to achieve the best patient outcomes.</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="value-card">
                        <i class="fas fa-lightbulb value-icon"></i>
                        <h4>Innovation</h4>
                        <p>Embracing new technologies and methods to improve healthcare.</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Timeline -->
        <div class="about-content">
            <h2 class="section-title text-center mb-5">Our Journey</h2>
            <div class="timeline">
                <div class="timeline-item">
                    <h4>1999 - Foundation</h4>
                    <p>Established with a vision to revolutionize healthcare management through technology.</p>
                </div>
                <div class="timeline-item">
                    <h4>2005 - Digital Transformation</h4>
                    <p>Launched our first electronic medical records system, setting new industry standards.</p>
                </div>
                <div class="timeline-item">
                    <h4>2012 - National Expansion</h4>
                    <p>Expanded services to multiple states, serving over 100 hospitals nationwide.</p>
                </div>
                <div class="timeline-item">
                    <h4>2018 - Mobile Platform</h4>
                    <p>Introduced mobile applications for patients and doctors, enhancing accessibility.</p>
                </div>
                <div class="timeline-item">
                    <h4>2023 - AI Integration</h4>
                    <p>Implemented artificial intelligence for predictive analytics and improved diagnostics.</p>
                </div>
            </div>
        </div>

        <!-- Back to Home -->
        <div class="text-center mt-5">
            <a href="index.jsp" class="back-home">
                <i class="fas fa-arrow-left me-2"></i>Back to Homepage
            </a>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-white mt-5 py-4">
        <div class="container">
            <div class="row">
                <div class="col-md-6">
                    <h5><i class="fas fa-hospital me-2"></i>MediCare System</h5>
                    <p>Transforming healthcare through innovative technology and compassionate service.</p>
                </div>
                <div class="col-md-6 text-end">
                    <p>&copy; 2024 Hospital Management System. All rights reserved.</p>
                </div>
            </div>
        </div>
    </footer>

    <!-- Bootstrap JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>