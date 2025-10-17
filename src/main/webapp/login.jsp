<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patient Login</title>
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
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            background: 
                linear-gradient(135deg, rgba(26, 115, 232, 0.85), rgba(52, 168, 83, 0.85)),
                url('https://images.unsplash.com/photo-1559757175-0eb30cd8c063?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80') no-repeat center center fixed;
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
            color: var(--primary);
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
            color: var(--primary-dark);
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
            background: linear-gradient(135deg, var(--primary), var(--secondary));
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
            grid-template-columns: 1fr 380px;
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
            background: linear-gradient(135deg, var(--primary), var(--secondary));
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

        .login-container {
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

        .login-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 16px;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
            backdrop-filter: blur(15px);
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
        }

        .login-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(to right, var(--primary), var(--secondary));
        }

        .login-header {
            text-align: center;
            margin-bottom: 1.5rem;
        }

        .login-icon {
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 0.8rem;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.03); }
            100% { transform: scale(1); }
        }

        .login-title {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 0.3rem;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .login-subtitle {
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
            background: rgba(255, 255, 255, 0.8);
            height: 42px;
        }

        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(26, 115, 232, 0.2);
            background: white;
        }

        .btn-login {
            width: 100%;
            padding: 10px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: none;
            border-radius: 8px;
            color: white;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 0.3rem;
            height: 44px;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 12px rgba(26, 115, 232, 0.3);
        }

        .error-message {
            color: #ea4335;
            font-weight: 500;
            margin-top: 0.8rem;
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

        .login-footer {
            text-align: center;
            margin-top: 1.2rem;
            color: #5f6368;
            font-size: 0.85rem;
        }

        .register-link {
            color: var(--primary);
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            font-size: 0.85rem;
        }

        .register-link:hover {
            color: var(--primary-dark);
            text-decoration: underline;
        }

        .register-link i {
            margin-left: 4px;
            transition: transform 0.3s ease;
            font-size: 0.8rem;
        }

        .register-link:hover i {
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
            border-top-color: var(--primary);
            border-left-color: var(--primary);
        }

        .corner-bottom-right {
            bottom: -4px;
            right: -4px;
            border-bottom-color: var(--secondary);
            border-right-color: var(--secondary);
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .content-wrapper {
                grid-template-columns: 1fr;
                gap: 2rem;
            }
            
            .login-container {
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
            .login-container {
                max-width: 320px;
                margin: 0 auto;
            }
            
            .login-card {
                padding: 1.5rem;
            }
            
            .login-title {
                font-size: 1.6rem;
            }
            
            .login-icon {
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
        <div class="floating-icon"><i class="fas fa-heartbeat"></i></div>
        <div class="floating-icon"><i class="fas fa-stethoscope"></i></div>
        <div class="floating-icon"><i class="fas fa-hospital"></i></div>
        <div class="floating-icon"><i class="fas fa-pills"></i></div>
        <div class="floating-icon"><i class="fas fa-user-injured"></i></div>
    </div>

    <div class="page-container">
        <div class="header-section">
            <h1 class="main-title">Welcome Back to Our Healthcare System</h1>
            <p class="subtitle">Access your personal health portal and manage your medical care with ease and security.</p>
        </div>

        <div class="content-wrapper">
            <div class="benefits-section">
                <h2 class="benefits-title">Benefits of Your Patient Portal</h2>
                
                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-lock"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Secure Access</h3>
                        <p>Your personal health information is protected with bank-level security and encryption.</p>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-file-medical"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Medical Records</h3>
                        <p>View your test results, medical history, and treatment plans anytime.</p>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Appointment Management</h3>
                        <p>Schedule, reschedule, or cancel appointments with your healthcare providers.</p>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-prescription"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Prescription Refills</h3>
                        <p>Request prescription renewals and manage your medications online.</p>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-comments"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Secure Messaging</h3>
                        <p>Communicate directly with your healthcare team through encrypted messages.</p>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon">
                        <i class="fas fa-bell"></i>
                    </div>
                    <div class="benefit-content">
                        <h3>Health Reminders</h3>
                        <p>Receive personalized health reminders and preventive care notifications.</p>
                    </div>
                </div>
            </div>

            <div class="login-container">
                <div class="login-card">
                    <!-- Decorative corners -->
                    <div class="corner-decoration corner-top-left"></div>
                    <div class="corner-decoration corner-bottom-right"></div>
                    
                    <div class="login-header">
                        <div class="login-icon">
                            <i class="fas fa-user-injured"></i>
                        </div>
                        <h1 class="login-title">Patient Login</h1>
                        <p class="login-subtitle">Access your personal health portal</p>
                    </div>
                    
                    <form action="PatientController?action=login" method="post">
                        <div class="form-group">
                            <label for="username" class="form-label">Username</label>
                            <input type="text" id="username" name="username" class="form-control" placeholder="Enter your username" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="password" class="form-label">Password</label>
                            <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password" required>
                        </div>
                        
                        <button type="submit" class="btn-login">Login to Your Account</button>
                    </form>
                    
                    <p class="error-message">${error}</p>
                    
                    <div class="login-footer">
                        <p><a href="register.jsp" class="register-link">Don't have an account? Register here <i class="fas fa-arrow-right"></i></a></p>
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