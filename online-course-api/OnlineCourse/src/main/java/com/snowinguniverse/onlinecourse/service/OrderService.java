package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.dto.OrderCreateDTO;
import com.snowinguniverse.onlinecourse.entity.Order;
import com.snowinguniverse.onlinecourse.mapper.OrderMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Random;

/**
 * 订单服务类
 */
@Service
public class OrderService {
    
    @Autowired
    private OrderMapper orderMapper;
    
    /**
     * 创建订单
     */
    public boolean createOrder(OrderCreateDTO orderDTO) {
        Order order = new Order();
        order.setOrderNo(generateOrderNo());
        order.setStudentId(orderDTO.getUserId());
        order.setCourseId(orderDTO.getCourseId());
        order.setOriginalPrice(orderDTO.getOriginalPrice());
        order.setDiscountAmount(orderDTO.getOriginalPrice().subtract(orderDTO.getFinalPrice()));
        order.setFinalPrice(orderDTO.getFinalPrice());
        
        return orderMapper.insert(order) > 0;
    }
    
    /**
     * 检查用户是否已购买课程
     */
    public boolean checkUserPurchased(Long userId, Long courseId) {
        return orderMapper.checkUserPurchased(userId, courseId) > 0;
    }
    
    /**
     * 查询用户购买的课程
     */
    public List<Order> getUserPurchasedCourses(Long userId) {
        return orderMapper.findUserPurchasedCourses(userId);
    }
    
    /**
     * 生成订单号
     */
    private String generateOrderNo() {
        String timeStr = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        String randomStr = String.valueOf(new Random().nextInt(9999));
        return timeStr + String.format("%04d", Integer.parseInt(randomStr));
    }
}
