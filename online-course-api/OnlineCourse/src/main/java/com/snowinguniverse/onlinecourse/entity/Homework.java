package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 作业实体类
 */
@Data
public class Homework {
    private Long id;
    private Long courseId;
    private Long chapterId;
    private String title;
    private String description;
    private LocalDateTime deadline;
    private Integer totalScore;
    private String status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // 关联字段
    private List<HomeworkQuestion> questions;
}
