package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 订单实体类
 */
@Data
public class Order {
    private Long id;
    private String orderNo;
    private Long studentId;
    private Long courseId;
    private BigDecimal originalPrice;
    private BigDecimal discountAmount;
    private BigDecimal finalPrice;
    private String paymentMethod;
    private LocalDateTime paymentTime;
    private String status;
    private String refundReason;
    private LocalDateTime refundTime;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
