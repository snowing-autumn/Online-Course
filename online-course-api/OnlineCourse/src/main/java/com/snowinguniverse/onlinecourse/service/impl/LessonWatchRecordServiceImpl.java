package com.snowinguniverse.onlinecourse.service.impl;

import com.snowinguniverse.onlinecourse.dto.WatchRecordUpdateDTO;
import com.snowinguniverse.onlinecourse.entity.LessonWatchRecord;
import com.snowinguniverse.onlinecourse.mapper.LessonWatchRecordMapper;
import com.snowinguniverse.onlinecourse.service.LessonWatchRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 课时观看记录服务实现类
 */
@Service
public class LessonWatchRecordServiceImpl implements LessonWatchRecordService {
    
    @Autowired
    private LessonWatchRecordMapper lessonWatchRecordMapper;
    
    @Override
    public void updateWatchRecord(WatchRecordUpdateDTO updateDTO) {
        // 查询现有记录
        LessonWatchRecord existingRecord = lessonWatchRecordMapper.findByLessonIdAndStudentId(
                updateDTO.getLessonId(), updateDTO.getStudentId());
        
        // 获取课时总时长
        Integer totalDuration = lessonWatchRecordMapper.getLessonDuration(updateDTO.getLessonId());
        if (totalDuration == null) {
            totalDuration = 0;
        }
        
        if (existingRecord == null) {
            // 创建新记录
            LessonWatchRecord newRecord = new LessonWatchRecord();
            newRecord.setLessonId(updateDTO.getLessonId());
            newRecord.setStudentId(updateDTO.getStudentId());
            newRecord.setWatchDuration(updateDTO.getWatchDuration());
            newRecord.setTotalDuration(totalDuration);
            newRecord.setLastPosition(updateDTO.getLastPosition());
            
            // 计算观看进度
            BigDecimal progress = BigDecimal.ZERO;
            if (totalDuration > 0) {
                progress = BigDecimal.valueOf(updateDTO.getWatchDuration())
                        .divide(BigDecimal.valueOf(totalDuration), 4, RoundingMode.HALF_UP)
                        .multiply(BigDecimal.valueOf(100));
            }
            newRecord.setWatchProgress(progress);
            
            // 判断是否完成观看（观看进度>=95%认为完成）
            newRecord.setIsCompleted(progress.compareTo(BigDecimal.valueOf(95)) >= 0);
            
            LocalDateTime now = LocalDateTime.now();
            newRecord.setFirstWatchAt(now);
            newRecord.setLastWatchAt(now);
            
            lessonWatchRecordMapper.insert(newRecord);
        } else {
            // 更新现有记录
            existingRecord.setWatchDuration(Math.max(existingRecord.getWatchDuration(), updateDTO.getWatchDuration()));
            existingRecord.setLastPosition(updateDTO.getLastPosition());
            
            // 重新计算观看进度
            BigDecimal progress = BigDecimal.ZERO;
            if (totalDuration > 0) {
                progress = BigDecimal.valueOf(existingRecord.getWatchDuration())
                        .divide(BigDecimal.valueOf(totalDuration), 4, RoundingMode.HALF_UP)
                        .multiply(BigDecimal.valueOf(100));
            }
            existingRecord.setWatchProgress(progress);
            
            // 判断是否完成观看
            existingRecord.setIsCompleted(progress.compareTo(BigDecimal.valueOf(95)) >= 0);
            existingRecord.setLastWatchAt(LocalDateTime.now());
            
            lessonWatchRecordMapper.updateByLessonIdAndStudentId(existingRecord);
        }
    }
    
    @Override
    public List<LessonWatchRecord> getStudentCourseWatchRecords(Long studentId, Long courseId) {
        return lessonWatchRecordMapper.findByStudentIdAndCourseId(studentId, courseId);
    }
}