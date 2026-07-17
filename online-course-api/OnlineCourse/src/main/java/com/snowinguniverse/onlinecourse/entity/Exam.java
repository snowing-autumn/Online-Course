package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 考试实体类
 */
@Data
public class Exam {
    private Long id;
    private Long courseId;
    private String title;
    private String description;
    private LocalDateTime startTime;
    private Integer duration;
    private Integer totalScore;
    private Integer passingScore;
    private String status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // 关联字段
    private List<ExamQuestion> questions;
}
