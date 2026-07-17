package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.StudyProgress;
import org.apache.ibatis.annotations.*;

/**
 * 学习进度Mapper接口
 */
@Mapper
public interface StudyProgressMapper {
    
    /**
     * 查询章节学习进度
     */
    @Select("SELECT * FROM study_progress WHERE student_id = #{userId} AND lesson_id = #{lessonId}")
    StudyProgress findByUserIdAndLessonId(Long userId, Long lessonId);
}
