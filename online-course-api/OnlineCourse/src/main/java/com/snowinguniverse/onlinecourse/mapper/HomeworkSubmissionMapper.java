package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.HomeworkSubmission;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 作业提交Mapper接口
 */
@Mapper
public interface HomeworkSubmissionMapper {
    
    /**
     * 查询作业提交状态和分数
     */
    @Select("SELECT * FROM homework_submissions WHERE homework_id = #{homeworkId} AND student_id = #{userId}")
    HomeworkSubmission findByHomeworkIdAndUserId(Long homeworkId, Long userId);
    
    /**
     * 查询指定用户指定课程的所有作业提交记录
     */
    @Select("SELECT hs.* FROM homework_submissions hs " +
            "INNER JOIN homeworks h ON hs.homework_id = h.id " +
            "WHERE h.course_id = #{courseId} AND hs.student_id = #{userId} " +
            "ORDER BY hs.submitted_at DESC")
    List<HomeworkSubmission> findByUserIdAndCourseId(Long userId, Long courseId);
}
