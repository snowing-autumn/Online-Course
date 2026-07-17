package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.entity.Notification;
import com.snowinguniverse.onlinecourse.service.NotificationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/notification")
public class NotificationController {
    
    @Autowired
    private NotificationService notificationService;
    
    /**
     * 19. 课程通知查询
     */
    @GetMapping("/course")
    public Result<List<Notification>> getCourseNotifications(@RequestParam Long userId, @RequestParam Long courseId) {
        try {
            List<Notification> notifications = notificationService.getCourseNotifications(userId, courseId);
            return Result.success(notifications);
        } catch (Exception e) {
            return Result.error("查询课程通知失败：" + e.getMessage());
        }
    }
    
    /**
     * 20. 用户通知查询
     */
    @GetMapping("/user/{userId}")
    public Result<List<Notification>> getUserNotifications(@PathVariable Long userId) {
        try {
            List<Notification> notifications = notificationService.getUserNotifications(userId);
            return Result.success(notifications);
        } catch (Exception e) {
            return Result.error("查询用户通知失败：" + e.getMessage());
        }
    }
}
