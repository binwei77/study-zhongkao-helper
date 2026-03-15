-- ========================================
-- 北京中考学习辅助系统 - 数据库建表脚本
-- ========================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS zhongkao_helper 
DEFAULT CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE zhongkao_helper;

-- ========================================
-- 1. 用户表 (user)
-- ========================================
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL COMMENT '用户名',
  `password` VARCHAR(255) NOT NULL COMMENT '密码（加密）',
  `role` VARCHAR(20) NOT NULL COMMENT '角色：STUDENT-学生，PARENT-家长',
  `real_name` VARCHAR(50) NOT NULL COMMENT '真实姓名',
  `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号',
  `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
  `avatar` VARCHAR(255) DEFAULT NULL COMMENT '头像URL',
  `status` TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `last_login_time` DATETIME DEFAULT NULL COMMENT '最后登录时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  UNIQUE KEY `uk_phone` (`phone`),
  KEY `idx_role` (`role`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- ========================================
-- 2. 学生档案表 (student_profile)
-- ========================================
DROP TABLE IF EXISTS `student_profile`;
CREATE TABLE `student_profile` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '档案ID',
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `grade` VARCHAR(20) DEFAULT NULL COMMENT '年级',
  `school` VARCHAR(100) DEFAULT NULL COMMENT '学校',
  `target_school` VARCHAR(100) DEFAULT NULL COMMENT '目标学校',
  `subjects` VARCHAR(255) DEFAULT NULL COMMENT '学习科目（逗号分隔）',
  `total_score` DECIMAL(5,2) DEFAULT 0.00 COMMENT '总分',
  `class_rank` INT DEFAULT NULL COMMENT '班级排名',
  `grade_rank` INT DEFAULT NULL COMMENT '年级排名',
  `remark` TEXT DEFAULT NULL COMMENT '备注',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_id` (`user_id`),
  CONSTRAINT `fk_student_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学生档案表';

-- ========================================
-- 3. 家长学生关联表 (parent_student_relation)
-- ========================================
DROP TABLE IF EXISTS `parent_student_relation`;
CREATE TABLE `parent_student_relation` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '关联ID',
  `parent_id` BIGINT NOT NULL COMMENT '家长用户ID',
  `student_id` BIGINT NOT NULL COMMENT '学生用户ID',
  `relation` VARCHAR(20) NOT NULL COMMENT '关系：父亲、母亲、其他',
  `status` TINYINT DEFAULT 1 COMMENT '状态：0-已解除，1-正常',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_parent_student` (`parent_id`, `student_id`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_student_id` (`student_id`),
  CONSTRAINT `fk_relation_parent` FOREIGN KEY (`parent_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_relation_student` FOREIGN KEY (`student_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='家长学生关联表';

-- ========================================
-- 4. 试卷表 (paper)
-- ========================================
DROP TABLE IF EXISTS `paper`;
CREATE TABLE `paper` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '试卷ID',
  `name` VARCHAR(200) NOT NULL COMMENT '试卷名称',
  `subject` VARCHAR(50) NOT NULL COMMENT '科目',
  `year` INT DEFAULT NULL COMMENT '年份',
  `type` VARCHAR(20) NOT NULL COMMENT '类型：REAL-真题，MOCK-模拟题',
  `total_score` DECIMAL(5,2) NOT NULL COMMENT '总分',
  `duration` INT NOT NULL COMMENT '考试时长（分钟）',
  `question_count` INT NOT NULL DEFAULT 0 COMMENT '题目数量',
  `difficulty` VARCHAR(20) DEFAULT 'MEDIUM' COMMENT '难度：EASY-简单，MEDIUM-中等，HARD-困难',
  `source` VARCHAR(100) DEFAULT NULL COMMENT '来源',
  `description` TEXT DEFAULT NULL COMMENT '试卷说明',
  `status` TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_subject` (`subject`),
  KEY `idx_year` (`year`),
  KEY `idx_type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='试卷表';

-- ========================================
-- 5. 题目表 (question)
-- ========================================
DROP TABLE IF EXISTS `question`;
CREATE TABLE `question` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '题目ID',
  `paper_id` BIGINT DEFAULT NULL COMMENT '试卷ID（独立题目可为空）',
  `number` INT DEFAULT NULL COMMENT '题号',
  `type` VARCHAR(20) NOT NULL COMMENT '题型：CHOICE-选择题，FILL-填空题，ANSWER-解答题',
  `content` TEXT NOT NULL COMMENT '题目内容',
  `options` TEXT DEFAULT NULL COMMENT '选项（JSON格式）',
  `answer` TEXT NOT NULL COMMENT '答案',
  `analysis` TEXT DEFAULT NULL COMMENT '解析',
  `score` DECIMAL(5,2) NOT NULL COMMENT '分值',
  `difficulty` VARCHAR(20) DEFAULT 'MEDIUM' COMMENT '难度：EASY-简单，MEDIUM-中等，HARD-困难',
  `subject` VARCHAR(50) NOT NULL COMMENT '科目',
  `knowledge_points` VARCHAR(255) DEFAULT NULL COMMENT '知识点（逗号分隔）',
  `image_url` VARCHAR(255) DEFAULT NULL COMMENT '题目图片URL',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_paper_id` (`paper_id`),
  KEY `idx_subject` (`subject`),
  KEY `idx_type` (`type`),
  KEY `idx_difficulty` (`difficulty`),
  CONSTRAINT `fk_question_paper` FOREIGN KEY (`paper_id`) REFERENCES `paper` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='题目表';

-- ========================================
-- 6. 知识点表 (knowledge_point)
-- ========================================
DROP TABLE IF EXISTS `knowledge_point`;
CREATE TABLE `knowledge_point` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '知识点ID',
  `parent_id` BIGINT DEFAULT NULL COMMENT '父知识点ID',
  `subject` VARCHAR(50) NOT NULL COMMENT '科目',
  `name` VARCHAR(100) NOT NULL COMMENT '知识点名称',
  `code` VARCHAR(50) DEFAULT NULL COMMENT '知识点编码',
  `description` TEXT DEFAULT NULL COMMENT '知识点描述',
  `grade` VARCHAR(20) DEFAULT NULL COMMENT '适用年级',
  `difficulty` VARCHAR(20) DEFAULT 'MEDIUM' COMMENT '难度：EASY-简单，MEDIUM-中等，HARD-困难',
  `sort_order` INT DEFAULT 0 COMMENT '排序',
  `status` TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_subject` (`subject`),
  KEY `idx_grade` (`grade`),
  CONSTRAINT `fk_knowledge_parent` FOREIGN KEY (`parent_id`) REFERENCES `knowledge_point` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='知识点表';

-- ========================================
-- 7. 练习记录表 (practice_record)
-- ========================================
DROP TABLE IF EXISTS `practice_record`;
CREATE TABLE `practice_record` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `student_id` BIGINT NOT NULL COMMENT '学生ID',
  `paper_id` BIGINT DEFAULT NULL COMMENT '试卷ID',
  `paper_name` VARCHAR(200) DEFAULT NULL COMMENT '试卷名称',
  `subject` VARCHAR(50) NOT NULL COMMENT '科目',
  `total_questions` INT NOT NULL DEFAULT 0 COMMENT '总题数',
  `correct_count` INT NOT NULL DEFAULT 0 COMMENT '正确数',
  `wrong_count` INT NOT NULL DEFAULT 0 COMMENT '错误数',
  `score` DECIMAL(5,2) DEFAULT 0.00 COMMENT '得分',
  `total_score` DECIMAL(5,2) DEFAULT 0.00 COMMENT '总分',
  `duration` INT DEFAULT 0 COMMENT '用时（秒）',
  `start_time` DATETIME NOT NULL COMMENT '开始时间',
  `end_time` DATETIME DEFAULT NULL COMMENT '结束时间',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_paper_id` (`paper_id`),
  KEY `idx_subject` (`subject`),
  KEY `idx_start_time` (`start_time`),
  CONSTRAINT `fk_practice_student` FOREIGN KEY (`student_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_practice_paper` FOREIGN KEY (`paper_id`) REFERENCES `paper` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='练习记录表';

-- ========================================
-- 8. 错题表 (wrong_question)
-- ========================================
DROP TABLE IF EXISTS `wrong_question`;
CREATE TABLE `wrong_question` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '错题ID',
  `student_id` BIGINT NOT NULL COMMENT '学生ID',
  `question_id` BIGINT NOT NULL COMMENT '题目ID',
  `practice_record_id` BIGINT DEFAULT NULL COMMENT '练习记录ID',
  `wrong_answer` TEXT DEFAULT NULL COMMENT '错误答案',
  `wrong_reason` VARCHAR(255) DEFAULT NULL COMMENT '错误原因',
  `wrong_count` INT NOT NULL DEFAULT 1 COMMENT '错误次数',
  `status` VARCHAR(20) NOT NULL DEFAULT 'UNSOLVED' COMMENT '状态：UNSOLVED-未解决，SOLVING-解决中，SOLVED-已解决',
  `last_wrong_time` DATETIME NOT NULL COMMENT '最近错误时间',
  `solve_time` DATETIME DEFAULT NULL COMMENT '解决时间',
  `remark` TEXT DEFAULT NULL COMMENT '备注',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_student_question` (`student_id`, `question_id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_question_id` (`question_id`),
  KEY `idx_status` (`status`),
  KEY `idx_last_wrong_time` (`last_wrong_time`),
  CONSTRAINT `fk_wrong_student` FOREIGN KEY (`student_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_wrong_question` FOREIGN KEY (`question_id`) REFERENCES `question` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_wrong_practice` FOREIGN KEY (`practice_record_id`) REFERENCES `practice_record` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='错题表';

-- ========================================
-- 9. 公式库表 (formula_library)
-- ========================================
DROP TABLE IF EXISTS `formula_library`;
CREATE TABLE `formula_library` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '公式ID',
  `subject` VARCHAR(50) NOT NULL COMMENT '科目',
  `name` VARCHAR(100) NOT NULL COMMENT '公式名称',
  `formula` VARCHAR(500) NOT NULL COMMENT '公式表达式',
  `description` TEXT DEFAULT NULL COMMENT '公式说明',
  `example` TEXT DEFAULT NULL COMMENT '应用示例',
  `variables` TEXT DEFAULT NULL COMMENT '变量说明（JSON格式）',
  `knowledge_points` VARCHAR(255) DEFAULT NULL COMMENT '关联知识点（逗号分隔）',
  `sort_order` INT DEFAULT 0 COMMENT '排序',
  `status` TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_subject` (`subject`),
  KEY `idx_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公式库表';

-- ========================================
-- 10. 提醒表 (reminder)
-- ========================================
DROP TABLE IF EXISTS `reminder`;
CREATE TABLE `reminder` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '提醒ID',
  `parent_id` BIGINT NOT NULL COMMENT '家长ID',
  `student_id` BIGINT NOT NULL COMMENT '学生ID',
  `type` VARCHAR(20) NOT NULL COMMENT '类型：HOMEWORK-作业，REVIEW-复习，EXAM-考试，OTHER-其他',
  `title` VARCHAR(200) NOT NULL COMMENT '标题',
  `content` TEXT DEFAULT NULL COMMENT '内容',
  `reminder_time` DATETIME NOT NULL COMMENT '提醒时间',
  `status` VARCHAR(20) NOT NULL DEFAULT 'PENDING' COMMENT '状态：PENDING-待处理，COMPLETED-已完成，CANCELLED-已取消',
  `complete_time` DATETIME DEFAULT NULL COMMENT '完成时间',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_student_id` (`student_id`),
  KEY `idx_type` (`type`),
  KEY `idx_status` (`status`),
  KEY `idx_reminder_time` (`reminder_time`),
  CONSTRAINT `fk_reminder_parent` FOREIGN KEY (`parent_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_reminder_student` FOREIGN KEY (`student_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='提醒表';

-- ========================================
-- 索引优化
-- ========================================
-- 为常用查询添加组合索引
CREATE INDEX `idx_student_subject_time` ON `practice_record` (`student_id`, `subject`, `start_time`);
CREATE INDEX `idx_wrong_student_status` ON `wrong_question` (`student_id`, `status`, `last_wrong_time`);
