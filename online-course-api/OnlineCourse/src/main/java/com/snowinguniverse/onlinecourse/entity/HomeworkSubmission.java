package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 作业提交实体类
 */
@Data
public class HomeworkSubmission {
    private Long id;
    private Long homeworkId;
    private Long studentId;
    private String answers;
    private Integer score;
    private String feedback;
    private String status;
    private LocalDateTime submittedAt;
    private LocalDateTime gradedAt;
    private Long gradedBy;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
