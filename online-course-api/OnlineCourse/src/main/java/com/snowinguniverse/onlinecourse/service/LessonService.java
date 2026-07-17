package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.entity.Lesson;
import com.snowinguniverse.onlinecourse.mapper.LessonMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 课时服务类
 */
@Service
public class LessonService {
    
    @Autowired
    private LessonMapper lessonMapper;
    
    /**
     * 查询章节课时
     */
    public List<Lesson> getChapterLessons(Long chapterId) {
        return lessonMapper.findByChapterId(chapterId);
    }
}
