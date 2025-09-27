package com.gramconnect.dto.auth;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public class LoginRequest {
    @NotBlank(message = "Identifier is required")
    private String identifier;

    @Size(min = 6, max = 50, message = "Password must be between 6 and 50 characters")
    private String password;

    // Constructors
    public LoginRequest() {}

    public LoginRequest(String identifier, String password) {
        this.identifier = identifier;
        this.password = password;
    }

    // Getters and Setters
    public String getIdentifier() { return identifier; }
    public void setIdentifier(String identifier) { this.identifier = identifier; }
    
    // Keep email getter for backward compatibility
    public String getEmail() { return identifier; }
    public void setEmail(String email) { this.identifier = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}