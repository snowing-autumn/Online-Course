package com.snowinguniverse.onlinecourse.dto;

import lombok.Data;

/**
 * 用户登录DTO
 */
@Data
public class UserLoginDTO {
    private String email;
    private String password;
}
