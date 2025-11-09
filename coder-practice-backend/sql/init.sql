-- =============================================
-- 技术练兵场 - 数据库初始化脚本
-- Database: coder_practice
-- =============================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS `coder_practice` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE `coder_practice`;

-- =============================================
-- 1. 用户表 (user)
-- =============================================
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    `username` VARCHAR(50) NOT NULL COMMENT '用户名',
    `nickname` VARCHAR(50) NULL COMMENT '昵称（将军名号）',
    `password` VARCHAR(255) NOT NULL COMMENT '密码（加密）',
    `email` VARCHAR(100) NULL COMMENT '邮箱',
    `avatar_url` VARCHAR(255) NULL COMMENT '头像URL',
    `total_score` INT DEFAULT 0 COMMENT '总俸禄（积分）',
    `rank_level` VARCHAR(20) DEFAULT '新兵' COMMENT '军衔等级',
    `completed_challenges` INT DEFAULT 0 COMMENT '完成的挑战数',
    `status` TINYINT DEFAULT 1 COMMENT '状态（1:正常 0:禁用）',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`),
    KEY `idx_total_score` (`total_score` DESC),
    KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 插入测试用户
INSERT INTO `user` (`username`, `nickname`, `password`, `email`, `total_score`, `rank_level`, `completed_challenges`) VALUES
('baisikele', '百世可乐', '$2a$10$N.zmdr9k7uOCQb94VlNqPuSrKM4ptg3aZ.7dxgGDU1T4c8kzLPb6a', 'baishi@example.com', 15000, '天下豪杰', 15),
('newsd', 'newsd', '$2a$10$N.zmdr9k7uOCQb94VlNqPuSrKM4ptg3aZ.7dxgGDU1T4c8kzLPb6a', 'newsd@example.com', 13000, '天下豪杰', 13),
('Hugo', 'Hugo', '$2a$10$N.zmdr9k7uOCQb94VlNqPuSrKM4ptg3aZ.7dxgGDU1T4c8kzLPb6a', 'hugo@example.com', 11000, '江湖豪杰', 11),
('Carmela', 'Carmela', '$2a$10$N.zmdr9k7uOCQb94VlNqPuSrKM4ptg3aZ.7dxgGDU1T4c8kzLPb6a', 'carmela@example.com', 11000, '江湖豪杰', 11);

-- =============================================
-- 2. 挑战题目表 (challenge)
-- =============================================
DROP TABLE IF EXISTS `challenge`;
CREATE TABLE `challenge` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '挑战ID',
    `title` VARCHAR(200) NOT NULL COMMENT '挑战标题',
    `description` TEXT COMMENT '挑战描述',
    `content` LONGTEXT COMMENT '挑战内容（题目详情）',
    `difficulty` VARCHAR(20) DEFAULT '中级' COMMENT '难度（初级/中级/高级/终极）',
    `category` VARCHAR(50) DEFAULT 'Java后端开发' COMMENT '技术分类',
    `reward` INT DEFAULT 10000 COMMENT '奖励俸禄',
    `pass_rate` DECIMAL(5,2) DEFAULT 0.00 COMMENT '通过率',
    `total_attempts` INT DEFAULT 0 COMMENT '总尝试次数',
    `total_passed` INT DEFAULT 0 COMMENT '总通过次数',
    `test_cases` JSON COMMENT '测试用例（JSON格式）',
    `hints` TEXT COMMENT '提示',
    `tags` VARCHAR(255) COMMENT '标签（逗号分隔）',
    `is_ai_generated` TINYINT DEFAULT 0 COMMENT '是否AI生成（0:否 1:是）',
    `status` TINYINT DEFAULT 1 COMMENT '状态（1:启用 0:禁用）',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_difficulty` (`difficulty`),
    KEY `idx_category` (`category`),
    KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='挑战题目表';

-- 插入测试题目
INSERT INTO `challenge` (`title`, `description`, `difficulty`, `category`, `reward`) VALUES
('企业级Spring Boot电商平台后端架构设计', '某传统零售企业计划数字化转型，需要构建一个电商平台的后端服务系统。系统需要支持商品管理、订单处理、用户管理、支付接口等核心功能模块。要求采用Spring Boot...', '中级', '后端开发', 10000),
('电商平台订单服务模块设计', '某电商平台需要开发一个订单服务模块，用于处理用户的下单、支付、订单查询等核心心业务流程。该模块需要具备高并发处理能力，支持事务一致性，同时要能与其他服务如库存服务...', '中级', 'Java后端开发', 10000),
('电商平台订单服务架构设计', '某电商公司需要开发一个订单服务模块，要求使用Java技术栈，支持高并发下单、订单状态管理、支付回调处理等功能。系统需要具备良好的扩展性，能够支持未来业务增长，同...', '中级', 'Java后端开发', 10000),
('电商平台订单服务API设计与实现', '某电商公司需要开发一个订单服务模块，要求支持用户下单、订单查询、订单状态更新等核心心功能。系统需要提供RESTful API接口，支持高并发访问，保证数据一致性，...', '中级', '后端开发', 10000),
('电商平台订单服务模块设计', '某电商公司需要开发一个订单服务模块，要求使用Java技术栈，支持高并发下单请求、订单状态管理、支付回调处理等功能。系统需要与用户服务、商品服务、支付服务等多个微...', '中级', 'Java后端开发', 10000),
('电商平台订单服务API设计与实现', '某电商平台需要开发订单服务模块，要求提供完整的订单生命周期管理API，包括订单创建、支付、发货、退款等核心心功能。系统需要支持高并发访问，保证数据一致性，具备良好...', '初级+', '后端开发', 9200);

