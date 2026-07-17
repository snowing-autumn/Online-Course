package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.entity.Exam;
import com.snowinguniverse.onlinecourse.entity.ExamQuestion;
import com.snowinguniverse.onlinecourse.entity.ExamSubmission;
import com.snowinguniverse.onlinecourse.service.ExamService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/exam")
public class ExamController {
    
    @Autowired
    private ExamService examService;
    
    /**
     * 14. 考试查询
     */
    @GetMapping("/course/{courseId}")
    public Result<List<Exam>> getCourseExams(@PathVariable Long courseId) {
        try {
            List<Exam> exams = examService.getCourseExams(courseId);
            return Result.success(exams);
        } catch (Exception e) {
            return Result.error("查询课程考试失败：" + e.getMessage());
        }
    }
    
    /**
     * 15. 考试题目查询
     */
    @GetMapping("/{examId}/questions")
    public Result<List<ExamQuestion>> getExamQuestions(@PathVariable Long examId) {
        try {
            List<ExamQuestion> questions = examService.getExamQuestions(examId);
            return Result.success(questions);
        } catch (Exception e) {
            return Result.error("查询考试题目失败：" + e.getMessage());
        }
    }
    
    /**
     * 23. 考试提交查询
     */
    @GetMapping("/{examId}/submission")
    public Result<ExamSubmission> getExamSubmission(@PathVariable Long examId, @RequestParam Long userId) {
        try {
            ExamSubmission submission = examService.getExamSubmission(examId, userId);
            return Result.success(submission);
        } catch (Exception e) {
            return Result.error("查询考试提交失败：" + e.getMessage());
        }
    }
}
