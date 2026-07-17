package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.dto.UserLoginDTO;
import com.snowinguniverse.onlinecourse.dto.UserRegisterDTO;
import com.snowinguniverse.onlinecourse.entity.User;
import com.snowinguniverse.onlinecourse.service.UserService;
import com.snowinguniverse.onlinecourse.util.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/user")
public class UserController {
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private JwtUtil jwtUtil;
    
    /**
     * 1. 用户注册
     */
    @PostMapping("/register")
    public Result<String> register(@RequestBody UserRegisterDTO registerDTO) {
        try {
            boolean success = userService.register(registerDTO);
            if (success) {
                return Result.success("注册成功");
            } else {
                return Result.error("邮箱已存在");
            }
        } catch (Exception e) {
            return Result.error("注册失败：" + e.getMessage());
        }
    }
    
    /**
     * 2. 用户登录
     */
    @PostMapping("/login")
    public Result<Map<String, Object>> login(@RequestBody UserLoginDTO loginDTO) {
        try {
            User user = userService.login(loginDTO);
            if (user != null) {
                // 生成JWT token
                String token = jwtUtil.generateToken(user.getId(), user.getEmail(), user.getRole());
                
                // 隐藏密码
                user.setPassword(null);
                
                // 返回用户信息和token
                Map<String, Object> result = new HashMap<>();
                result.put("user", user);
                result.put("token", token);
                
                return Result.success("登录成功", result);
            } else {
                return Result.error("邮箱或密码错误");
            }
        } catch (Exception e) {
            return Result.error("登录失败：" + e.getMessage());
        }
    }
}
