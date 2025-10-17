package com.controller;

import com.dao.PatientDAOImpl;
import com.model.Patient;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/PatientController")
public class PatientController extends HttpServlet {
    private PatientDAOImpl patientDAO;

    public void init() {
        patientDAO = new PatientDAOImpl();
    }
    
    // Add this method to handle GET requests
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Redirect to the login page to handle the request properly
        response.sendRedirect("login.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        switch (action) {
            case "register":
                String name = request.getParameter("name");
                String contact = request.getParameter("contact");
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                
                Patient newPatient = new Patient(name, contact, username, password);
                patientDAO.addPatient(newPatient);

                request.setAttribute("message", "Registration successful! You can now log in.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                break;

            case "login":
                String loginUsername = request.getParameter("username");
                String loginPassword = request.getParameter("password");

                Patient patient = patientDAO.getPatientByUsernameAndPassword(loginUsername, loginPassword);

                if (patient != null) {
                    request.getSession().setAttribute("patient", patient);
                    response.sendRedirect("AppointmentController?action=listDoctors");
                } else {
                    request.setAttribute("error", "Invalid username or password.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }
                break;

            default:
                response.sendRedirect("index.jsp");
                break;
        }
    }
}