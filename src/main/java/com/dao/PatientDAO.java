package com.dao;

import com.model.Patient;

public interface PatientDAO {
    void addPatient(Patient patient);
    Patient getPatientByUsernameAndPassword(String username, String password);
    Patient getPatientById(int id);
    
}