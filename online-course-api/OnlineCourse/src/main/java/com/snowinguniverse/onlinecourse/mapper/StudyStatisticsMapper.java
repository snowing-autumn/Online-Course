package com.snowinguniverse.onlinecourse.mapper;

import com.snowinguniverse.onlinecourse.entity.StudyStatistics;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 学习统计Mapper接口
 */
@Mapper
public interface StudyStatisticsMapper {
    
    /**
     * 查询个人学习日志
     */
    @Select("SELECT * FROM study_statistics WHERE user_id = #{userId} ORDER BY date DESC")
    List<StudyStatistics> findByUserId(Long userId);
}
