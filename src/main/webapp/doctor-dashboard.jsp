<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Doctor, com.model.Appointment, com.model.Patient, com.dao.PatientDAOImpl, java.util.List" %>
<% 
    Doctor doctor = (Doctor) session.getAttribute("doctor");
    if (doctor == null) {
        response.sendRedirect("doctor-login.jsp");
        return;
    }
    List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
    PatientDAOImpl patientDAO = new PatientDAOImpl();
    String message = (String) request.getAttribute("message");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Dashboard</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Custom CSS -->
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .dashboard-header {
            background: linear-gradient(135deg, #3498db, #8e44ad);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
            border-radius: 0 0 10px 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .welcome-text {
            font-size: 1.8rem;
            font-weight: 600;
        }
        .logout-btn {
            background-color: rgba(255, 255, 255, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: white;
            padding: 0.5rem 1.5rem;
            border-radius: 50px;
            transition: all 0.3s ease;
            text-decoration: none;
        }
        .logout-btn:hover {
            background-color: rgba(255, 255, 255, 0.3);
            color: white;
        }
        .card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-bottom: 1.5rem;
            transition: transform 0.3s ease;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .card-header {
            background-color: #fff;
            border-bottom: 1px solid #eaeaea;
            font-weight: 600;
            padding: 1rem 1.5rem;
            border-radius: 10px 10px 0 0 !important;
        }
        .appointment-table {
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.05);
        }
        .appointment-table thead th {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 1rem;
            font-weight: 500;
        }
        .appointment-table tbody td {
            padding: 1rem;
            vertical-align: middle;
            border-color: #f1f1f1;
        }
        .appointment-table tbody tr:nth-child(even) {
            background-color: #f8f9fa;
        }
        .appointment-table tbody tr:hover {
            background-color: #e3f2fd;
        }
        .cancel-btn {
            background-color: #e74c3c;
            border: none;
            color: white;
            padding: 0.4rem 0.8rem;
            border-radius: 4px;
            font-size: 0.85rem;
            transition: all 0.3s ease;
        }
        .cancel-btn:hover {
            background-color: #c0392b;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(231, 76, 60, 0.3);
        }
        .accept-btn {
            background-color: #2ecc71;
            border: none;
            color: white;
            padding: 0.4rem 0.8rem;
            border-radius: 4px;
            font-size: 0.85rem;
            transition: all 0.3s ease;
            margin-right: 5px;
        }
        .accept-btn:hover {
            background-color: #27ae60;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(46, 204, 113, 0.3);
        }
        .no-appointments {
            text-align: center;
            padding: 2rem;
            color: #7f8c8d;
        }
        .alert-message {
            border-radius: 8px;
            padding: 1rem;
            margin-bottom: 1.5rem;
        }
        .doctor-icon {
            font-size: 2.5rem;
            margin-right: 1rem;
            color: rgba(255, 255, 255, 0.8);
        }
        .appointments-icon {
            font-size: 1.5rem;
            margin-right: 0.5rem;
            color: #3498db;
        }
        .status-badge {
            padding: 0.3rem 0.6rem;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 500;
        }
        .status-upcoming {
            background-color: #d4edda;
            color: #155724;
        }
        .action-buttons {
            display: flex;
            gap: 8px;
        }
    </style>
</head>
<body>
    <!-- Header Section -->
    <div class="dashboard-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <div class="d-flex align-items-center">
                        <i class="fas fa-user-md doctor-icon"></i>
                        <div>
                            <h1 class="welcome-text mb-1">Welcome, Dr. <%= doctor.getName() %>!</h1>
                            <p class="mb-0">Manage your appointments and patient schedule</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 text-end">
                    <a href="AuthController?action=logout" class="logout-btn">
                        <i class="fas fa-sign-out-alt me-1"></i> Logout
                    </a>
                </div>
            </div>
        </div>
    </div>

    <div class="container">
        <!-- Alert Messages -->
        <% if (message != null && !message.isEmpty()) { %>
            <div class="alert alert-success alert-message" role="alert">
                <i class="fas fa-check-circle me-2"></i> <%= message %>
            </div>
        <% } %>
        
        <% if (error != null && !error.isEmpty()) { %>
            <div class="alert alert-danger alert-message" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i> <%= error %>
            </div>
        <% } %>

        <!-- Appointments Section -->
        <div class="card">
            <div class="card-header d-flex align-items-center">
                <i class="fas fa-calendar-check appointments-icon"></i>
                <span>Your Upcoming Appointments</span>
            </div>
            <div class="card-body p-0">
                <% if (appointments != null && !appointments.isEmpty()) { %>
                    <div class="table-responsive">
                        <table class="table table-hover appointment-table mb-0">
                            <thead>
                                <tr>
                                    <th>Patient Name</th>
                                    <th>Patient Contact</th>
                                    <th>Date</th>
                                    <th>Reason</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Appointment app : appointments) { %>
                                    <% Patient patient = patientDAO.getPatientById(app.getPatientId()); %>
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <div class="rounded-circle bg-primary d-flex align-items-center justify-content-center me-3" style="width: 40px; height: 40px;">
                                                    <i class="fas fa-user text-white"></i>
                                                </div>
                                                <div>
                                                    <strong><%= patient.getName() %></strong>
                                                    <div class="status-badge status-upcoming mt-1">Upcoming</div>
                                                </div>
                                            </div>
                                        </td>
                                        <td><%= patient.getContact() %></td>
                                        <td><strong><%= app.getAppointmentDate() %></strong></td>
                                        <td><%= app.getReason() %></td>
                                        <td>
                                            <div class="action-buttons">
                                                <form action="AppointmentController" method="post" style="display:inline;">
                                                    <input type="hidden" name="action" value="accept_by_doctor">
                                                    <input type="hidden" name="appointmentId" value="<%= app.getId() %>">
                                                    <button type="submit" class="accept-btn" onclick="return confirm('Are you sure you want to accept this appointment?');">
                                                        <i class="fas fa-check me-1"></i> Accept
                                                    </button>
                                                </form>
                                                <form action="AppointmentController" method="post" style="display:inline;">
                                                    <input type="hidden" name="action" value="cancel_by_doctor">
                                                    <input type="hidden" name="appointmentId" value="<%= app.getId() %>">
                                                    <button type="submit" class="cancel-btn" onclick="return confirm('Are you sure you want to cancel this appointment?');">
                                                        <i class="fas fa-times me-1"></i> Cancel
                                                    </button>
                                                </form>
                                            </div>
                                        </td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } else { %>
                    <div class="no-appointments">
                        <i class="fas fa-calendar-times fa-3x mb-3 text-muted"></i>
                        <h4 class="text-muted">No Upcoming Appointments</h4>
                        <p class="text-muted">You don't have any scheduled appointments at the moment.</p>
                    </div>
                <% } %>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>