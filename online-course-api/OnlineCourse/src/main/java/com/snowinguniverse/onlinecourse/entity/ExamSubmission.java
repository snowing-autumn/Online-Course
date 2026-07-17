package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 考试提交实体类
 */
@Data
public class ExamSubmission {
    private Long id;
    private Long examId;
    private Long studentId;
    private String answers;
    private Integer score;
    private String feedback;
    private LocalDateTime startTime;
    private LocalDateTime endTime;
    private Integer remainingTime;
    private String status;
    private LocalDateTime submittedAt;
    private LocalDateTime gradedAt;
    private Long gradedBy;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
