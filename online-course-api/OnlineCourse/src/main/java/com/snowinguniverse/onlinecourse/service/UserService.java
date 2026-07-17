package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.dto.UserLoginDTO;
import com.snowinguniverse.onlinecourse.dto.UserRegisterDTO;
import com.snowinguniverse.onlinecourse.entity.User;
import com.snowinguniverse.onlinecourse.mapper.UserMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 * 用户服务类
 */
@Service
public class UserService {
    
    @Autowired
    private UserMapper userMapper;
    
    /**
     * 用户注册
     */
    public boolean register(UserRegisterDTO registerDTO) {
        // 检查邮箱是否已存在
        User existUser = userMapper.findByEmail(registerDTO.getEmail());
        if (existUser != null) {
            return false;
        }
        
        User user = new User();
        user.setEmail(registerDTO.getEmail());
        user.setPassword(registerDTO.getPassword()); // 实际项目中需要加密
        user.setNickname(registerDTO.getNickname());
        
        return userMapper.insert(user) > 0;
    }
    
    /**
     * 用户登录
     */
    public User login(UserLoginDTO loginDTO) {
        System.out.println(loginDTO.toString());
        User user = userMapper.findByEmail(loginDTO.getEmail());
        if (user != null && user.getPassword().equals(loginDTO.getPassword())) {
            return user;
        }
        return null;
    }
}
