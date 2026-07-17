package com.snowinguniverse.onlinecourse.dto;

import lombok.Data;

/**
 * 用户注册DTO
 */
@Data
public class UserRegisterDTO {
    private String email;
    private String password;
    private String nickname;
}
