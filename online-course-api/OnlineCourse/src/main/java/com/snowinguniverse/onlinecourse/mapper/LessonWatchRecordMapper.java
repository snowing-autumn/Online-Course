package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.LessonWatchRecord;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 课时观看记录Mapper
 */
@Mapper
public interface LessonWatchRecordMapper {
    
    /**
     * 根据课时ID和学生ID查询观看记录
     */
    @Select("SELECT lwr.*, l.title as lesson_title, c.title as chapter_title, co.title as course_title " +
            "FROM lesson_watch_records lwr " +
            "LEFT JOIN lessons l ON lwr.lesson_id = l.id " +
            "LEFT JOIN chapters c ON l.chapter_id = c.id " +
            "LEFT JOIN courses co ON c.course_id = co.id " +
            "WHERE lwr.lesson_id = #{lessonId} AND lwr.student_id = #{studentId}")
    LessonWatchRecord findByLessonIdAndStudentId(@Param("lessonId") Long lessonId, @Param("studentId") Long studentId);
    
    /**
     * 插入新的观看记录
     */
    @Insert("INSERT INTO lesson_watch_records (lesson_id, student_id, watch_duration, total_duration, " +
            "watch_progress, last_position, is_completed, first_watch_at, last_watch_at) " +
            "VALUES (#{lessonId}, #{studentId}, #{watchDuration}, #{totalDuration}, " +
            "#{watchProgress}, #{lastPosition}, #{isCompleted}, #{firstWatchAt}, #{lastWatchAt})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(LessonWatchRecord record);
    
    /**
     * 更新观看记录
     */
    @Update("UPDATE lesson_watch_records SET " +
            "watch_duration = #{watchDuration}, " +
            "watch_progress = #{watchProgress}, " +
            "last_position = #{lastPosition}, " +
            "is_completed = #{isCompleted}, " +
            "last_watch_at = #{lastWatchAt} " +
            "WHERE lesson_id = #{lessonId} AND student_id = #{studentId}")
    int updateByLessonIdAndStudentId(LessonWatchRecord record);
    
    /**
     * 根据学生ID和课程ID查询所有课时观看记录
     */
    @Select("SELECT lwr.*, l.title as lesson_title, c.title as chapter_title, co.title as course_title " +
            "FROM lesson_watch_records lwr " +
            "LEFT JOIN lessons l ON lwr.lesson_id = l.id " +
            "LEFT JOIN chapters c ON l.chapter_id = c.id " +
            "LEFT JOIN courses co ON c.course_id = co.id " +
            "WHERE lwr.student_id = #{studentId} AND co.id = #{courseId} " +
            "ORDER BY c.sort_order, l.sort_order")
    List<LessonWatchRecord> findByStudentIdAndCourseId(@Param("studentId") Long studentId, @Param("courseId") Long courseId);
    
    /**
     * 根据课时ID获取课时总时长
     */
    @Select("SELECT duration FROM lessons WHERE id = #{lessonId}")
    Integer getLessonDuration(@Param("lessonId") Long lessonId);
}