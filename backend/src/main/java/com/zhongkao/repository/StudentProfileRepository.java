package com.zhongkao.repository;

import com.zhongkao.entity.StudentProfile;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * 学生档案Repository
 */
@Repository
public interface StudentProfileRepository extends JpaRepository<StudentProfile, Long> {

    /**
     * 根据用户ID查找学生档案
     */
    Optional<StudentProfile> findByUserId(Long userId);

    /**
     * 根据学号查找学生档案
     */
    Optional<StudentProfile> findByStudentId(String studentId);

    /**
     * 检查学号是否存在
     */
    Boolean existsByStudentId(String studentId);
}
