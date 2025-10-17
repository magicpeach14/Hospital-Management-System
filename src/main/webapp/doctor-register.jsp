<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Registration</title>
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
            --doctor-blue: #1976d2;
            --doctor-dark: #0d47a1;
            --teal: #00897b;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            background: 
                linear-gradient(135deg, rgba(25, 118, 210, 0.85), rgba(0, 137, 123, 0.85)),
                url('https://images.unsplash.com/photo-1551601651-2a8555f1a136?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80') no-repeat center center fixed;
            background-size: cover;
            padding: 20px;
            position: relative;
            overflow-x: hidden;
        }

        /* Home Button Styles */
        .home-button {
            position: fixed;
            top: 20px;
            left: 20px;
            z-index: 1000;
            background: rgba(255, 255, 255, 0.95);
            color: var(--doctor-blue);
            border: none;
            border-radius: 50px;
            padding: 12px 20px;
            font-weight: 600;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
        }

        .home-button:hover {
            background: white;
            color: var(--doctor-dark);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
        }

        /* Animated background elements */
        .bg-elements {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            overflow: hidden;
            z-index: -1;
        }

        .floating-icon {
            position: absolute;
            font-size: 1.5rem;
            color: rgba(255, 255, 255, 0.15);
            animation: float 20s infinite linear;
        }

        .floating-icon:nth-child(1) {
            top: 10%;
            left: 5%;
            animation-delay: 0s;
        }

        .floating-icon:nth-child(2) {
            top: 70%;
            left: 85%;
            animation-delay: -5s;
            font-size: 2rem;
        }

        .floating-icon:nth-child(3) {
            top: 80%;
            left: 15%;
            animation-delay: -10s;
            font-size: 1.8rem;
        }

        .floating-icon:nth-child(4) {
            top: 15%;
            left: 75%;
            animation-delay: -2s;
        }

        .floating-icon:nth-child(5) {
            top: 40%;
            left: 40%;
            animation-delay: -7s;
            font-size: 2.2rem;
        }

        @keyframes float {
            0% {
                transform: translateY(0) rotate(0deg);
                opacity: 0.7;
            }
            50% {
                opacity: 0.3;
            }
            100% {
                transform: translateY(-1000px) rotate(720deg);
                opacity: 0.7;
            }
        }

        .page-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .header-section {
            text-align: center;
            margin-bottom: 3rem;
            padding: 2rem 0;
            animation: fadeInDown 1s ease-out;
        }

        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .main-title {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 1rem;
            background: linear-gradient(135deg, var(--doctor-blue), var(--teal));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .subtitle {
            font-size: 1.2rem;
            color: white;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        .content-wrapper {
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 3rem;
            align-items: start;
        }

        .benefits-section {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 2.5rem;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .benefits-title {
            color: white;
            font-size: 1.8rem;
            margin-bottom: 2rem;
            text-align: center;
        }

        .benefit-item {
            display: flex;
            align-items: flex-start;
            margin-bottom: 2rem;
            padding: 1.5rem;
            background: rgba(255, 255, 255, 0.9);
            border-radius: 12px;
            transition: transform 0.3s ease;
        }

        .benefit-item:hover {
            transform: translateX(10px);
        }

        .benefit-icon {
            font-size: 2rem;
            margin-right: 1rem;
            background: linear-gradient(135deg, var(--doctor-blue), var(--teal));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .benefit-content h3 {
            color: var(--dark);
            margin-bottom: 0.5rem;
        }

        .benefit-content p {
            color: #64748b;
            line-height: 1.5;
        }

        .register-container {
            position: sticky;
            top: 20px;
            animation: fadeInUp 0.8s ease-out;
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

        .register-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 16px;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
            backdrop-filter: blur(15px);
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
        }

        .register-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(to right, var(--doctor-blue), var(--teal));
        }

        .register-header {
            text-align: center;
            margin-bottom: 1.5rem;
        }

        .register-icon {
            font-size: 2.5rem;
            margin-bottom: 0.8rem;
            background: linear-gradient(135deg, var(--doctor-blue), var(--teal));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .register-title {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 0.3rem;
            background: linear-gradient(135deg, var(--doctor-blue), var(--teal));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .register-subtitle {
            color: #5f6368;
            font-size: 0.9rem;
        }

        .form-group {
            margin-bottom: 1.2rem;
            text-align: left;
        }

        .form-label {
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 0.4rem;
            display: block;
            font-size: 0.9rem;
        }

        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.9);
            height: 42px;
        }

        .form-control:focus {
            border-color: var(--doctor-blue);
            box-shadow: 0 0 0 3px rgba(25, 118, 210, 0.2);
            background: white;
        }

        .btn-register {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, var(--doctor-blue), var(--teal));
            border: none;
            border-radius: 8px;
            color: white;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 0.5rem;
        }

        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(25, 118, 210, 0.4);
        }

        .message {
            color: var(--teal);
            font-weight: 500;
            margin-top: 1rem;
            padding: 8px;
            background: rgba(0, 137, 123, 0.1);
            border-radius: 6px;
            border-left: 3px solid var(--teal);
            font-size: 0.85rem;
        }

        .error-message {
            color: #ea4335;
            font-weight: 500;
            margin-top: 1rem;
            padding: 8px;
            background: rgba(234, 67, 53, 0.1);
            border-radius: 6px;
            border-left: 3px solid #ea4335;
            font-size: 0.85rem;
            animation: shake 0.5s ease-in-out;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-3px); }
            75% { transform: translateX(3px); }
        }

        .register-footer {
            text-align: center;
            margin-top: 1.2rem;
            color: #5f6368;
            font-size: 0.85rem;
        }

        .login-link {
            color: var(--doctor-blue);
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
        }

        .login-link:hover {
            color: var(--doctor-dark);
        }

        .login-link i {
            margin-left: 5px;
            transition: transform 0.3s ease;
            font-size: 0.8rem;
        }

        .login-link:hover i {
            transform: translateX(3px);
        }

        .footer-section {
            text-align: center;
            margin-top: 4rem;
            padding: 2rem 0;
            color: white;
            border-top: 1px solid rgba(255, 255, 255, 0.2);
        }

        /* Decorative elements */
        .corner-decoration {
            position: absolute;
            width: 60px;
            height: 60px;
            border: 4px solid transparent;
            border-radius: 12px;
        }

        .corner-top-left {
            top: -4px;
            left: -4px;
            border-top-color: var(--doctor-blue);
            border-left-color: var(--doctor-blue);
        }

        .corner-bottom-right {
            bottom: -4px;
            right: -4px;
            border-bottom-color: var(--teal);
            border-right-color: var(--teal);
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .content-wrapper {
                grid-template-columns: 1fr;
                gap: 2rem;
            }
            
            .register-container {
                position: static;
            }
            
            .main-title {
                font-size: 2.2rem;
            }
            
            .home-button {
                top: 10px;
                left: 10px;
                padding: 10px 16px;
                font-size: 0.9rem;
            }
        }

        @media (max-width: 576px) {
            .register-container {
                max-width: 350px;
                margin: 0 auto;
            }
            
            .register-card {
                padding: 1.8rem 1.5rem;
            }
            
            .register-title {
                font-size: 1.6rem;
            }
            
            .register-icon {
                font-size: 2.2rem;
            }
            
            .benefit-item {
                padding: 1rem;
            }
            
            .home-button {
                padding: 8px 14px;
                font-size: 0.85rem;
            }
        }
    </style>
