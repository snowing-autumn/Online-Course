package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.entity.StudyProgress;
import com.snowinguniverse.onlinecourse.entity.StudyStatistics;
import com.snowinguniverse.onlinecourse.mapper.StudyProgressMapper;
import com.snowinguniverse.onlinecourse.mapper.StudyStatisticsMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 学习相关服务类
 */
@Service
public class StudyService {
    
    @Autowired
    private StudyProgressMapper studyProgressMapper;
    
    @Autowired
    private StudyStatisticsMapper studyStatisticsMapper;
    
    /**
     * 查询章节学习进度
     */
    public StudyProgress getStudyProgress(Long userId, Long lessonId) {
        return studyProgressMapper.findByUserIdAndLessonId(userId, lessonId);
    }
    
    /**
     * 查询个人学习日志
     */
    public List<StudyStatistics> getStudyStatistics(Long userId) {
        return studyStatisticsMapper.findByUserId(userId);
    }
}
