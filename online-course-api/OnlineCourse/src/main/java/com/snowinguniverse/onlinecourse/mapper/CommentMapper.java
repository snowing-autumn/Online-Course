package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.Comment;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 评论Mapper接口
 */
@Mapper
public interface CommentMapper {
    
    /**
     * 根据课时ID查询评论
     */
    @Select("SELECT c.*, u.nickname as user_nickname, u.avatar_url as user_avatar_url " +
            "FROM comments c JOIN users u ON c.user_id = u.id " +
            "WHERE c.lesson_id = #{lessonId} AND c.status = 'NORMAL' " +
            "ORDER BY c.is_top DESC, c.created_at DESC")
    List<Comment> findByLessonId(Long lessonId);
    
    /**
     * 根据评论ID查询点赞数
     */
    @Select("SELECT COUNT(*) FROM comment_likes WHERE comment_id = #{commentId}")
    Integer getLikeCountByCommentId(Long commentId);
    
    /**
     * 点赞评论 - 增加点赞记录
     */
    @Insert("INSERT IGNORE INTO comment_likes(comment_id, user_id) VALUES(#{commentId}, #{userId})")
    int insertLike(Long commentId, Long userId);
    
    /**
     * 点赞评论 - 更新评论点赞数
     */
    @Update("UPDATE comments SET like_count = like_count + 1 WHERE id = #{commentId}")
    int incrementLikeCount(Long commentId);
    
    /**
     * 插入评论
     */
    @Insert("INSERT INTO comments(lesson_id, user_id, parent_id, content, is_top, like_count, reply_count, status) " +
            "VALUES(#{lessonId}, #{userId}, #{parentId}, #{content}, #{isTop}, #{likeCount}, #{replyCount}, #{status})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insertComment(Comment comment);
    
    /**
     * 根据ID查询评论
     */
    @Select("SELECT c.*, u.nickname as user_nickname, u.avatar_url as user_avatar_url " +
            "FROM comments c JOIN users u ON c.user_id = u.id " +
            "WHERE c.id = #{id}")
    Comment findById(Long id);
    
    /**
     * 更新评论回复数
     */
    @Update("UPDATE comments SET reply_count = reply_count + 1 WHERE id = #{commentId}")
    int incrementReplyCount(Long commentId);
}
