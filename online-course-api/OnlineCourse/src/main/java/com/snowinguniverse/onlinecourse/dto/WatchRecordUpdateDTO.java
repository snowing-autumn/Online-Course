package com.snowinguniverse.onlinecourse.dto;

import lombok.Data;

/**
 * 更新观看记录DTO
 */
@Data
public class WatchRecordUpdateDTO {
    private Long lessonId;
    private Long studentId;
    private Integer watchDuration;
    private Integer lastPosition;
}