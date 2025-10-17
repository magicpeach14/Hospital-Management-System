package com.dao;

import com.model.Doctor;
import java.util.List;

public interface DoctorDAO {
    Doctor getDoctorById(int id);
    List<Doctor> getAllDoctors();
    Doctor getDoctorByUsernameAndPassword(String username, String password);
}