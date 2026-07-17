package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.entity.Notification;
import com.snowinguniverse.onlinecourse.mapper.NotificationMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 通知服务类
 */
@Service
public class NotificationService {
    
    @Autowired
    private NotificationMapper notificationMapper;
    
    /**
     * 查询课程通知
     */
    public List<Notification> getCourseNotifications(Long userId, Long courseId) {
        return notificationMapper.findCourseNotifications(userId, courseId);
    }
    
    /**
     * 查询用户所有通知
     */
    public List<Notification> getUserNotifications(Long userId) {
        return notificationMapper.findUserNotifications(userId);
    }
}
