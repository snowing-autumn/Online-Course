package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 学习进度实体类
 */
@Data
public class StudyProgress {
    private Long id;
    private Long courseId;
    private Long studentId;
    private Long lessonId;
    private BigDecimal progress;
    private Integer studyTime;
    private Boolean isCompleted;
    private Integer lastPosition;
    private LocalDateTime firstStudyAt;
    private LocalDateTime lastStudyAt;
}
