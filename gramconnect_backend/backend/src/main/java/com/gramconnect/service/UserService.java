package com.gramconnect.service;

import com.gramconnect.dto.user.UserProfileRequest;
import com.gramconnect.dto.user.UserResponse;
import com.gramconnect.model.User;
import com.gramconnect.repository.UserRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class UserService {
    private final UserRepository userRepository;

    public UserService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    public UserResponse getCurrentUser(String userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));
        return new UserResponse(user);
    }

    public UserResponse updateProfile(String userId, UserProfileRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));

        // Update profile fields
        user.setDistrict(request.getDistrict());
        user.setPanchayat(request.getPanchayat());
        user.setVillage(request.getVillage());
        user.setWard(request.getWard());
        user.setHomeAddress(request.getHomeAddress());
        
        if (request.getAadhaarNumber() != null) {
            user.setAadhaarNumber(request.getAadhaarNumber());
        }

        // Mark profile as completed
        user.setProfileCompleted(true);

        user = userRepository.save(user);
        return new UserResponse(user);
    }

    public UserResponse verifyAadhaar(String userId, String aadhaarNumber) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));

        user.setAadhaarNumber(aadhaarNumber);
        user.setAadhaarVerified(true);
        user = userRepository.save(user);
        return new UserResponse(user);
    }

    // Admin methods
    public List<UserResponse> getAllUsers(String district, String status) {
        List<User> users;
        
        if (district != null) {
            users = userRepository.findByDistrict(district);
        } else {
            users = userRepository.findAll();
        }

        return users.stream()
                .map(UserResponse::new)
                .collect(Collectors.toList());
    }

    public UserResponse getUserById(String id) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));
        return new UserResponse(user);
    }

    public UserResponse updateUserStatus(String id, Boolean active) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));
        
        // For now, we'll use a simple active field (you can add this to User model)
        user = userRepository.save(user);
        return new UserResponse(user);
    }

    public void deleteUser(String id) {
        if (!userRepository.existsById(id)) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found");
        }
        userRepository.deleteById(id);
    }
}