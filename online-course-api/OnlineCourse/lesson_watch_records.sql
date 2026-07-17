-- 课时观看时长记录表
USE course_platform;
DROP TABLE IF EXISTS `lesson_watch_records`;
CREATE TABLE `lesson_watch_records` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `lesson_id` bigint NOT NULL COMMENT '课时ID',
  `student_id` bigint NOT NULL COMMENT '学生ID',
  `watch_duration` int NOT NULL DEFAULT '0' COMMENT '观看时长(秒)',
  `total_duration` int NOT NULL DEFAULT '0' COMMENT '课时总时长(秒)',
  `watch_progress` decimal(5,2) NOT NULL DEFAULT '0.00' COMMENT '观看进度(百分比)',
  `last_position` int NOT NULL DEFAULT '0' COMMENT '最后观看位置(秒)',
  `is_completed` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否完成观看',
  `first_watch_at` timestamp NULL DEFAULT NULL COMMENT '首次观看时间',
  `last_watch_at` timestamp NULL DEFAULT NULL COMMENT '最后观看时间',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_lesson_student` (`lesson_id`, `student_id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_lesson_id` (`lesson_id`),
  KEY `idx_watch_progress` (`watch_progress`),
  KEY `idx_is_completed` (`is_completed`),
  CONSTRAINT `fk_watch_records_lesson` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_watch_records_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='课时观看时长记录表';

-- 插入一些示例数据
INSERT INTO `lesson_watch_records` (`lesson_id`, `student_id`, `watch_duration`, `total_duration`, `watch_progress`, `last_position`, `is_completed`, `first_watch_at`, `last_watch_at`) VALUES
(1, 5, 1800, 1800, 100.00, 1800, 1, '2024-03-01 10:00:00', '2024-03-01 10:30:00'),
(2, 5, 1500, 2100, 71.43, 1500, 0, '2024-03-02 14:00:00', '2024-03-02 14:25:00'),
(3, 5, 950, 1900, 50.00, 950, 0, '2024-03-03 16:00:00', '2024-03-03 16:15:50'),
(1, 6, 1800, 1800, 100.00, 1800, 1, '2024-03-01 09:00:00', '2024-03-01 09:30:00'),
(2, 6, 2100, 2100, 100.00, 2100, 1, '2024-03-02 15:00:00', '2024-03-02 15:35:00'),
(3, 6, 1900, 1900, 100.00, 1900, 1, '2024-03-03 17:00:00', '2024-03-03 17:31:40'),
(4, 6, 1100, 2200, 50.00, 1100, 0, '2024-03-04 10:00:00', '2024-03-04 10:18:20'),
(8, 7, 2400, 2400, 100.00, 2400, 1, '2024-03-05 11:00:00', '2024-03-05 11:40:00'),
(9, 7, 1800, 2100, 85.71, 1800, 0, '2024-03-06 13:00:00', '2024-03-06 13:30:00'),
(10, 7, 2800, 2800, 100.00, 2800, 1, '2024-03-07 15:00:00', '2024-03-07 15:46:40'),
(1, 8, 1800, 1800, 100.00, 1800, 1, '2024-02-28 08:30:00', '2024-02-28 09:00:00'),
(2, 8, 2100, 2100, 100.00, 2100, 1, '2024-02-29 10:00:00', '2024-02-29 10:35:00'),
(3, 8, 1900, 1900, 100.00, 1900, 1, '2024-03-01 14:00:00', '2024-03-01 14:31:40'),
(4, 8, 2200, 2200, 100.00, 2200, 1, '2024-03-02 16:00:00', '2024-03-02 16:36:40'),
(8, 9, 2400, 2400, 100.00, 2400, 1, '2024-03-08 09:00:00', '2024-03-08 09:40:00'),
(9, 9, 2100, 2100, 100.00, 2100, 1, '2024-03-09 11:00:00', '2024-03-09 11:35:00'),
(10, 9, 2200, 2800, 78.57, 2200, 0, '2024-03-10 13:00:00', '2024-03-10 13:36:40'),
(11, 9, 3000, 3000, 100.00, 3000, 1, '2024-03-11 15:00:00', '2024-03-11 15:50:00');