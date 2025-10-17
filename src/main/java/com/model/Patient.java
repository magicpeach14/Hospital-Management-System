package com.model;

public class Patient {
    private int id;
    private String name;
    private String contact;
    private String username;
    private String password;

    public Patient() {}
    
    // Constructor for registration
    public Patient(String name, String contact, String username, String password) {
        this.name = name;
        this.contact = contact;
        this.username = username;
        this.password = password;
    }

    // Constructor for retrieving from DB
    public Patient(int id, String name, String contact, String username, String password) {
        this.id = id;
        this.name = name;
        this.contact = contact;
        this.username = username;
        this.password = password;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}