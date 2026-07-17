package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.Notification;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 通知Mapper接口
 */
@Mapper
public interface NotificationMapper {
    
    /**
     * 查询课程通知
     */
    @Select("SELECT * FROM notifications WHERE user_id = #{userId} AND course_id = #{courseId} ORDER BY created_at DESC")
    List<Notification> findCourseNotifications(Long userId, Long courseId);
    
    /**
     * 查询用户所有通知
     */
    @Select("SELECT * FROM notifications WHERE user_id = #{userId} ORDER BY created_at DESC")
    List<Notification> findUserNotifications(Long userId);
}
