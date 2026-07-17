package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.dto.ChapterHomeworkDTO;
import com.snowinguniverse.onlinecourse.dto.ChapterLessonDTO;
import com.snowinguniverse.onlinecourse.entity.Chapter;
import com.snowinguniverse.onlinecourse.service.ChapterService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/chapter")
public class ChapterController {
    
    @Autowired
    private ChapterService chapterService;
    
    /**
     * 8. 课程章节查询
     */
    @GetMapping("/course/{courseId}")
    public Result<List<Chapter>> getCourseChapters(@PathVariable Long courseId) {
        try {
            List<Chapter> chapters = chapterService.getCourseChapters(courseId);
            return Result.success(chapters);
        } catch (Exception e) {
            return Result.error("查询课程章节失败：" + e.getMessage());
        }
    }
    
    /**
     * 10. 课时章节综合查询
     */
    @GetMapping("/course/{courseId}/with-lessons")
    public Result<List<ChapterLessonDTO>> getChapterLessons(@PathVariable Long courseId) {
        try {
            List<ChapterLessonDTO> chapterLessons = chapterService.getChapterLessons(courseId);
            return Result.success(chapterLessons);
        } catch (Exception e) {
            return Result.error("查询章节课时失败：" + e.getMessage());
        }
    }
    
    /**
     * 12. 作业章节综合查询
     */
    @GetMapping("/course/{courseId}/with-homeworks")
    public Result<List<ChapterHomeworkDTO>> getChapterHomeworks(@PathVariable Long courseId) {
        try {
            List<ChapterHomeworkDTO> chapterHomeworks = chapterService.getChapterHomeworks(courseId);
            return Result.success(chapterHomeworks);
        } catch (Exception e) {
            return Result.error("查询章节作业失败：" + e.getMessage());
        }
    }
}
