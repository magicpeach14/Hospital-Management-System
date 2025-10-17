<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Patient, com.model.Appointment, java.util.List, com.dao.DoctorDAOImpl" %>
<% 
    Patient patient = (Patient) session.getAttribute("patient");
    if (patient == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
    DoctorDAOImpl doctorDAO = new DoctorDAOImpl();
    String message = (String) request.getAttribute("message");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Appointments</title>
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
                linear-gradient(135deg, rgba(26, 115, 232, 0.92), rgba(52, 168, 83, 0.92)),
                url('https://images.unsplash.com/photo-1576091160399-112ba8d25d1f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80') no-repeat center center fixed;
            background-size: cover;
            padding: 20px;
            position: relative;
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
            color: rgba(255, 255, 255, 0.1);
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

        .appointments-container {
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Header Styles */
        .appointments-header {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            animation: slideInDown 0.8s ease-out;
        }

        @keyframes slideInDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .header-content h1 {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .header-content p {
            color: #64748b;
            font-size: 1.1rem;
        }

        .nav-links {
            display: flex;
            gap: 1.5rem;
            align-items: center;
        }

        .nav-link {
            padding: 10px 20px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .nav-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(26, 115, 232, 0.4);
            color: white;
            text-decoration: none;
        }

        /* Main Content */
        .appointments-content {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            animation: fadeInUp 0.8s ease-out 0.2s both;
            position: relative;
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

        .appointments-content::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(to right, var(--primary), var(--secondary));
            border-radius: 20px 20px 0 0;
        }

        .section-title {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .section-title i {
            font-size: 1.5rem;
        }

        /* Messages */
        .alert-message {
            padding: 12px 16px;
            border-radius: 10px;
            margin-bottom: 1.5rem;
            font-weight: 500;
            animation: slideInRight 0.5s ease-out;
        }

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(20px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .alert-success {
            background: rgba(52, 168, 83, 0.1);
            color: var(--secondary);
            border-left: 4px solid var(--secondary);
        }

        .alert-error {
            background: rgba(234, 67, 53, 0.1);
            color: #ea4335;
            border-left: 4px solid #ea4335;
            animation: shake 0.5s ease-in-out;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        /* Appointments Table */
        .appointments-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-top: 1.5rem;
        }

        .appointments-table thead {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
        }

        .appointments-table th {
            color: white;
            padding: 1rem;
            font-weight: 600;
            text-align: left;
            border: none;
        }

        .appointments-table th:first-child {
            border-radius: 10px 0 0 0;
        }

        .appointments-table th:last-child {
            border-radius: 0 10px 0 0;
        }

        .appointments-table td {
            padding: 1rem;
            border-bottom: 1px solid #e2e8f0;
            background: white;
            transition: all 0.3s ease;
        }

        .appointments-table tbody tr:hover td {
            background: #f8fafc;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .appointments-table tbody tr:last-child td {
            border-bottom: none;
        }

        .appointments-table tbody tr:last-child td:first-child {
            border-radius: 0 0 0 10px;
        }

        .appointments-table tbody tr:last-child td:last-child {
            border-radius: 0 0 10px 0;
        }

        .doctor-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .doctor-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }

        .appointment-date {
            font-weight: 600;
            color: var(--dark);
        }

        .appointment-reason {
            color: #64748b;
            max-width: 300px;
        }

        .cancel-form {
            display: flex;
            justify-content: center;
        }

        .btn-cancel {
            padding: 8px 16px;
            background: linear-gradient(135deg, #ea4335, #d33427);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .btn-cancel:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(234, 67, 53, 0.4);
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: #64748b;
        }

        .empty-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            color: #cbd5e1;
        }

        .empty-state h3 {
            color: #475569;
            margin-bottom: 0.5rem;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .appointments-header {
                text-align: center;
            }
            
            .nav-links {
                justify-content: center;
                flex-wrap: wrap;
            }
            
            .header-content h1 {
                font-size: 2rem;
            }
            
            .appointments-table {
                display: block;
                overflow-x: auto;
            }
        }

        @media (max-width: 576px) {
            .appointments-header {
                padding: 1.5rem;
            }
            
            .appointments-content {
                padding: 1.5rem;
            }
            
            .nav-link {
                padding: 8px 16px;
                font-size: 0.9rem;
            }
            
            .appointments-table th,
            .appointments-table td {
                padding: 0.75rem 0.5rem;
            }
        }
    </style>
</head>
<body>
    <!-- Animated background elements -->
    <div class="bg-elements">
        <div class="floating-icon"><i class="fas fa-calendar-check"></i></div>
        <div class="floating-icon"><i class="fas fa-clock"></i></div>
        <div class="floating-icon"><i class="fas fa-user-md"></i></div>
    </div>

    <div class="appointments-container">
        <!-- Header -->
        <div class="appointments-header">
            <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">
                <div class="header-content">
                    <h1>My Appointments <i class="fas fa-calendar-alt"></i></h1>
                    <p>Manage and view all your scheduled medical appointments</p>
                </div>
                <div class="nav-links">
                    <a href="AppointmentController?action=listDoctors" class="nav-link">
                        <i class="fas fa-plus-circle"></i> Book New Appointment
                    </a>
                    <a href="AuthController?action=logout" class="nav-link">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </a>
                </div>
            </div>
        </div>

        <!-- Main Content -->
        <div class="appointments-content">
            <h2 class="section-title">
                <i class="fas fa-list-ul"></i> Scheduled Appointments
            </h2>

            <!-- Messages -->
            <% if (message != null && !message.isEmpty()) { %>
                <div class="alert-message alert-success">
                    <i class="fas fa-check-circle"></i> ${message}
                </div>
            <% } %>
            
            <% if (error != null && !error.isEmpty()) { %>
                <div class="alert-message alert-error">
                    <i class="fas fa-exclamation-circle"></i> ${error}
                </div>
            <% } %>

            <% if (appointments != null && !appointments.isEmpty()) { %>
                <table class="appointments-table">
                    <thead>
                        <tr>
                            <th>Doctor</th>
                            <th>Date</th>
                            <th>Reason</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Appointment app : appointments) { %>
                            <tr>
                                <td>
                                    <div class="doctor-info">
                                        <div class="doctor-icon">
                                            <i class="fas fa-user-md"></i>
                                        </div>
                                        <div>
                                            <strong>Dr. <%= doctorDAO.getDoctorById(app.getDoctorId()).getName() %></strong>
                                            <br>
                                            <small class="text-muted"><%= doctorDAO.getDoctorById(app.getDoctorId()).getSpecialty() %></small>
                                        </div>
                                    </div>
                                </td>
                                <td class="appointment-date">
                                    <i class="fas fa-calendar-day me-2"></i><%= app.getAppointmentDate() %>
                                </td>
                                <td class="appointment-reason">
                                    <i class="fas fa-file-medical me-2"></i><%= app.getReason() %>
                                </td>
                                <td>
                                    <div class="cancel-form">
                                        <form action="AppointmentController" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="appointmentId" value="<%= app.getId() %>">
                                            <button type="submit" class="btn-cancel" onclick="return confirm('Are you sure you want to cancel this appointment?');">
                                                <i class="fas fa-times"></i> Cancel
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <div class="empty-state">
                    <div class="empty-icon">
                        <i class="fas fa-calendar-times"></i>
                    </div>
                    <h3>No Appointments Found</h3>
                    <p>You haven't scheduled any appointments yet.</p>
                    <a href="AppointmentController?action=listDoctors" class="nav-link mt-3" style="display: inline-flex;">
                        <i class="fas fa-plus-circle"></i> Book Your First Appointment
                    </a>
                </div>
            <% } %>
        </div>
    </div>

    <!-- Bootstrap JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>