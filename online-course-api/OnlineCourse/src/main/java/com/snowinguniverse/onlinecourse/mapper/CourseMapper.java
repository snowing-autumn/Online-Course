package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.dto.CourseSearchDTO;
import com.snowinguniverse.onlinecourse.entity.Course;
import org.apache.ibatis.annotations.*;

import java.math.BigDecimal;
import java.util.List;

/**
 * 课程Mapper接口
 */
@Mapper
public interface CourseMapper {
    @Select("SELECT school from courses group by school")
    List<String> getSchools();
    
    /**
     * 查询热门课程 - 学生数量最多的未结束课程
     */
    @Select("SELECT c.*, u.nickname as teacher_name, u.real_name as teacher_real_name " +
            "FROM courses c JOIN users u ON c.teacher_id = u.id " +
            "WHERE c.status != 'FINISHED' AND c.status != 'CANCELLED' " +
            "ORDER BY c.student_count DESC LIMIT 5")
    List<Course> findPopularCourses();
    
    /**
     * 查询高分课程 - 评分最高的未结束课程
     */
    @Select("SELECT c.*, u.nickname as teacher_name, u.real_name as teacher_real_name " +
            "FROM courses c JOIN users u ON c.teacher_id = u.id " +
            "WHERE c.status != 'FINISHED' AND c.status != 'CANCELLED' " +
            "ORDER BY c.rating DESC LIMIT 5")
    List<Course> findHighRatedCourses();
    
    /**
     * 课程搜索
     */
    @SelectProvider(type = CourseSearchProvider.class, method = "searchCourses")
    List<Course> searchCourses(CourseSearchDTO searchDTO);
    
    /**
     * 根据教师ID查询今日收入
     */
    @Select("SELECT COALESCE(SUM(o.final_price), 0) FROM orders o " +
            "JOIN courses c ON o.course_id = c.id " +
            "WHERE c.teacher_id = #{teacherId} " +
            "AND o.status = 'PAID' " +
            "AND DATE(o.payment_time) = CURDATE()")
    BigDecimal getTodayIncomeByTeacherId(Long teacherId);
    
    /**
     * 根据教师ID查询今日新增学生数
     */
    @Select("SELECT COUNT(DISTINCT o.student_id) FROM orders o " +
            "JOIN courses c ON o.course_id = c.id " +
            "WHERE c.teacher_id = #{teacherId} " +
            "AND o.status = 'PAID' " +
            "AND DATE(o.payment_time) = CURDATE()")
    Integer getTodayStudentCountByTeacherId(Long teacherId);
    
    /**
     * 根据ID查询课程
     */
    @Select("SELECT * FROM courses WHERE id = #{id}")
    Course findById(Long id);
    
    /**
     * 动态SQL提供类
     */
    class CourseSearchProvider {
        public String searchCourses(CourseSearchDTO searchDTO) {
            StringBuilder sql = new StringBuilder();
            sql.append("SELECT c.*, u.nickname as teacher_name, u.real_name as teacher_real_name ");
            sql.append("FROM courses c JOIN users u ON c.teacher_id = u.id WHERE 1=1 ");
            
            if (searchDTO.getKeyword() != null && !searchDTO.getKeyword().trim().isEmpty()) {
                sql.append("AND c.title LIKE CONCAT('%', #{keyword}, '%') ");
            }
            
            if (searchDTO.getStatus() != null && !searchDTO.getStatus().trim().isEmpty()) {
                sql.append("AND c.status = #{status} ");
            }
            
            if (searchDTO.getCategory() != null && !searchDTO.getCategory().trim().isEmpty()) {
                sql.append("AND c.category = #{category} ");
            }
            
            if (searchDTO.getIsFree() != null) {
                sql.append("AND c.is_free = #{isFree} ");
            }
            
            if (searchDTO.getSchool() != null && !searchDTO.getSchool().trim().isEmpty()) {
                sql.append("AND c.school = #{school} ");
            }
            
            sql.append("ORDER BY c.created_at DESC");
            
            return sql.toString();
        }
    }
}
