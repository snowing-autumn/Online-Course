package com.snowinguniverse.onlinecourse.controller;

import com.snowinguniverse.onlinecourse.common.Result;
import com.snowinguniverse.onlinecourse.dto.WatchRecordUpdateDTO;
import com.snowinguniverse.onlinecourse.entity.LessonWatchRecord;
import com.snowinguniverse.onlinecourse.service.LessonWatchRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/watch-record")
public class LessonWatchRecordController {
    
    @Autowired
    private LessonWatchRecordService lessonWatchRecordService;
    
    /**
     * 更新课时观看时长
     * 根据课时ID和学生ID更新该课时的观看时长
     */
    @PostMapping("/update")
    public Result<String> updateWatchRecord(@RequestBody WatchRecordUpdateDTO updateDTO) {
        try {
            // 参数验证
            if (updateDTO.getLessonId() == null || updateDTO.getStudentId() == null) {
                return Result.error("课时ID和学生ID不能为空");
            }
            if (updateDTO.getWatchDuration() == null || updateDTO.getWatchDuration() < 0) {
                return Result.error("观看时长不能为空且必须大于等于0");
            }
            if (updateDTO.getLastPosition() == null || updateDTO.getLastPosition() < 0) {
                return Result.error("最后观看位置不能为空且必须大于等于0");
            }
            
            lessonWatchRecordService.updateWatchRecord(updateDTO);
            return Result.success("观看记录更新成功");
        } catch (Exception e) {
            return Result.error("更新观看记录失败：" + e.getMessage());
        }
    }
    
    /**
     * 查询学生课程所有课时观看时长
     * 根据学生ID和课程ID，查看该学生该课程所有课时的观看时长
     */
    @GetMapping("/{studentId}/{courseId}")
    public Result<List<LessonWatchRecord>> getStudentCourseWatchRecords(
            @PathVariable Long studentId, 
            @PathVariable Long courseId) {
        try {
            if (studentId == null || courseId == null) {
                return Result.error("学生ID和课程ID不能为空");
            }
            
            List<LessonWatchRecord> records = lessonWatchRecordService.getStudentCourseWatchRecords(studentId, courseId);
            return Result.success(records);
        } catch (Exception e) {
            return Result.error("查询观看记录失败：" + e.getMessage());
        }
    }
}