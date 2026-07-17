package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 课程实体类
 */
@Data
public class Course {
    private Long id;
    private String title;
    private String description;
    private String coverUrl;
    private String category;
    private String school;
    private Long teacherId;
    private Boolean isFree;
    private BigDecimal price;
    private BigDecimal originalPrice;
    private BigDecimal discount;
    private LocalDateTime startDate;
    private LocalDateTime endDate;
    private String status;
    private Integer studentCount;
    private BigDecimal rating;
    private Integer ratingCount;
    private Integer totalDuration;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // 关联字段
    private String teacherName;
    private String teacherRealName;
    private Integer chapterCount;
    private Integer lessonCount;
}
