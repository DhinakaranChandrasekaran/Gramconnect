package com.gramconnect.controller;

import com.gramconnect.model.Review;
import com.gramconnect.service.ReviewService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/reviews")
@Tag(name = "Reviews", description = "User review operations")
@CrossOrigin(origins = "*")
@SecurityRequirement(name = "bearerAuth")
public class ReviewController {
    private final ReviewService reviewService;

    public ReviewController(ReviewService reviewService) {
        this.reviewService = reviewService;
    }

    @PostMapping
    @Operation(summary = "Submit app review")
    public ResponseEntity<Review> submitReview(
            @AuthenticationPrincipal String userId,
            @RequestBody Map<String, Object> request) {
        return ResponseEntity.ok(reviewService.submitReview(
            userId,
            (Integer) request.get("rating"),
            (String) request.get("review"),
            (String) request.get("appVersion"),
            (String) request.get("platform")
        ));
    }

    @GetMapping("/my")
    @Operation(summary = "Get current user's reviews")
    public ResponseEntity<List<Review>> getMyReviews(@AuthenticationPrincipal String userId) {
        return ResponseEntity.ok(reviewService.getUserReviews(userId));
    }

    @GetMapping
    @Operation(summary = "Get all reviews (admin only)")
    public ResponseEntity<List<Review>> getAllReviews() {
        return ResponseEntity.ok(reviewService.getAllReviews());
    }

    @GetMapping("/stats")
    @Operation(summary = "Get review statistics (admin only)")
    public ResponseEntity<Map<String, Object>> getReviewStats() {
        return ResponseEntity.ok(Map.of(
            "averageRating", reviewService.getAverageRating(),
            "totalReviews", reviewService.getTotalReviews()
        ));
    }
}