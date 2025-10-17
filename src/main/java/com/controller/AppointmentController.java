package com.controller;

import com.dao.AppointmentDAOImpl;
import com.dao.DoctorDAOImpl;
import com.model.Appointment;
import com.model.Patient;
import com.model.Doctor;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/AppointmentController")
public class AppointmentController extends HttpServlet {
    private AppointmentDAOImpl appointmentDAO;
    private DoctorDAOImpl doctorDAO;

    public void init() {
        appointmentDAO = new AppointmentDAOImpl();
        doctorDAO = new DoctorDAOImpl();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        Patient patient = (Patient) request.getSession().getAttribute("patient");
        Doctor doctor = (Doctor) request.getSession().getAttribute("doctor");

        if (patient == null && doctor == null) {
            response.sendRedirect("index.jsp");
            return;
        }
        
        if (patient != null) {
            switch (action) {
                case "listDoctors":
                    List<Doctor> doctors = doctorDAO.getAllDoctors();
                    request.setAttribute("doctors", doctors);
                    request.getRequestDispatcher("patient-dashboard.jsp").forward(request, response);
                    break;

                case "myAppointments":
                    List<Appointment> appointments = appointmentDAO.getAppointmentsByPatientId(patient.getId());
                    request.setAttribute("appointments", appointments);
                    request.getRequestDispatcher("my-appointments.jsp").forward(request, response);
                    break;
                    
                default:
                    response.sendRedirect("patient-dashboard.jsp");
                    break;
            }
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        Patient patient = (Patient) request.getSession().getAttribute("patient");
        Doctor doctor = (Doctor) request.getSession().getAttribute("doctor");
        
        if (patient == null && doctor == null) {
            response.sendRedirect("index.jsp");
            return;
        }
        
        switch (action) {
            case "book":
                try {
                    int doctorId = Integer.parseInt(request.getParameter("doctorId"));
                    Date appointmentDate = Date.valueOf(request.getParameter("appointmentDate"));
                    String reason = request.getParameter("reason");
                    
                    Appointment newAppointment = new Appointment(patient.getId(), doctorId, appointmentDate, reason);
                    appointmentDAO.addAppointment(newAppointment);
                } catch (Exception e) {
                    request.setAttribute("error", "Error booking appointment. Please try again.");
                    e.printStackTrace();
                }
                response.sendRedirect("AppointmentController?action=listDoctors");
                break;
                
            case "cancel_by_doctor":
                try {
                    int appointmentId = Integer.parseInt(request.getParameter("appointmentId"));
                    appointmentDAO.deleteAppointment(appointmentId);
                    request.setAttribute("message", "Appointment cancelled successfully.");
                } catch (Exception e) {
                    request.setAttribute("error", "Error cancelling appointment.");
                    e.printStackTrace();
                }
                response.sendRedirect("DoctorController");
                break;
                
            default:
                response.sendRedirect("index.jsp");
                break;
        }
    }
}