package com.model;

public class Doctor {
    private int id;
    private String name;
    private String specialty;
    private String contact;
    private String username;
    private String password;

    public Doctor() {}

    public Doctor(String name, String specialty, String contact) {
        this.name = name;
        this.specialty = specialty;
        this.contact = contact;
    }
    
    public Doctor(int id, String name, String specialty, String contact) {
        this.id = id;
        this.name = name;
        this.specialty = specialty;
        this.contact = contact;
    }

    // New constructor to match the Doctor registration logic
    public Doctor(String name, String specialty, String contact, String username, String password) {
        this.name = name;
        this.specialty = specialty;
        this.contact = contact;
        this.username = username;
        this.password = password;
    }

    public Doctor(int id, String name, String specialty, String contact, String username, String password) {
        this.id = id;
        this.name = name;
        this.specialty = specialty;
        this.contact = contact;
        this.username = username;
        this.password = password;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getSpecialty() { return specialty; }
    public void setSpecialty(String specialty) { this.specialty = specialty; }
    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}