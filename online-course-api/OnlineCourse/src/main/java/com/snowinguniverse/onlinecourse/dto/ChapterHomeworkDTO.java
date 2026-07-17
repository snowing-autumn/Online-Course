package com.snowinguniverse.onlinecourse.dto;

import com.snowinguniverse.onlinecourse.entity.Homework;
import lombok.Data;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 章节作业综合DTO
 */
@Data
public class ChapterHomeworkDTO {
    private Long id;
    private Long courseId;
    private String title;
    private String description;
    private Integer sortOrder;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    private List<Homework> homeworks;
}
