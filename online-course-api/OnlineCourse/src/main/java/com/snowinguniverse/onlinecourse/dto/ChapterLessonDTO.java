package com.snowinguniverse.onlinecourse.dto;

import com.snowinguniverse.onlinecourse.entity.Lesson;
import lombok.Data;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 章节课时综合DTO
 */
@Data
public class ChapterLessonDTO {
    private Long id;
    private Long courseId;
    private String title;
    private String description;
    private Integer sortOrder;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    private List<Lesson> lessons;
}
