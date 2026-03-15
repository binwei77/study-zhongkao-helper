package com.zhongkao.controller;

import com.zhongkao.dto.ApiResponse;
import com.zhongkao.entity.ParentStudentRelation;
import com.zhongkao.entity.User;
import com.zhongkao.service.BindService;
import com.zhongkao.service.UserService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * 家长控制器
 */
@Slf4j
@RestController
@RequestMapping("/parent")
@RequiredArgsConstructor
public class ParentController {

    private final UserService userService;
    private final BindService bindService;

    /**
     * 绑定学生
     * POST /api/parent/bind
     */
    @PostMapping("/bind")
    public ApiResponse<Map<String, Object>> bindStudent(@RequestBody Map<String, Object> request) {
        String bindCode = (String) request.get("bindCode");
        String relationTypeStr = (String) request.get("relationType");
        
        if (bindCode == null || bindCode.isEmpty()) {
            return ApiResponse.error("绑定码不能为空");
        }

        ParentStudentRelation.RelationType relationType;
        try {
            relationType = ParentStudentRelation.RelationType.valueOf(relationTypeStr);
        } catch (Exception e) {
            relationType = ParentStudentRelation.RelationType.OTHER;
        }

        return bindService.bindStudent(bindCode, relationType);
    }

    /**
     * 获取绑定的学生列表
     * GET /api/parent/students
     */
    @GetMapping("/students")
    public ApiResponse<List<Map<String, Object>>> getBoundStudents() {
        return bindService.getBoundStudents();
    }

    /**
     * 解除绑定
     * DELETE /api/parent/unbind/{relationId}
     */
    @DeleteMapping("/unbind/{relationId}")
    public ApiResponse<Void> unbind(@PathVariable Long relationId) {
        return bindService.unbind(relationId);
    }

    /**
     * 获取学生学习报告
     * GET /api/parent/student/{studentId}/report
     */
    @GetMapping("/student/{studentId}/report")
    public ApiResponse<Map<String, Object>> getStudentReport(@PathVariable Long studentId) {
        User currentUser = userService.getCurrentUser();
        if (currentUser == null) {
            return ApiResponse.error(401, "未登录");
        }

        // TODO: 验证家长是否有权限查看该学生报告
        // TODO: 实现学习报告逻辑
        
        Map<String, Object> data = Map.of(
                "studentId", studentId,
                "totalStudyHours", 0,
                "completedTasks", 0,
                "averageScore", 0.0,
                "subjects", List.of()
        );

        return ApiResponse.success(data);
    }

    /**
     * 获取家长首页数据
     * GET /api/parent/dashboard
     */
    @GetMapping("/dashboard")
    public ApiResponse<Map<String, Object>> getDashboard() {
        User currentUser = userService.getCurrentUser();
        if (currentUser == null) {
            return ApiResponse.error(401, "未登录");
        }

        // 获取绑定的学生数量
        ApiResponse<List<Map<String, Object>>> studentsResponse = bindService.getBoundStudents();
        int studentCount = studentsResponse.getData() != null ? studentsResponse.getData().size() : 0;

        Map<String, Object> data = Map.of(
                "parentName", currentUser.getUsername(),
                "boundStudents", studentCount,
                "recentActivities", List.of()
        );

        return ApiResponse.success(data);
    }
}
