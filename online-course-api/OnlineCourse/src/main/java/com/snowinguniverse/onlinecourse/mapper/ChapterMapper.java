package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.Chapter;
import com.snowinguniverse.onlinecourse.dto.ChapterLessonDTO;
import com.snowinguniverse.onlinecourse.dto.ChapterHomeworkDTO;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 章节Mapper接口
 */
@Mapper
public interface ChapterMapper {
    
    /**
     * 根据课程ID查询所有章节
     */
    @Select("SELECT * FROM chapters WHERE course_id = #{courseId} ORDER BY sort_order ASC")
    List<Chapter> findByCourseId(Long courseId);
    
    /**
     * 章节课时综合查询
     */
    @Select("SELECT * FROM chapters WHERE course_id = #{courseId} ORDER BY sort_order ASC")
    @Results({
        @Result(property = "id", column = "id"),
        @Result(property = "courseId", column = "course_id"),
        @Result(property = "title", column = "title"),
        @Result(property = "description", column = "description"),
        @Result(property = "sortOrder", column = "sort_order"),
        @Result(property = "createdAt", column = "created_at"),
        @Result(property = "updatedAt", column = "updated_at"),
        @Result(property = "lessons", column = "id", 
                many = @Many(select = "com.snowinguniverse.onlinecourse.mapper.LessonMapper.findByChapterId"))
    })
    List<ChapterLessonDTO> findChapterLessonsByCourseId(Long courseId);
    
    /**
     * 章节作业综合查询
     */
    @Select("SELECT * FROM chapters WHERE course_id = #{courseId} ORDER BY sort_order ASC")
    @Results({
        @Result(property = "id", column = "id"),
        @Result(property = "courseId", column = "course_id"),
        @Result(property = "title", column = "title"),
        @Result(property = "description", column = "description"),
        @Result(property = "sortOrder", column = "sort_order"),
        @Result(property = "createdAt", column = "created_at"),
        @Result(property = "updatedAt", column = "updated_at"),
        @Result(property = "homeworks", column = "id", 
                many = @Many(select = "com.snowinguniverse.onlinecourse.mapper.HomeworkMapper.findByChapterId"))
    })
    List<ChapterHomeworkDTO> findChapterHomeworksByCourseId(Long courseId);
}
