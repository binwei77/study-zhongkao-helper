package com.zhongkao.repository;

import com.zhongkao.entity.ParentStudentRelation;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * 家长学生关联Repository
 */
@Repository
public interface ParentStudentRelationRepository extends JpaRepository<ParentStudentRelation, Long> {

    /**
     * 根据家长ID查找所有关联
     */
    List<ParentStudentRelation> findByParentId(Long parentId);

    /**
     * 根据学生ID查找所有关联
     */
    List<ParentStudentRelation> findByStudentId(Long studentId);

    /**
     * 根据家长ID和学生ID查找关联
     */
    Optional<ParentStudentRelation> findByParentIdAndStudentId(Long parentId, Long studentId);

    /**
     * 根据绑定码查找关联
     */
    Optional<ParentStudentRelation> findByBindCode(String bindCode);
}
