package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.entity.Lesson;
import com.snowinguniverse.onlinecourse.service.LessonService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/lesson")
public class LessonController {
    
    @Autowired
    private LessonService lessonService;
    
    /**
     * 9. 课时查询
     */
    @GetMapping("/chapter/{chapterId}")
    public Result<List<Lesson>> getChapterLessons(@PathVariable Long chapterId) {
        try {
            List<Lesson> lessons = lessonService.getChapterLessons(chapterId);
            return Result.success(lessons);
        } catch (Exception e) {
            return Result.error("查询章节课时失败：" + e.getMessage());
        }
    }
}
