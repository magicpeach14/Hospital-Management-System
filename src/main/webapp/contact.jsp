<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - Hospital Management System</title>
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
        
        .contact-hero {
            background: linear-gradient(135deg, rgba(26, 115, 232, 0.9), rgba(52, 168, 83, 0.9)),
                        url('https://images.unsplash.com/photo-1584467735871-8db9ac8e5e3a?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 80px 0;
            text-align: center;
            margin-bottom: 50px;
        }
        
        .contact-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            padding: 50px;
            margin-bottom: 50px;
            backdrop-filter: blur(10px);
        }
        
        .contact-info-card {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            border-radius: 15px;
            padding: 30px;
            height: 100%;
            transition: transform 0.3s ease;
        }
        
        .contact-info-card:hover {
            transform: translateY(-5px);
        }
        
        .contact-icon {
            font-size: 2.5rem;
            margin-bottom: 20px;
            color: var(--accent);
        }
        
        .info-item {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            border-left: 4px solid var(--primary);
        }
        
        .info-icon {
            font-size: 1.5rem;
            color: var(--primary);
            margin-right: 15px;
        }
        
        .form-control {
            border-radius: 10px;
            border: 2px solid #e9ecef;
            padding: 12px 15px;
            transition: all 0.3s ease;
        }
        
        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 0.2rem rgba(26, 115, 232, 0.25);
        }
        
        .btn-primary {
            background: var(--primary);
            border: none;
            padding: 12px 30px;
            border-radius: 50px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-primary:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
        }
        
        .department-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            border: 1px solid #e9ecef;
        }
        
        .department-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }
        
        .department-icon {
            font-size: 2rem;
            color: var(--primary);
            margin-bottom: 15px;
        }
        
        .map-container {
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        
        .emergency-banner {
            background: linear-gradient(135deg, #ff6b6b, #ee5a52);
            color: white;
            padding: 20px;
            border-radius: 15px;
            text-align: center;
            margin-bottom: 30px;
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
        
        .contact-method {
            text-align: center;
            padding: 20px;
        }
        
        .contact-method i {
            font-size: 2rem;
            color: var(--primary);
            margin-bottom: 15px;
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
                        <a class="nav-link" href="about.jsp"><i class="fas fa-info-circle me-1"></i>About Us</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="contact.jsp"><i class="fas fa-phone me-1"></i>Contact</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="login.jsp"><i class="fas fa-sign-in-alt me-1"></i>Login</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="contact-hero">
        <div class="container">
            <h1 class="display-3 fw-bold mb-4">Contact Us</h1>
            <p class="lead fs-4">We're Here to Help - Get in Touch With Our Healthcare Team</p>
        </div>
    </section>

    <!-- Main Content -->
    <div class="container">
        <!-- Emergency Banner -->
        <div class="emergency-banner">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h3 class="mb-2"><i class="fas fa-ambulance me-2"></i>Emergency Services Available 24/7</h3>
                    <p class="mb-0">Immediate medical attention for critical situations</p>
                </div>
                <div class="col-md-4 text-end">
                    <a href="tel:911" class="btn btn-light btn-lg">
                        <i class="fas fa-phone me-2"></i>Call 911
                    </a>
                </div>
            </div>
        </div>

        <div class="row">
            <!-- Contact Form -->
            <div class="col-lg-8 mb-4">
                <div class="contact-section">
                    <h2 class="section-title">Send Us a Message</h2>
                    <p class="mb-4">Have questions or need assistance? Fill out the form below and our team will get back to you within 24 hours.</p>
                    
                    <form id="contactForm">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="firstName" class="form-label">First Name *</label>
                                <input type="text" class="form-control" id="firstName" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="lastName" class="form-label">Last Name *</label>
                                <input type="text" class="form-control" id="lastName" required>
                            </div>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="email" class="form-label">Email Address *</label>
                                <input type="email" class="form-control" id="email" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="phone" class="form-label">Phone Number *</label>
                                <input type="tel" class="form-control" id="phone" required>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label for="subject" class="form-label">Subject *</label>
                            <select class="form-select" id="subject" required>
                                <option value="">Select a subject</option>
                                <option value="appointment">Appointment Booking</option>
                                <option value="general">General Inquiry</option>
                                <option value="emergency">Emergency Contact</option>
                                <option value="billing">Billing Inquiry</option>
                                <option value="technical">Technical Support</option>
                                <option value="feedback">Feedback & Suggestions</option>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label for="department" class="form-label">Department (Optional)</label>
                            <select class="form-select" id="department">
                                <option value="">Select department</option>
                                <option value="cardiology">Cardiology</option>
                                <option value="neurology">Neurology</option>
                                <option value="orthopedics">Orthopedics</option>
                                <option value="pediatrics">Pediatrics</option>
                                <option value="emergency">Emergency Medicine</option>
                                <option value="surgery">General Surgery</option>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label for="message" class="form-label">Message *</label>
                            <textarea class="form-control" id="message" rows="6" placeholder="Please describe your inquiry in detail..." required></textarea>
                        </div>
                        
                        <div class="mb-3 form-check">
                            <input type="checkbox" class="form-check-input" id="consent" required>
                            <label class="form-check-label" for="consent">
                                I agree to the terms and conditions and privacy policy
                            </label>
                        </div>
                        
                        <button type="submit" class="btn btn-primary btn-lg">
                            <i class="fas fa-paper-plane me-2"></i>Send Message
                        </button>
                    </form>
                </div>
            </div>
            
            <!-- Contact Information -->
            <div class="col-lg-4 mb-4">
                <div class="contact-info-card">
                    <i class="fas fa-info-circle contact-icon"></i>
                    <h3>Contact Information</h3>
                    <p>Reach out to us through any of the following methods:</p>
                    
                    <div class="info-item">
                        <i class="fas fa-map-marker-alt info-icon"></i>
                        <div>
                            <h5>Address</h5>
                            <p>123 Healthcare Avenue<br>Medical District<br>New York, NY 10001</p>
                        </div>
                    </div>
                    
                    <div class="info-item">
                        <i class="fas fa-phone info-icon"></i>
                        <div>
                            <h5>Phone Numbers</h5>
                            <p>Emergency: (555) 123-EMER<br>Main: (555) 123-4567<br>Appointments: (555) 123-APPT</p>
                        </div>
                    </div>
                    
                    <div class="info-item">
                        <i class="fas fa-envelope info-icon"></i>
                        <div>
                            <h5>Email</h5>
                            <p>info@medicaresystem.com<br>support@medicaresystem.com<br>emergency@medicaresystem.com</p>
                        </div>
                    </div>
                    
                    <div class="info-item">
                        <i class="fas fa-clock info-icon"></i>
                        <div>
                            <h5>Working Hours</h5>
                            <p>Emergency: 24/7<br>OPD: 8:00 AM - 8:00 PM<br>Administration: 9:00 AM - 5:00 PM</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Quick Contact Methods -->
        <div class="contact-section">
            <h2 class="section-title text-center mb-5">Quick Contact Methods</h2>
            <div class="row">
                <div class="col-md-3 col-6 mb-4">
                    <div class="contact-method">
                        <i class="fas fa-phone-alt"></i>
                        <h5>Call Us</h5>
                        <p>Direct line for quick assistance</p>
                        <a href="tel:5551234567" class="btn btn-outline-primary btn-sm">Call Now</a>
                    </div>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <div class="contact-method">
                        <i class="fas fa-comment-medical"></i>
                        <h5>Live Chat</h5>
                        <p>Instant messaging support</p>
                        <button class="btn btn-outline-primary btn-sm">Start Chat</button>
                    </div>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <div class="contact-method">
                        <i class="fas fa-video"></i>
                        <h5>Video Call</h5>
                        <p>Virtual consultations</p>
                        <button class="btn btn-outline-primary btn-sm">Schedule Call</button>
                    </div>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <div class="contact-method">
                        <i class="fas fa-calendar-check"></i>
                        <h5>Book Online</h5>
                        <p>Appointment scheduling</p>
                        <a href="login.jsp" class="btn btn-outline-primary btn-sm">Book Now</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Department Contacts -->
        <div class="contact-section">
            <h2 class="section-title text-center mb-5">Department Contacts</h2>
            <div class="row g-4">
                <div class="col-lg-3 col-md-6">
                    <div class="department-card">
                        <i class="fas fa-heartbeat department-icon"></i>
                        <h5>Cardiology</h5>
                        <p>Heart care specialists</p>
                        <small>Ext: 101</small>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="department-card">
                        <i class="fas fa-brain department-icon"></i>
                        <h5>Neurology</h5>
                        <p>Brain and nerve care</p>
                        <small>Ext: 102</small>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="department-card">
                        <i class="fas fa-bone department-icon"></i>
                        <h5>Orthopedics</h5>
                        <p>Bone and joint care</p>
                        <small>Ext: 103</small>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="department-card">
                        <i class="fas fa-baby department-icon"></i>
                        <h5>Pediatrics</h5>
                        <p>Child healthcare</p>
                        <small>Ext: 104</small>
                    </div>
                </div>
            </div>
        </div>

        <!-- Map Section -->
        <div class="contact-section">
            <h2 class="section-title text-center mb-5">Find Our Location</h2>
            <div class="map-container">
                <iframe 
                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3023.9503398796587!2d-73.99879992401412!3d40.725177971391275!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x89c259fcd0ad2b2d%3A0x5f13b9f16b30df0d!2s123%20Healthcare%20Ave%2C%20New%20York%2C%20NY%2010001!5e0!3m2!1sen!2sus!4v1690000000000!5m2!1sen!2sus" 
                    width="100%" 
                    height="400" 
                    style="border:0;" 
                    allowfullscreen="" 
                    loading="lazy" 
                    referrerpolicy="no-referrer-when-downgrade">
                </iframe>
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
                    <p>Always here to provide the best healthcare experience.</p>
                </div>
                <div class="col-md-6 text-end">
                    <p>&copy; 2024 Hospital Management System. All rights reserved.</p>
                    <div class="social-links">
                        <a href="#" class="text-white me-3"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="text-white me-3"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="text-white me-3"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#" class="text-white"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </footer>

    <!-- Bootstrap JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Form submission handling
        document.getElementById('contactForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Simple form validation
            const formData = {
                firstName: document.getElementById('firstName').value,
                lastName: document.getElementById('lastName').value,
                email: document.getElementById('email').value,
                phone: document.getElementById('phone').value,
                subject: document.getElementById('subject').value,
                department: document.getElementById('department').value,
                message: document.getElementById('message').value
            };
            
            // Here you would typically send the data to a server
            console.log('Form submitted:', formData);
            
            // Show success message
            alert('Thank you for your message! We will get back to you within 24 hours.');
            this.reset();
        });
    </script>
</body>
</html>