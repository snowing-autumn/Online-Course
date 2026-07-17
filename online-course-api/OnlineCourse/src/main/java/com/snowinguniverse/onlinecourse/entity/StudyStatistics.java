package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 学习统计实体类
 */
@Data
public class StudyStatistics {
    private Long id;
    private Long userId;
    private LocalDate date;
    private Integer studyTime;
    private Integer lessonCount;
    private Integer homeworkCount;
    private Integer examCount;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
