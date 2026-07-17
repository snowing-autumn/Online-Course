package com.snowinguniverse.onlinecourse.service;

import com.snowinguniverse.onlinecourse.dto.CourseSearchDTO;
import com.snowinguniverse.onlinecourse.entity.Course;
import com.snowinguniverse.onlinecourse.mapper.CourseMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;

/**
 * 课程服务类
 */
@Service
public class CourseService {
    
    @Autowired
    private CourseMapper courseMapper;

    public List<String> findAllSchools(){
        return courseMapper.getSchools();
    }
    
    /**
     * 查询热门课程
     */
    public List<Course> getPopularCourses() {
        return courseMapper.findPopularCourses();
    }
    
    /**
     * 查询高分课程
     */
    public List<Course> getHighRatedCourses() {
        return courseMapper.findHighRatedCourses();
    }
    
    /**
     * 课程搜索
     */
    public List<Course> searchCourses(CourseSearchDTO searchDTO) {
        return courseMapper.searchCourses(searchDTO);
    }
    
    /**
     * 查询教师今日收入
     */
    public BigDecimal getTodayIncomeByTeacherId(Long teacherId) {
        return courseMapper.getTodayIncomeByTeacherId(teacherId);
    }
    
    /**
     * 查询教师今日新增学生数
     */
    public Integer getTodayStudentCountByTeacherId(Long teacherId) {
        return courseMapper.getTodayStudentCountByTeacherId(teacherId);
    }
}
