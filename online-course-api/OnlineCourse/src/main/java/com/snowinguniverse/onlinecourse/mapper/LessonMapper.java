package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.Lesson;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 课时Mapper接口
 */
@Mapper
public interface LessonMapper {
    
    /**
     * 根据章节ID查询所有课时
     */
    @Select("SELECT * FROM lessons WHERE chapter_id = #{chapterId} ORDER BY sort_order ASC")
    List<Lesson> findByChapterId(Long chapterId);
}
