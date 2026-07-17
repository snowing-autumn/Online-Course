package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 课时实体类
 */
@Data
public class Lesson {
    private Long id;
    private Long chapterId;
    private String title;
    private String description;
    private String videoUrl;
    private Integer duration;
    private Integer sortOrder;
    private Boolean isFree;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
