package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 评论实体类
 */
@Data
public class Comment {
    private Long id;
    private Long lessonId;
    private Long userId;
    private Long parentId;
    private String content;
    private Boolean isTop;
    private Integer likeCount;
    private Integer replyCount;
    private String status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // 关联字段
    private String userNickname;
    private String userAvatarUrl;
}
