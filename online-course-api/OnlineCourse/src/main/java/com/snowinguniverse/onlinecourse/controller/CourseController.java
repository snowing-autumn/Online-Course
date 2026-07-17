package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.dto.CourseSearchDTO;
import com.snowinguniverse.onlinecourse.entity.Course;
import com.snowinguniverse.onlinecourse.service.CourseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.List;

@RestController
@RequestMapping("/api/course")
public class CourseController {
    
    @Autowired
    private CourseService courseService;

    @GetMapping("/schools")
    public Result<List<String>> findAllSchools(){
        try {
            List<String> schools = courseService.findAllSchools();
            return Result.success(schools);
        } catch (Exception e) {
            return Result.error("查询学校失败：" + e.getMessage());
        }
    }
    
    /**
     * 3. 查询热门课程
     */
    @GetMapping("/popular")
    public Result<List<Course>> getPopularCourses() {
        try {
            List<Course> courses = courseService.getPopularCourses();
            return Result.success(courses);
        } catch (Exception e) {
            return Result.error("查询热门课程失败：" + e.getMessage());
        }
    }
    
    /**
     * 4. 查询高分课程
     */
    @GetMapping("/high-rated")
    public Result<List<Course>> getHighRatedCourses() {
        try {
            List<Course> courses = courseService.getHighRatedCourses();
            return Result.success(courses);
        } catch (Exception e) {
            return Result.error("查询高分课程失败：" + e.getMessage());
        }
    }
    
    /**
     * 5. 课程检索
     */
    @PostMapping("/search")
    public Result<List<Course>> searchCourses(@RequestBody CourseSearchDTO searchDTO) {

        try {
            List<Course> courses = courseService.searchCourses(searchDTO);
            return Result.success(courses);
        } catch (Exception e) {
            return Result.error("课程检索失败：" + e.getMessage());
        }
    }
    
    /**
     * 26. 今日收入查询
     */
    @GetMapping("/teacher/{teacherId}/today-income")
    public Result<BigDecimal> getTodayIncome(@PathVariable Long teacherId) {
        try {
            BigDecimal income = courseService.getTodayIncomeByTeacherId(teacherId);
            return Result.success(income);
        } catch (Exception e) {
            return Result.error("查询今日收入失败：" + e.getMessage());
        }
    }
    
    /**
     * 27. 今日学生查询
     */
    @GetMapping("/teacher/{teacherId}/today-students")
    public Result<Integer> getTodayStudentCount(@PathVariable Long teacherId) {
        try {
            Integer count = courseService.getTodayStudentCountByTeacherId(teacherId);
            return Result.success(count);
        } catch (Exception e) {
            return Result.error("查询今日学生数失败：" + e.getMessage());
        }
    }
}
