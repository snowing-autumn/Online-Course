package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.ExamSubmission;
import org.apache.ibatis.annotations.*;

/**
 * 考试提交Mapper接口
 */
@Mapper
public interface ExamSubmissionMapper {
    
    /**
     * 查询考试提交状态和分数
     */
    @Select("SELECT * FROM exam_submissions WHERE exam_id = #{examId} AND student_id = #{userId}")
    ExamSubmission findByExamIdAndUserId(Long examId, Long userId);
}
