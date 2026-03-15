package com.zhongkao.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;

import java.time.LocalDateTime;

/**
 * 家长学生关联实体类
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "parent_student_relations", 
       uniqueConstraints = @UniqueConstraint(columnNames = {"parent_id", "student_id"}))
public class ParentStudentRelation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "parent_id", nullable = false)
    private User parent;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "student_id", nullable = false)
    private User student;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private RelationType relationType;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private RelationStatus status;

    @Column(length = 100)
    private String bindCode;

    private LocalDateTime bindTime;

    @CreationTimestamp
    @Column(nullable = false, updatable = false)
    private LocalDateTime createdAt;

    /**
     * 关系类型枚举
     */
    public enum RelationType {
        FATHER,     // 父亲
        MOTHER,     // 母亲
        GRANDFATHER,// 祖父
        GRANDMOTHER,// 祖母
        OTHER       // 其他
    }

    /**
     * 关系状态枚举
     */
    public enum RelationStatus {
        PENDING,    // 待确认
        ACTIVE,     // 已激活
        REJECTED,   // 已拒绝
        DISABLED    // 已禁用
    }
}
