package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 课时观看记录实体类
 */
@Data
public class LessonWatchRecord {
    private Long id;
    private Long lessonId;
    private Long studentId;
    private Integer watchDuration;
    private Integer totalDuration;
    private BigDecimal watchProgress;
    private Integer lastPosition;
    private Boolean isCompleted;
    private LocalDateTime firstWatchAt;
    private LocalDateTime lastWatchAt;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // 关联字段
    private String lessonTitle;
    private String chapterTitle;
    private String courseTitle;
}