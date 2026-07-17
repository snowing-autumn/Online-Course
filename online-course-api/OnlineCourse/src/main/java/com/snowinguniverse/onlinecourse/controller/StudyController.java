package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.entity.StudyProgress;
import com.snowinguniverse.onlinecourse.entity.StudyStatistics;
import com.snowinguniverse.onlinecourse.service.StudyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/study")
public class StudyController {
    
    @Autowired
    private StudyService studyService;
    
    /**
     * 21. 章节进度查询
     */
    @GetMapping("/progress")
    public Result<StudyProgress> getStudyProgress(@RequestParam Long userId, @RequestParam Long lessonId) {
        try {
            StudyProgress progress = studyService.getStudyProgress(userId, lessonId);
            return Result.success(progress);
        } catch (Exception e) {
            return Result.error("查询学习进度失败：" + e.getMessage());
        }
    }
    
    /**
     * 24. 个人学习日志
     */
    @GetMapping("/statistics/{userId}")
    public Result<List<StudyStatistics>> getStudyStatistics(@PathVariable Long userId) {
        try {
            List<StudyStatistics> statistics = studyService.getStudyStatistics(userId);
            return Result.success(statistics);
        } catch (Exception e) {
            return Result.error("查询学习统计失败：" + e.getMessage());
        }
    }
}
