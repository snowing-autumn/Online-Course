package com.snowinguniverse.onlinecourse.dto;

import lombok.Data;

/**
 * 课程搜索DTO
 */
@Data
public class CourseSearchDTO {
    private String status;        // 开课状态
    private String category;      // 课程分类
    private Boolean isFree;       // 是否免费
    private String school;        // 开办学校
    private String keyword;       // 课程名关键词
}
