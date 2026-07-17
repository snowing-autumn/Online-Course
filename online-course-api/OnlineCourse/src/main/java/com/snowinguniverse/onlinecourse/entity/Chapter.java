package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 章节实体类
 */
@Data
public class Chapter {
    private Long id;
    private Long courseId;
    private String title;
    private String description;
    private Integer sortOrder;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // 关联字段
    private List<Lesson> lessons;
    private List<Homework> homeworks;
}
