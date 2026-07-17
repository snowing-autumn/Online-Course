package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.entity.Exam;
import com.snowinguniverse.onlinecourse.entity.ExamQuestion;
import com.snowinguniverse.onlinecourse.entity.ExamSubmission;
import com.snowinguniverse.onlinecourse.mapper.ExamMapper;
import com.snowinguniverse.onlinecourse.mapper.ExamSubmissionMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 考试服务类
 */
@Service
public class ExamService {
    
    @Autowired
    private ExamMapper examMapper;
    
    @Autowired
    private ExamSubmissionMapper examSubmissionMapper;
    
    /**
     * 查询课程考试
     */
    public List<Exam> getCourseExams(Long courseId) {
        return examMapper.findByCourseId(courseId);
    }
    
    /**
     * 查询考试题目
     */
    public List<ExamQuestion> getExamQuestions(Long examId) {
        return examMapper.findQuestionsByExamId(examId);
    }
    
    /**
     * 查询考试提交状态
     */
    public ExamSubmission getExamSubmission(Long examId, Long userId) {
        return examSubmissionMapper.findByExamIdAndUserId(examId, userId);
    }
}
