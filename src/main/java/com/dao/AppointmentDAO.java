package com.dao;

import com.model.Appointment;
import java.util.List;

public interface AppointmentDAO {
    void addAppointment(Appointment appointment);
    List<Appointment> getAppointmentsByPatientId(int patientId);
    void deleteAppointment(int appointmentId);
}