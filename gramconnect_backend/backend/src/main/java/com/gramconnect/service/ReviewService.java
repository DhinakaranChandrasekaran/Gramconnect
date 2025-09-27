package com.gramconnect.service;

import com.gramconnect.model.Review;
import com.gramconnect.repository.ReviewRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ReviewService {
    private final ReviewRepository reviewRepository;

    public ReviewService(ReviewRepository reviewRepository) {
        this.reviewRepository = reviewRepository;
    }

    public Review submitReview(String userId, int rating, String reviewText, String appVersion, String platform) {
        Review review = new Review(userId, rating, reviewText, appVersion, platform);
        return reviewRepository.save(review);
    }

    public List<Review> getUserReviews(String userId) {
        return reviewRepository.findByUserIdOrderByCreatedAtDesc(userId);
    }

    public List<Review> getAllReviews() {
        return reviewRepository.findAllByOrderByCreatedAtDesc();
    }

    public List<Review> getReviewsByRating(int rating) {
        return reviewRepository.findByRatingOrderByCreatedAtDesc(rating);
    }

    public double getAverageRating() {
        List<Review> reviews = reviewRepository.findAll();
        if (reviews.isEmpty()) return 0.0;
        
        double sum = reviews.stream().mapToInt(Review::getRating).sum();
        return sum / reviews.size();
    }

    public long getTotalReviews() {
        return reviewRepository.count();
    }
}