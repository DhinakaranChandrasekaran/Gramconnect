package com.gramconnect.repository;

import com.gramconnect.model.Review;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ReviewRepository extends MongoRepository<Review, String> {
    List<Review> findByUserIdOrderByCreatedAtDesc(String userId);
    List<Review> findAllByOrderByCreatedAtDesc();
    List<Review> findByRatingOrderByCreatedAtDesc(int rating);
}