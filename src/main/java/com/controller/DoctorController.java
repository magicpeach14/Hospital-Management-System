package com.controller;

import com.dao.AppointmentDAOImpl;
import com.dao.DoctorDAOImpl;
import com.model.Doctor;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/DoctorController")
public class DoctorController extends HttpServlet {
    private DoctorDAOImpl doctorDAO;
    private AppointmentDAOImpl appointmentDAO;

    public void init() {
        doctorDAO = new DoctorDAOImpl();
        appointmentDAO = new AppointmentDAOImpl();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Doctor doctor = (Doctor) request.getSession().getAttribute("doctor");

        if (doctor == null) {
            response.sendRedirect("doctor-login.jsp");
            return;
        }
        
        List<com.model.Appointment> appointments = appointmentDAO.getAppointmentsByDoctorId(doctor.getId());
        request.setAttribute("appointments", appointments);
        request.getRequestDispatcher("doctor-dashboard.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        switch (action) {
            case "login":
                String username = request.getParameter("username");
                String password = request.getParameter("password");
        
                Doctor doctor = doctorDAO.getDoctorByUsernameAndPassword(username, password);
        
                if (doctor != null) {
                    request.getSession().setAttribute("doctor", doctor);
                    response.sendRedirect("DoctorController");
                } else {
                    request.setAttribute("error", "Invalid username or password.");
                    request.getRequestDispatcher("doctor-login.jsp").forward(request, response);
                }
                break;

            case "register":
                String name = request.getParameter("name");
                String specialty = request.getParameter("specialty");
                String contact = request.getParameter("contact");
                String regUsername = request.getParameter("username");
                String regPassword = request.getParameter("password");
        
                Doctor newDoctor = new Doctor(name, specialty, contact, regUsername, regPassword);
                doctorDAO.addDoctor(newDoctor);

                request.setAttribute("message", "Registration successful! Please log in.");
                request.getRequestDispatcher("doctor-login.jsp").forward(request, response);
                break;
                
            default:
                response.sendRedirect("index.jsp");
                break;
        }
    }
}