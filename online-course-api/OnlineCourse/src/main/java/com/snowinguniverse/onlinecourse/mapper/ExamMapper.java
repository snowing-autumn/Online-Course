package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.Exam;
import com.snowinguniverse.onlinecourse.entity.ExamQuestion;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 考试Mapper接口
 */
@Mapper
public interface ExamMapper {
    
    /**
     * 根据课程ID查询考试
     */
    @Select("SELECT * FROM exams WHERE course_id = #{courseId} ORDER BY created_at DESC")
    List<Exam> findByCourseId(Long courseId);
    
    /**
     * 根据考试ID查询题目
     */
    @Select("SELECT * FROM exam_questions WHERE exam_id = #{examId} ORDER BY sort_order ASC")
    List<ExamQuestion> findQuestionsByExamId(Long examId);
}
