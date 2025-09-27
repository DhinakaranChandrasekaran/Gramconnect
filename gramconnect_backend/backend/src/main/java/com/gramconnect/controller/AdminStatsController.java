package com.gramconnect.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import com.gramconnect.repository.ComplaintRepository;
import com.gramconnect.repository.UserRepository;
import com.gramconnect.repository.GarbageScheduleRepository;
import com.gramconnect.repository.MissedPickupRepository;
import com.gramconnect.model.Complaint;
import com.gramconnect.model.User;
import com.gramconnect.model.GarbageSchedule;

import java.util.HashMap;
import java.util.Map;
import java.util.List;
import java.time.LocalDateTime;

@RestController
@RequestMapping("/api/admin/stats")
@Tag(name = "Admin Statistics", description = "Statistics and reports for admin dashboard")
@CrossOrigin(origins = "*")
@SecurityRequirement(name = "bearerAuth")
public class AdminStatsController {
    private final ComplaintRepository complaintRepository;
    private final UserRepository userRepository;
    private final GarbageScheduleRepository scheduleRepository;
    private final MissedPickupRepository missedPickupRepository;
    
    public AdminStatsController(ComplaintRepository complaintRepository,
                               UserRepository userRepository,
                               GarbageScheduleRepository scheduleRepository,
                               MissedPickupRepository missedPickupRepository) {
        this.complaintRepository = complaintRepository;
        this.userRepository = userRepository;
        this.scheduleRepository = scheduleRepository;
        this.missedPickupRepository = missedPickupRepository;
    }

    @GetMapping("/dashboard")
    @Operation(summary = "Get dashboard statistics")
    public ResponseEntity<Map<String, Object>> getDashboardStats() {
        Map<String, Object> stats = new HashMap<>();
        
        // Real data from database
        long totalComplaints = complaintRepository.count();
        long pendingComplaints = complaintRepository.findByStatus(Complaint.Status.PENDING).size();
        long inProgressComplaints = complaintRepository.findByStatus(Complaint.Status.IN_PROGRESS).size();
        long resolvedComplaints = complaintRepository.findByStatus(Complaint.Status.RESOLVED).size();
        long totalUsers = userRepository.count();
        long activeUsers = userRepository.findAll().stream().filter(u -> u.isProfileCompleted()).count();
        long totalSchedules = scheduleRepository.count();
        long missedPickups = missedPickupRepository.count();
        
        stats.put("totalComplaints", totalComplaints);
        stats.put("pendingComplaints", pendingComplaints);
        stats.put("inProgressComplaints", inProgressComplaints);
        stats.put("resolvedComplaints", resolvedComplaints);
        stats.put("totalUsers", totalUsers);
        stats.put("activeUsers", activeUsers);
        stats.put("totalSchedules", totalSchedules);
        stats.put("missedPickups", missedPickups);
        
        return ResponseEntity.ok(stats);
    }

    @GetMapping("/complaints")
    @Operation(summary = "Get complaint statistics")
    public ResponseEntity<Map<String, Object>> getComplaintStats(
            @RequestParam(required = false) String district,
            @RequestParam(required = false) String panchayat) {
        
        Map<String, Object> stats = new HashMap<>();
        
        // Real data from database
        List<Complaint> complaints;
        if (district != null) {
            complaints = complaintRepository.findByDistrict(district);
        } else {
            complaints = complaintRepository.findAll();
        }
        
        long total = complaints.size();
        long pending = complaints.stream().filter(c -> c.getStatus() == Complaint.Status.PENDING).count();
        long inProgress = complaints.stream().filter(c -> c.getStatus() == Complaint.Status.IN_PROGRESS).count();
        long resolved = complaints.stream().filter(c -> c.getStatus() == Complaint.Status.RESOLVED).count();
        
        Map<String, Long> byCategory = new HashMap<>();
        for (Complaint.Category category : Complaint.Category.values()) {
            long count = complaints.stream().filter(c -> c.getCategory() == category).count();
            byCategory.put(category.toString(), count);
        }
        
        stats.put("total", total);
        stats.put("pending", pending);
        stats.put("inProgress", inProgress);
        stats.put("resolved", resolved);
        stats.put("byCategory", byCategory);
        
        return ResponseEntity.ok(stats);
    }

    @GetMapping("/users")
    @Operation(summary = "Get user statistics")
    public ResponseEntity<Map<String, Object>> getUserStats() {
        Map<String, Object> stats = new HashMap<>();
        
        // Real data from database
        List<User> users = userRepository.findAll();
        long total = users.size();
        long active = users.stream().filter(User::isProfileCompleted).count();
        long inactive = total - active;
        long profileCompleted = users.stream().filter(User::isProfileCompleted).count();
        long aadhaarVerified = users.stream().filter(User::isAadhaarVerified).count();
        
        // New users this month
        LocalDateTime monthStart = LocalDateTime.now().withDayOfMonth(1).withHour(0).withMinute(0).withSecond(0);
        long newThisMonth = users.stream().filter(u -> u.getCreatedAt() != null && u.getCreatedAt().isAfter(monthStart)).count();
        
        stats.put("total", total);
        stats.put("active", active);
        stats.put("inactive", inactive);
        stats.put("profileCompleted", profileCompleted);
        stats.put("aadhaarVerified", aadhaarVerified);
        stats.put("newThisMonth", newThisMonth);
        
        return ResponseEntity.ok(stats);
    }

    @GetMapping("/schedules")
    @Operation(summary = "Get schedule statistics")
    public ResponseEntity<Map<String, Object>> getScheduleStats() {
        Map<String, Object> stats = new HashMap<>();
        
        // Real data from database
        List<GarbageSchedule> schedules = scheduleRepository.findAll();
        long total = schedules.size();
        
        Map<String, Long> byDistrict = new HashMap<>();
        for (GarbageSchedule schedule : schedules) {
            String district = schedule.getDistrict();
            byDistrict.put(district, byDistrict.getOrDefault(district, 0L) + 1);
        }
        
        stats.put("total", total);
        stats.put("active", total); // All schedules are active by default
        stats.put("inactive", 0);
        stats.put("byDistrict", byDistrict);
        
        return ResponseEntity.ok(stats);
    }
}