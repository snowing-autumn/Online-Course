package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.dto.WatchRecordUpdateDTO;
import com.snowinguniverse.onlinecourse.entity.LessonWatchRecord;

import java.util.List;

/**
 * 课时观看记录服务接口
 */
public interface LessonWatchRecordService {
    
    /**
     * 更新课时观看时长
     */
    void updateWatchRecord(WatchRecordUpdateDTO updateDTO);
    
    /**
     * 查询学生课程所有课时观看记录
     */
    List<LessonWatchRecord> getStudentCourseWatchRecords(Long studentId, Long courseId);
}