</head>
<body>
    <!-- Home Button -->
    <a href="index.jsp" class="home-button">
        <i class="fas fa-home"></i>
        Home
    </a>

    <!-- Animated background elements -->
    <div class="bg-elements">
        <div class="floating-icon"><i class="fas fa-user-md"></i></div>
        <div class="floating-icon"><i class="fas fa-stethoscope"></i></div>
        <div class="floating-icon"><i class="fas fa-hospital"></i></div>
        <div class="floating-icon"><i class="fas fa-heartbeat"></i></div>
        <div class="floating-icon"><i class="fas fa-notes-medical"></i></div>
    </div>

    <div class="page-container">
        <div class="header-section">
            <h1 class="main-title">Join Our Medical Community</h1>
            <p class="subtitle">Register as a healthcare professional and join our network of dedicated medical experts providing exceptional patient care.</p>
        </div>

        <div class="content-wrapper">
            <div class="benefits-section">
                <h2 class="benefits-title">Why Join Our Platform?</h2>
                
                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-network-wired"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Professional Network</h3>
                        <p>Connect with fellow healthcare professionals and specialists for collaboration and knowledge sharing.</p>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-tools"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Advanced Tools</h3>
                        <p>Access cutting-edge medical tools, electronic health records, and practice management systems.</p>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Practice Analytics</h3>
                        <p>Monitor your practice performance with detailed analytics and patient outcome metrics.</p>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-shield-alt"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Secure Platform</h3>
                        <p>HIPAA-compliant platform ensuring patient data security and privacy protection.</p>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Mobile Access</h3>
                        <p>Manage your practice and access patient information securely from any device, anywhere.</p>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-graduation-cap"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Continuous Learning</h3>
                        <p>Access medical resources, research papers, and continuing education materials.</p>
                    </div>
                </div>
            </div>

            <div class="register-container">
                <div class="register-card">
                    <!-- Decorative corners -->
                    <div class="corner-decoration corner-top-left"></div>
                    <div class="corner-decoration corner-bottom-right"></div>
                    
                    <div class="register-header">
                        <div class="register-icon">
                            <i class="fas fa-user-md"></i>
                        </div>
                        <h1 class="register-title">Doctor Registration</h1>
                        <p class="register-subtitle">Join our healthcare community</p>
                    </div>
                    
                    <form action="DoctorController?action=register" method="post">
                        <div class="form-group">
                            <label for="name" class="form-label">Full Name</label>
                            <input type="text" id="name" name="name" class="form-control" placeholder="Enter your full name" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="specialty" class="form-label">Specialty</label>
                            <input type="text" id="specialty" name="specialty" class="form-control" placeholder="Enter your medical specialty" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="contact" class="form-label">Contact</label>
                            <input type="text" id="contact" name="contact" class="form-control" placeholder="Enter your contact number" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="username" class="form-label">Username</label>
                            <input type="text" id="username" name="username" class="form-control" placeholder="Choose a username" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="password" class="form-label">Password</label>
                            <input type="password" id="password" name="password" class="form-control" placeholder="Create a secure password" required>
                        </div>
                        
                        <button type="submit" class="btn-register">Create Professional Account</button>
                    </form>
                    
                    <p class="message">${message}</p>
                    <p class="error-message">${error}</p>
                    
                    <div class="register-footer">
                        <p><a href="doctor-login.jsp" class="login-link">Already have an account? Login here <i class="fas fa-arrow-right"></i></a></p>
                    </div>
                </div>
            </div>
        </div>

        <div class="footer-section">
            <p>&copy; 2023 Healthcare Management System. All rights reserved.</p>
            <p>Providing quality healthcare services since 2010</p>
        </div>
    </div>

    <!-- Bootstrap JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>