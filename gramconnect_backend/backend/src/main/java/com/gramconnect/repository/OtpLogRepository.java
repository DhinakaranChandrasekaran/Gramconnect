package com.gramconnect.repository;

import com.gramconnect.model.OtpLog;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.Optional;

@Repository
public interface OtpLogRepository extends MongoRepository<OtpLog, String> {

    // ✅ Always return only the latest OTP (instead of possibly multiple results)
    Optional<OtpLog> findFirstByIdentifierAndTypeOrderByCreatedAtDesc(
            String identifier, OtpLog.Type type);

    // ✅ Return latest valid OTP (not expired)
    Optional<OtpLog> findFirstByIdentifierAndTypeAndExpiresAtAfterOrderByCreatedAtDesc(
            String identifier, OtpLog.Type type, LocalDateTime now);

    // ✅ Cleanup expired OTPs
    void deleteByExpiresAtBefore(LocalDateTime now);
}
