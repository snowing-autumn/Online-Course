package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 作业题目实体类
 */
@Data
public class HomeworkQuestion {
    private Long id;
    private Long homeworkId;
    private String type;
    private String question;
    private String options;
    private String correctAnswer;
    private Integer score;
    private Integer sortOrder;
    private LocalDateTime createdAt;
}
