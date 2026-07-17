package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.entity.Homework;
import com.snowinguniverse.onlinecourse.entity.HomeworkQuestion;
import com.snowinguniverse.onlinecourse.entity.HomeworkSubmission;
import com.snowinguniverse.onlinecourse.mapper.HomeworkMapper;
import com.snowinguniverse.onlinecourse.mapper.HomeworkSubmissionMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 作业服务类
 */
@Service
public class HomeworkService {
    
    @Autowired
    private HomeworkMapper homeworkMapper;
    
    @Autowired
    private HomeworkSubmissionMapper homeworkSubmissionMapper;
    
    /**
     * 查询章节作业
     */
    public List<Homework> getChapterHomeworks(Long chapterId) {
        return homeworkMapper.findByChapterId(chapterId);
    }
    
    /**
     * 查询作业题目
     */
    public List<HomeworkQuestion> getHomeworkQuestions(Long homeworkId) {
        return homeworkMapper.findQuestionsByHomeworkId(homeworkId);
    }
    
    /**
     * 查询作业提交状态
     */
    public HomeworkSubmission getHomeworkSubmission(Long homeworkId, Long userId) {
        return homeworkSubmissionMapper.findByHomeworkIdAndUserId(homeworkId, userId);
    }
    
    /**
     * 查询指定用户指定课程的所有作业提交记录
     */
    public List<HomeworkSubmission> getUserCourseHomeworkSubmissions(Long userId, Long courseId) {
        return homeworkSubmissionMapper.findByUserIdAndCourseId(userId, courseId);
    }
}
