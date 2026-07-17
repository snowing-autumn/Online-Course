package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.dto.ChapterHomeworkDTO;
import com.snowinguniverse.onlinecourse.dto.ChapterLessonDTO;
import com.snowinguniverse.onlinecourse.entity.Chapter;
import com.snowinguniverse.onlinecourse.mapper.ChapterMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 章节服务类
 */
@Service
public class ChapterService {
    
    @Autowired
    private ChapterMapper chapterMapper;
    
    /**
     * 查询课程章节
     */
    public List<Chapter> getCourseChapters(Long courseId) {
        return chapterMapper.findByCourseId(courseId);
    }
    
    /**
     * 章节课时综合查询
     */
    public List<ChapterLessonDTO> getChapterLessons(Long courseId) {
        return chapterMapper.findChapterLessonsByCourseId(courseId);
    }
    
    /**
     * 章节作业综合查询
     */
    public List<ChapterHomeworkDTO> getChapterHomeworks(Long courseId) {
        return chapterMapper.findChapterHomeworksByCourseId(courseId);
    }
}
