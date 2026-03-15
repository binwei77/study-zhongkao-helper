package com.zhongkao.service;

import com.zhongkao.dto.ApiResponse;
import com.zhongkao.entity.ParentStudentRelation;
import com.zhongkao.entity.User;
import com.zhongkao.repository.ParentStudentRelationRepository;
import com.zhongkao.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.*;

/**
 * 绑定服务类
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class BindService {

    private final ParentStudentRelationRepository relationRepository;
    private final UserRepository userRepository;
    private final UserService userService;

    /**
     * 生成绑定码
     */
    public ApiResponse<Map<String, Object>> generateBindCode() {
        User currentUser = userService.getCurrentUser();
        if (currentUser == null) {
            return ApiResponse.error(401, "未登录");
        }

        // 只有学生可以生成绑定码
        if (currentUser.getRole() != User.UserRole.STUDENT) {
            return ApiResponse.error("只有学生可以生成绑定码");
        }

        // 生成6位随机绑定码
        String bindCode = generateRandomCode(6);

        Map<String, Object> data = new HashMap<>();
        data.put("bindCode", bindCode);
        data.put("expireTime", LocalDateTime.now().plusHours(24).toString());

        return ApiResponse.success("绑定码生成成功", data);
    }

    /**
     * 家长绑定学生
     */
    @Transactional
    public ApiResponse<Map<String, Object>> bindStudent(String bindCode, ParentStudentRelation.RelationType relationType) {
        User parent = userService.getCurrentUser();
        if (parent == null) {
            return ApiResponse.error(401, "未登录");
        }

        // 只有家长可以绑定学生
        if (parent.getRole() != User.UserRole.PARENT) {
            return ApiResponse.error("只有家长可以绑定学生");
        }

        // 查找学生（这里简化处理，实际应该通过绑定码查找）
        // 在实际应用中，绑定码应该存储在Redis中，并关联学生ID
        // 这里仅作为示例
        User student = userRepository.findById(1L).orElse(null);
        if (student == null || student.getRole() != User.UserRole.STUDENT) {
            return ApiResponse.error("绑定码无效或已过期");
        }

        // 检查是否已绑定
        Optional<ParentStudentRelation> existingRelation = relationRepository
                .findByParentIdAndStudentId(parent.getId(), student.getId());
        if (existingRelation.isPresent()) {
            return ApiResponse.error("已绑定该学生");
        }

        // 创建绑定关系
        ParentStudentRelation relation = ParentStudentRelation.builder()
                .parent(parent)
                .student(student)
                .relationType(relationType)
                .status(ParentStudentRelation.RelationStatus.ACTIVE)
                .bindCode(bindCode)
                .bindTime(LocalDateTime.now())
                .build();

        relation = relationRepository.save(relation);
        log.info("Parent {} bound to student {}", parent.getUsername(), student.getUsername());

        Map<String, Object> data = new HashMap<>();
        data.put("relationId", relation.getId());
        data.put("studentName", student.getUsername());

        return ApiResponse.success("绑定成功", data);
    }

    /**
     * 获取家长绑定的学生列表
     */
    public ApiResponse<List<Map<String, Object>>> getBoundStudents() {
        User parent = userService.getCurrentUser();
        if (parent == null) {
            return ApiResponse.error(401, "未登录");
        }

        List<ParentStudentRelation> relations = relationRepository.findByParentId(parent.getId());
        List<Map<String, Object>> students = new ArrayList<>();

        for (ParentStudentRelation relation : relations) {
            if (relation.getStatus() == ParentStudentRelation.RelationStatus.ACTIVE) {
                Map<String, Object> studentInfo = new HashMap<>();
                studentInfo.put("relationId", relation.getId());
                studentInfo.put("studentId", relation.getStudent().getId());
                studentInfo.put("studentName", relation.getStudent().getUsername());
                studentInfo.put("relationType", relation.getRelationType().name());
                studentInfo.put("bindTime", relation.getBindTime());
                students.add(studentInfo);
            }
        }

        return ApiResponse.success(students);
    }

    /**
     * 获取学生绑定的家长列表
     */
    public ApiResponse<List<Map<String, Object>>> getBoundParents() {
        User student = userService.getCurrentUser();
        if (student == null) {
            return ApiResponse.error(401, "未登录");
        }

        List<ParentStudentRelation> relations = relationRepository.findByStudentId(student.getId());
        List<Map<String, Object>> parents = new ArrayList<>();

        for (ParentStudentRelation relation : relations) {
            if (relation.getStatus() == ParentStudentRelation.RelationStatus.ACTIVE) {
                Map<String, Object> parentInfo = new HashMap<>();
                parentInfo.put("relationId", relation.getId());
                parentInfo.put("parentId", relation.getParent().getId());
                parentInfo.put("parentName", relation.getParent().getUsername());
                parentInfo.put("relationType", relation.getRelationType().name());
                parentInfo.put("bindTime", relation.getBindTime());
                parents.add(parentInfo);
            }
        }

        return ApiResponse.success(parents);
    }

    /**
     * 解除绑定
     */
    @Transactional
    public ApiResponse<Void> unbind(Long relationId) {
        User currentUser = userService.getCurrentUser();
        if (currentUser == null) {
            return ApiResponse.error(401, "未登录");
        }

        Optional<ParentStudentRelation> relationOpt = relationRepository.findById(relationId);
        if (relationOpt.isEmpty()) {
            return ApiResponse.error("绑定关系不存在");
        }

        ParentStudentRelation relation = relationOpt.get();

        // 验证权限
        if (!relation.getParent().getId().equals(currentUser.getId()) &&
            !relation.getStudent().getId().equals(currentUser.getId())) {
            return ApiResponse.error(403, "无权解除此绑定");
        }

        relation.setStatus(ParentStudentRelation.RelationStatus.DISABLED);
        relationRepository.save(relation);

        log.info("Unbound relation {}", relationId);
        return ApiResponse.success("解除绑定成功", null);
    }

    /**
     * 生成随机绑定码
     */
    private String generateRandomCode(int length) {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        StringBuilder code = new StringBuilder();
        Random random = new Random();
        for (int i = 0; i < length; i++) {
            code.append(chars.charAt(random.nextInt(chars.length())));
        }
        return code.toString();
    }
}
