package com.zhongkao.controller;

import com.zhongkao.dto.ApiResponse;
import com.zhongkao.entity.ParentStudentRelation;
import com.zhongkao.entity.StudentProfile;
import com.zhongkao.entity.User;
import com.zhongkao.repository.StudentProfileRepository;
import com.zhongkao.service.BindService;
import com.zhongkao.service.UserService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * 学生控制器
 */
@Slf4j
@RestController
@RequestMapping("/student")
@RequiredArgsConstructor
public class StudentController {

    private final UserService userService;
    private final BindService bindService;
    private final StudentProfileRepository studentProfileRepository;

    /**
     * 获取学生个人资料
     * GET /api/student/profile
     */
    @GetMapping("/profile")
    public ApiResponse<Map<String, Object>> getProfile() {
        User currentUser = userService.getCurrentUser();
        if (currentUser == null) {
            return ApiResponse.error(401, "未登录");
        }

        if (currentUser.getRole() != User.UserRole.STUDENT) {
            return ApiResponse.error(403, "只有学生可以访问");
        }

        StudentProfile profile = studentProfileRepository.findByUserId(currentUser.getId())
                .orElse(null);

        Map<String, Object> data = new HashMap<>();
        data.put("userId", currentUser.getId());
        data.put("username", currentUser.getUsername());
        data.put("email", currentUser.getEmail());
        
        if (profile != null) {
            data.put("realName", profile.getRealName());
            data.put("studentId", profile.getStudentId());
            data.put("school", profile.getSchool());
            data.put("grade", profile.getGrade());
            data.put("className", profile.getClassName());
            data.put("gender", profile.getGender() != null ? profile.getGender().name() : null);
            data.put("birthDate", profile.getBirthDate());
            data.put("address", profile.getAddress());
            data.put("avatar", profile.getAvatar());
            data.put("learningGoals", profile.getLearningGoals());
        }

        return ApiResponse.success(data);
    }

    /**
     * 更新学生个人资料
     * PUT /api/student/profile
     */
    @PutMapping("/profile")
    public ApiResponse<Void> updateProfile(@RequestBody Map<String, Object> profileData) {
        User currentUser = userService.getCurrentUser();
        if (currentUser == null) {
            return ApiResponse.error(401, "未登录");
        }

        if (currentUser.getRole() != User.UserRole.STUDENT) {
            return ApiResponse.error(403, "只有学生可以访问");
        }

        // TODO: 实现个人资料更新逻辑
        log.info("Update profile for student: {}", currentUser.getUsername());
        return ApiResponse.success("更新成功", null);
    }

    /**
     * 生成绑定码
     * GET /api/student/bind-code
     */
    @GetMapping("/bind-code")
    public ApiResponse<Map<String, Object>> generateBindCode() {
        return bindService.generateBindCode();
    }

    /**
     * 获取绑定的家长列表
     * GET /api/student/parents
     */
    @GetMapping("/parents")
    public ApiResponse<?> getBoundParents() {
        return bindService.getBoundParents();
    }

    /**
     * 获取学习统计
     * GET /api/student/statistics
     */
    @GetMapping("/statistics")
    public ApiResponse<Map<String, Object>> getStatistics() {
        User currentUser = userService.getCurrentUser();
        if (currentUser == null) {
            return ApiResponse.error(401, "未登录");
        }

        // TODO: 实现学习统计逻辑
        Map<String, Object> data = new HashMap<>();
        data.put("totalStudyHours", 0);
        data.put("completedTasks", 0);
        data.put("averageScore", 0.0);

        return ApiResponse.success(data);
    }
}
