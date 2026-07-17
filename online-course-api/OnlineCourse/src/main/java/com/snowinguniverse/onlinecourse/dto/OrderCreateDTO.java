package com.snowinguniverse.onlinecourse.dto;

import lombok.Data;
import java.math.BigDecimal;

/**
 * 创建订单DTO
 */
@Data
public class OrderCreateDTO {
    private Long userId;
    private Long courseId;
    private BigDecimal originalPrice;
    private BigDecimal finalPrice;
}
