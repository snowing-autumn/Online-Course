package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 考试题目实体类
 */
@Data
public class ExamQuestion {
    private Long id;
    private Long examId;
    private String type;
    private String question;
    private String options;
    private String correctAnswer;
    private Integer score;
    private Integer sortOrder;
    private LocalDateTime createdAt;
}
