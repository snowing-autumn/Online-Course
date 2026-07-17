package com.snowinguniverse.onlinecourse.entity;

import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 用户实体类
 */
@Data
public class User {
    private Long id;
    private String email;
    private String password;
    private String nickname;
    private String realName;
    private String avatarUrl;
    private String phone;
    private String gender;
    private LocalDate birthday;
    private String school;
    private String role;
    private String status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
