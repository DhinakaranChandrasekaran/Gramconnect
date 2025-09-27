package com.gramconnect.controller;

import com.gramconnect.dto.user.UserResponse;
import com.gramconnect.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/users")
@Tag(name = "Admin User Management", description = "User management operations for admins")
@CrossOrigin(origins = "*")
@SecurityRequirement(name = "bearerAuth")
public class AdminUserController {
    private final UserService userService;

    public AdminUserController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping
    @Operation(summary = "Get all users (admin only)")
    public ResponseEntity<List<UserResponse>> getAllUsers(
            @RequestParam(required = false) String district,
            @RequestParam(required = false) String status) {
        return ResponseEntity.ok(userService.getAllUsers(district, status));
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get user by ID (admin only)")
    public ResponseEntity<UserResponse> getUserById(@PathVariable String id) {
        return ResponseEntity.ok(userService.getUserById(id));
    }

    @PatchMapping("/{id}/status")
    @Operation(summary = "Update user status (admin only)")
    public ResponseEntity<UserResponse> updateUserStatus(
            @PathVariable String id,
            @RequestBody Map<String, Boolean> request) {
        return ResponseEntity.ok(userService.updateUserStatus(id, request.get("active")));
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "Delete user (super admin only)")
    public ResponseEntity<String> deleteUser(@PathVariable String id) {
        userService.deleteUser(id);
        return ResponseEntity.ok("User deleted successfully");
    }
}