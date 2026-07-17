package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.entity.Comment;
import com.snowinguniverse.onlinecourse.service.CommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/comment")
public class CommentController {
    
    @Autowired
    private CommentService commentService;
    
    /**
     * 16. 评论查询
     */
    @GetMapping("/lesson/{lessonId}")
    public Result<List<Comment>> getLessonComments(@PathVariable Long lessonId) {
        try {
            List<Comment> comments = commentService.getLessonComments(lessonId);
            return Result.success(comments);
        } catch (Exception e) {
            return Result.error("查询课时评论失败：" + e.getMessage());
        }
    }
    
    /**
     * 17. 点赞查询
     */
    @GetMapping("/{commentId}/likes")
    public Result<Integer> getCommentLikes(@PathVariable Long commentId) {
        try {
            Integer likeCount = commentService.getCommentLikeCount(commentId);
            return Result.success(likeCount);
        } catch (Exception e) {
            return Result.error("查询评论点赞失败：" + e.getMessage());
        }
    }
    
    /**
     * 18. 点赞
     */
    @PostMapping("/{commentId}/like")
    public Result<String> likeComment(@PathVariable Long commentId, @RequestParam Long userId) {
        try {
            boolean success = commentService.likeComment(commentId, userId);
            if (success) {
                return Result.success("点赞成功");
            } else {
                return Result.error("重复点赞或点赞失败");
            }
        } catch (Exception e) {
            return Result.error("点赞失败：" + e.getMessage());
        }
    }
    
    /**
     * 19. 发表课时评论
     */
    @PostMapping("/lesson/{lessonId}")
    public Result<Comment> addLessonComment(@PathVariable Long lessonId, 
                                          @RequestParam Long userId, 
                                          @RequestParam String content) {
        try {
            if (content == null || content.trim().isEmpty()) {
                return Result.error("评论内容不能为空");
            }
            Comment comment = commentService.addLessonComment(lessonId, userId, content.trim());
            if (comment != null) {
                return Result.success(comment);
            } else {
                return Result.error("发表评论失败");
            }
        } catch (Exception e) {
            return Result.error("发表评论失败：" + e.getMessage());
        }
    }
    
    /**
     * 20. 回复评论
     */
    @PostMapping("/{commentId}/reply")
    public Result<Comment> replyComment(@PathVariable Long commentId, 
                                      @RequestParam Long userId, 
                                      @RequestParam String content) {
        try {
            if (content == null || content.trim().isEmpty()) {
                return Result.error("回复内容不能为空");
            }
            Comment reply = commentService.replyComment(commentId, userId, content.trim());
            if (reply != null) {
                return Result.success(reply);
            } else {
                return Result.error("回复评论失败");
            }
        } catch (Exception e) {
            return Result.error("回复评论失败：" + e.getMessage());
        }
    }
}
