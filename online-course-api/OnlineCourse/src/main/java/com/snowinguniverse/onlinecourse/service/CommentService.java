package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.entity.Comment;
import com.snowinguniverse.onlinecourse.mapper.CommentMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 评论服务类
 */
@Service
public class CommentService {
    
    @Autowired
    private CommentMapper commentMapper;
    
    /**
     * 查询课时评论
     */
    public List<Comment> getLessonComments(Long lessonId) {
        return commentMapper.findByLessonId(lessonId);
    }
    
    /**
     * 查询评论点赞数
     */
    public Integer getCommentLikeCount(Long commentId) {
        return commentMapper.getLikeCountByCommentId(commentId);
    }
    
    /**
     * 点赞评论
     */
    public boolean likeComment(Long commentId, Long userId) {
        // 添加点赞记录
        int likeResult = commentMapper.insertLike(commentId, userId);
        if (likeResult > 0) {
            // 更新点赞数
            commentMapper.incrementLikeCount(commentId);
            return true;
        }
        return false;
    }
    
    /**
     * 发表课时评论
     */
    public Comment addLessonComment(Long lessonId, Long userId, String content) {
        Comment comment = new Comment();
        comment.setLessonId(lessonId);
        comment.setUserId(userId);
        comment.setContent(content);
        comment.setParentId(null); // 课时评论没有父评论
        comment.setIsTop(false);
        comment.setLikeCount(0);
        comment.setReplyCount(0);
        comment.setStatus("NORMAL");
        
        int result = commentMapper.insertComment(comment);
        if (result > 0) {
            return commentMapper.findById(comment.getId());
        }
        return null;
    }
    
    /**
     * 回复评论
     */
    public Comment replyComment(Long parentCommentId, Long userId, String content) {
        // 先获取父评论信息
        Comment parentComment = commentMapper.findById(parentCommentId);
        if (parentComment == null) {
            throw new RuntimeException("父评论不存在");
        }
        
        Comment reply = new Comment();
        reply.setLessonId(parentComment.getLessonId());
        reply.setUserId(userId);
        reply.setContent(content);
        reply.setParentId(parentCommentId);
        reply.setIsTop(false);
        reply.setLikeCount(0);
        reply.setReplyCount(0);
        reply.setStatus("NORMAL");
        
        int result = commentMapper.insertComment(reply);
        if (result > 0) {
            // 更新父评论的回复数
            commentMapper.incrementReplyCount(parentCommentId);
            return commentMapper.findById(reply.getId());
        }
        return null;
    }
}
