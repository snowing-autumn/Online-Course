package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.Order;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 订单Mapper接口
 */
@Mapper
public interface OrderMapper {
    
    /**
     * 创建订单
     */
    @Insert("INSERT INTO orders(order_no, student_id, course_id, original_price, discount_amount, final_price, status) " +
            "VALUES(#{orderNo}, #{studentId}, #{courseId}, #{originalPrice}, #{discountAmount}, #{finalPrice}, 'PENDING')")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(Order order);
    
    /**
     * 查询用户是否已购买课程(未退款)
     */
    @Select("SELECT COUNT(*) FROM orders WHERE student_id = #{userId} AND course_id = #{courseId} AND status != 'REFUNDED'")
    int checkUserPurchased(Long userId, Long courseId);
    
    /**
     * 查询用户购买的所有课程
     */
    @Select("SELECT o.*, c.title as course_title, c.cover_url, c.teacher_id " +
            "FROM orders o " +
            "JOIN courses c ON o.course_id = c.id " +
            "WHERE o.student_id = #{userId} AND o.status = 'PAID' " +
            "ORDER BY o.payment_time DESC")
    @Results({
        @Result(property = "id", column = "id"),
        @Result(property = "courseId", column = "course_id"),
        @Result(property = "studentId", column = "student_id")
    })
    List<Order> findUserPurchasedCourses(Long userId);
}
