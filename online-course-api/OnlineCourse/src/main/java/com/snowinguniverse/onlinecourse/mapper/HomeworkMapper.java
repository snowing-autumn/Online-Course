package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.Homework;
import com.snowinguniverse.onlinecourse.entity.HomeworkQuestion;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 作业Mapper接口
 */
@Mapper
public interface HomeworkMapper {
    
    /**
     * 根据章节ID查询所有作业
     */
    @Select("SELECT * FROM homeworks WHERE chapter_id = #{chapterId} ORDER BY created_at DESC")
    List<Homework> findByChapterId(Long chapterId);
    
    /**
     * 根据作业ID查询题目
     */
    @Select("SELECT * FROM homework_questions WHERE homework_id = #{homeworkId} ORDER BY sort_order ASC")
    List<HomeworkQuestion> findQuestionsByHomeworkId(Long homeworkId);
}