-- =============================================
-- 3. 用户挑战记录表 (user_challenge)
-- =============================================
DROP TABLE IF EXISTS `user_challenge`;
CREATE TABLE `user_challenge` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '记录ID',
    `user_id` BIGINT NOT NULL COMMENT '用户ID',
    `challenge_id` BIGINT NOT NULL COMMENT '挑战ID',
    `status` VARCHAR(20) DEFAULT 'in_progress' COMMENT '状态（in_progress:进行中 passed:通过 failed:失败）',
    `code_submission` LONGTEXT COMMENT '提交的代码',
    `test_result` JSON COMMENT '测试结果',
    `score` INT DEFAULT 0 COMMENT '得分',
    `attempts` INT DEFAULT 1 COMMENT '尝试次数',
    `time_spent` INT DEFAULT 0 COMMENT '花费时间（秒）',
    `start_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '开始时间',
    `finish_time` DATETIME NULL COMMENT '完成时间',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_challenge_id` (`challenge_id`),
    KEY `idx_status` (`status`),
    KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户挑战记录表';

-- =============================================
-- 4. 用户学习历史表 (learning_history)
-- =============================================
DROP TABLE IF EXISTS `learning_history`;
CREATE TABLE `learning_history` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '记录ID',
    `user_id` BIGINT NOT NULL COMMENT '用户ID',
    `action_type` VARCHAR(50) NOT NULL COMMENT '行为类型（login:登录 start_challenge:开始挑战 complete_challenge:完成挑战）',
    `challenge_id` BIGINT NULL COMMENT '相关挑战ID',
    `score_change` INT DEFAULT 0 COMMENT '积分变化',
    `description` VARCHAR(255) COMMENT '描述',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_action_type` (`action_type`),
    KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户学习历史表';

-- =============================================
-- 5. 排行榜缓存表 (leaderboard)
-- =============================================
DROP TABLE IF EXISTS `leaderboard`;
CREATE TABLE `leaderboard` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `user_id` BIGINT NOT NULL COMMENT '用户ID',
    `username` VARCHAR(50) NOT NULL COMMENT '用户名',
    `nickname` VARCHAR(50) NULL COMMENT '昵称',
    `avatar_url` VARCHAR(255) NULL COMMENT '头像URL',
    `total_score` INT DEFAULT 0 COMMENT '总积分',
    `rank_level` VARCHAR(20) COMMENT '军衔',
    `rank_position` INT DEFAULT 0 COMMENT '排名',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_id` (`user_id`),
    KEY `idx_rank_position` (`rank_position`),
    KEY `idx_total_score` (`total_score` DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='排行榜缓存表';

-- 初始化排行榜数据
INSERT INTO `leaderboard` (`user_id`, `username`, `nickname`, `total_score`, `rank_level`, `rank_position`)
SELECT `id`, `username`, `nickname`, `total_score`, `rank_level`, 
       ROW_NUMBER() OVER (ORDER BY `total_score` DESC) as rank_position
FROM `user`
WHERE `status` = 1
ORDER BY `total_score` DESC;

-- =============================================
-- 6. AI出题记录表 (ai_question_log)
-- =============================================
DROP TABLE IF EXISTS `ai_question_log`;
CREATE TABLE `ai_question_log` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'ID',
    `user_id` BIGINT NULL COMMENT '请求用户ID',
    `prompt` TEXT COMMENT 'AI提示词',
    `response` LONGTEXT COMMENT 'AI响应内容',
    `challenge_id` BIGINT NULL COMMENT '生成的挑战ID',
    `status` VARCHAR(20) DEFAULT 'success' COMMENT '状态（success:成功 failed:失败）',
    `error_message` TEXT COMMENT '错误信息',
    `model_name` VARCHAR(50) COMMENT '模型名称',
    `tokens_used` INT DEFAULT 0 COMMENT '使用的token数',
    `time_cost` INT DEFAULT 0 COMMENT '耗时（毫秒）',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI出题记录表';

-- =============================================
-- 索引优化和视图
-- =============================================

-- 创建用户积分排行视图
CREATE OR REPLACE VIEW `v_user_ranking` AS
SELECT 
    u.`id`,
    u.`username`,
    u.`nickname`,
    u.`avatar_url`,
    u.`total_score`,
    u.`rank_level`,
    u.`completed_challenges`,
    ROW_NUMBER() OVER (ORDER BY u.`total_score` DESC, u.`completed_challenges` DESC, u.`create_time` ASC) as `rank`
FROM `user` u
WHERE u.`status` = 1
ORDER BY `rank`;

-- =============================================
-- 存储过程：更新排行榜
-- =============================================
DELIMITER $$

DROP PROCEDURE IF EXISTS `update_leaderboard`$$
CREATE PROCEDURE `update_leaderboard`()
BEGIN
    TRUNCATE TABLE `leaderboard`;
    
    INSERT INTO `leaderboard` (`user_id`, `username`, `nickname`, `avatar_url`, `total_score`, `rank_level`, `rank_position`)
    SELECT 
        `id`,
        `username`,
        `nickname`,
        `avatar_url`,
        `total_score`,
        `rank_level`,
        ROW_NUMBER() OVER (ORDER BY `total_score` DESC, `completed_challenges` DESC, `create_time` ASC)
    FROM `user`
    WHERE `status` = 1
    ORDER BY `total_score` DESC
    LIMIT 100;
END$$

DELIMITER ;

-- =============================================
-- 初始化完成
-- =============================================
SELECT '数据库初始化完成！' AS message;
