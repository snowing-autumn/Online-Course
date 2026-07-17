package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.dto.OrderCreateDTO;
import com.snowinguniverse.onlinecourse.entity.Order;
import com.snowinguniverse.onlinecourse.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/order")
public class OrderController {
    
    @Autowired
    private OrderService orderService;
    
    /**
     * 6. 课程购买
     */
    @PostMapping("/create")
    public Result<String> createOrder(@RequestBody OrderCreateDTO orderDTO) {
        try {
            boolean success = orderService.createOrder(orderDTO);
            if (success) {
                return Result.success("订单创建成功");
            } else {
                return Result.error("订单创建失败");
            }
        } catch (Exception e) {
            return Result.error("创建订单失败：" + e.getMessage());
        }
    }
    
    /**
     * 7. 查询已经购买课程
     */
    @GetMapping("/check")
    public Result<Boolean> checkPurchased(@RequestParam Long userId, @RequestParam Long courseId) {
        try {
            boolean purchased = orderService.checkUserPurchased(userId, courseId);
            return Result.success(purchased);
        } catch (Exception e) {
            return Result.error("查询购买状态失败：" + e.getMessage());
        }
    }
    
    /**
     * 25. 购买查询
     */
    @GetMapping("/user/{userId}/purchased")
    public Result<List<Order>> getUserPurchasedCourses(@PathVariable Long userId) {
        try {
            List<Order> orders = orderService.getUserPurchasedCourses(userId);
            return Result.success(orders);
        } catch (Exception e) {
            return Result.error("查询购买课程失败：" + e.getMessage());
        }
    }
}
