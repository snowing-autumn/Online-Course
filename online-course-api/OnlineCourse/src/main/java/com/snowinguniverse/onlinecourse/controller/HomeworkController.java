package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.entity.Homework;
import com.snowinguniverse.onlinecourse.entity.HomeworkQuestion;
import com.snowinguniverse.onlinecourse.entity.HomeworkSubmission;
import com.snowinguniverse.onlinecourse.service.HomeworkService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/homework")
public class HomeworkController {
    
    @Autowired
    private HomeworkService homeworkService;
    
    /**
     * 11. 作业查询
     */
    @GetMapping("/chapter/{chapterId}")
    public Result<List<Homework>> getChapterHomeworks(@PathVariable Long chapterId) {
        try {
            List<Homework> homeworks = homeworkService.getChapterHomeworks(chapterId);
            return Result.success(homeworks);
        } catch (Exception e) {
            return Result.error("查询章节作业失败：" + e.getMessage());
        }
    }
    
    /**
     * 13. 作业题目查询
     */
    @GetMapping("/{homeworkId}/questions")
    public Result<List<HomeworkQuestion>> getHomeworkQuestions(@PathVariable Long homeworkId) {
        try {
            List<HomeworkQuestion> questions = homeworkService.getHomeworkQuestions(homeworkId);
            return Result.success(questions);
        } catch (Exception e) {
            return Result.error("查询作业题目失败：" + e.getMessage());
        }
    }
    
    /**
     * 22. 作业提交查询
     */
    @GetMapping("/{homeworkId}/submission")
    public Result<HomeworkSubmission> getHomeworkSubmission(@PathVariable Long homeworkId, @RequestParam Long userId) {
        try {
            HomeworkSubmission submission = homeworkService.getHomeworkSubmission(homeworkId, userId);
            return Result.success(submission);
        } catch (Exception e) {
            return Result.error("查询作业提交失败：" + e.getMessage());
        }
    }
    
    /**
     * 作业提交记录查询 - 查询指定用户指定课程的所有作业提交记录
     */
    @GetMapping("/submissions")
    public Result<List<HomeworkSubmission>> getUserCourseHomeworkSubmissions(@RequestParam Long userId, @RequestParam Long courseId) {
        try {
            List<HomeworkSubmission> submissions = homeworkService.getUserCourseHomeworkSubmissions(userId, courseId);
            return Result.success(submissions);
        } catch (Exception e) {
            return Result.error("查询作业提交记录失败：" + e.getMessage());
        }
    }
}
