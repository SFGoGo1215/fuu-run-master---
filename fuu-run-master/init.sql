-- 校园跑腿系统数据库初始化脚本
-- 版本: 1.0
-- 日期: 2025-12-27

-- 设置字符集
SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;
SET collation_connection = utf8mb4_unicode_ci;

-- 创建数据库
CREATE DATABASE IF NOT EXISTS fuudb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 使用数据库
USE fuudb;

-- 全局用户表
CREATE TABLE IF NOT EXISTS `user` (
  `uid` bigint NOT NULL AUTO_INCREMENT COMMENT '全局uid',
  `device_type` int DEFAULT NULL COMMENT '0 pc 1 小程序',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `login_time` datetime DEFAULT NULL COMMENT '上次登录时间',
  `login_ip` varchar(50) DEFAULT NULL COMMENT '登录ip',
  `login_region` varchar(100) DEFAULT NULL COMMENT '登录地址',
  `user_type` int DEFAULT NULL COMMENT '用户类型 0 超级管理员 1 校区管理员 2 普通管理员 3 普通用户 4 跑腿用户',
  `create_id` bigint DEFAULT NULL COMMENT '创建人',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_id` bigint DEFAULT NULL COMMENT '更新人',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='全局用户表';

-- PC用户表
CREATE TABLE IF NOT EXISTS `user_pc` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uid` bigint DEFAULT NULL COMMENT '关联全局用户表uid',
  `username` varchar(50) DEFAULT NULL COMMENT '用户名',
  `password` varchar(100) DEFAULT NULL COMMENT '密码',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `name` varchar(50) DEFAULT NULL COMMENT '真实姓名',
  `student_card_url` varchar(255) DEFAULT NULL COMMENT '学生证',
  `id_card_url` varchar(255) DEFAULT NULL COMMENT '身份证',
  `sex` int DEFAULT NULL COMMENT '0 女 1 男',
  `status` int DEFAULT NULL COMMENT '0 禁用 1 启用',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像',
  `email_enable` int DEFAULT NULL COMMENT '0 禁用 1 启用',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  UNIQUE KEY `uk_phone` (`phone`),
  KEY `idx_uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='平台管理员表';

-- 微信用户表
CREATE TABLE IF NOT EXISTS `user_wx` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uid` bigint DEFAULT NULL COMMENT '关联全局用户表uid',
  `openid` varchar(100) DEFAULT NULL COMMENT '小程序唯一id',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像',
  `nickname` varchar(100) DEFAULT NULL COMMENT '昵称',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机',
  `points` int DEFAULT NULL COMMENT '积分',
  `is_runner` int DEFAULT NULL COMMENT '是否跑腿 0 否 1 是',
  `can_order` int DEFAULT NULL COMMENT '是否可以下单 0 否 1 是',
  `can_take` int DEFAULT NULL COMMENT '是否可以接单 0 否 1 是',
  `school_id` bigint DEFAULT NULL COMMENT '跑腿绑定学校id',
  `realname` varchar(50) DEFAULT NULL COMMENT '跑腿真实姓名',
  `gender` int DEFAULT NULL COMMENT '跑腿性别',
  `credit_score` int DEFAULT NULL COMMENT '信用分',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_openid` (`openid`),
  UNIQUE KEY `uk_phone` (`phone`),
  KEY `idx_uid` (`uid`),
  KEY `idx_school_id` (`school_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='小程序普通用户表';

-- 用户账户表
CREATE TABLE IF NOT EXISTS `wallet` (
  `uid` bigint NOT NULL COMMENT '关联全局用户表uid',
  `withdrawn` decimal(10,2) DEFAULT NULL COMMENT '当前余额',
  `balance` decimal(10,2) DEFAULT NULL COMMENT '已提现',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户账户表';

-- 学校表
CREATE TABLE IF NOT EXISTS `school` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `belong_uid` bigint DEFAULT NULL COMMENT '属于谁管理',
  `adcode` varchar(20) DEFAULT NULL COMMENT '城市编码表',
  `name` varchar(100) DEFAULT NULL COMMENT '学校名称',
  `logo` varchar(255) DEFAULT NULL COMMENT '学校logo',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `status` int DEFAULT NULL COMMENT '状态 0 禁用 1 启用',
  `profit_plat` int DEFAULT NULL COMMENT '平台收益占比',
  `profit_agent` int DEFAULT NULL COMMENT '代理收益占比',
  `profit_runner` int DEFAULT NULL COMMENT '跑腿收益占比',
  `floor_price` decimal(10,2) DEFAULT NULL COMMENT '底价',
  PRIMARY KEY (`id`),
  KEY `idx_belong_uid` (`belong_uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='校区类';

-- 学校区域表
CREATE TABLE IF NOT EXISTS `school_region` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `school_id` bigint DEFAULT NULL COMMENT '学校id',
  `name` varchar(100) DEFAULT NULL COMMENT '区域名称',
  PRIMARY KEY (`id`),
  KEY `idx_school_id` (`school_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学校区域表';

-- 地址表
CREATE TABLE IF NOT EXISTS `address` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uid` bigint DEFAULT NULL COMMENT '用户id',
  `school_id` bigint DEFAULT NULL COMMENT '学校id',
  `region_id` bigint DEFAULT NULL COMMENT '区域id',
  `region_name` varchar(100) DEFAULT NULL COMMENT '区域名称',
  `detail` varchar(255) DEFAULT NULL COMMENT '详细地址',
  `name` varchar(50) DEFAULT NULL COMMENT '联系人',
  `phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `is_default` int DEFAULT NULL COMMENT '是否默认地址',
  PRIMARY KEY (`id`),
  KEY `idx_uid` (`uid`),
  KEY `idx_school_id` (`school_id`),
  KEY `idx_region_id` (`region_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='地址表';

-- 标签表
CREATE TABLE IF NOT EXISTS `tags` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL COMMENT '标签名称',
  `type` int DEFAULT NULL COMMENT '标签类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='标签表';

-- 主订单表
CREATE TABLE IF NOT EXISTS `order_main` (
  `id` bigint NOT NULL COMMENT '订单id',
  `school_id` bigint DEFAULT NULL COMMENT '学校id',
  `service_type` int DEFAULT NULL COMMENT '服务类型 0 帮取送 1 代买 2 万能服务',
  `tag` varchar(50) DEFAULT NULL COMMENT '标签',
  `weight` varchar(20) DEFAULT NULL COMMENT '物品重量',
  `start_address` json DEFAULT NULL COMMENT '起点地址',
  `end_address` json DEFAULT NULL COMMENT '终点地址',
  `detail` varchar(500) DEFAULT NULL COMMENT '具体描述',
  `is_timed` int DEFAULT NULL COMMENT '是否指定时间 0 否 1 是',
  `specified_time` datetime DEFAULT NULL COMMENT '指定时间',
  `auto_cancel_ttl` int DEFAULT NULL COMMENT '未结单取消时间（秒）',
  `gender` int DEFAULT NULL COMMENT '0女 1男 2不限',
  `estimated_price` decimal(10,2) DEFAULT NULL COMMENT '预估商品价格',
  `total_amount` decimal(10,2) DEFAULT NULL COMMENT '订单总金额',
  `status` int DEFAULT NULL COMMENT '订单状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `user_id` bigint DEFAULT NULL COMMENT '用户id',
  `runner_id` bigint DEFAULT NULL COMMENT '跑腿id',
  PRIMARY KEY (`id`),
  KEY `idx_school_id` (`school_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_runner_id` (`runner_id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='主订单表';

-- 订单附件表
CREATE TABLE IF NOT EXISTS `order_attachment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint DEFAULT NULL COMMENT '订单id',
  `file_name` varchar(100) DEFAULT NULL COMMENT '文件原始名',
  `file_url` varchar(255) DEFAULT NULL COMMENT '文件地址',
  `file_type` varchar(20) DEFAULT NULL COMMENT '文件后缀',
  `file_size` bigint DEFAULT NULL COMMENT '文件大小字节',
  `type` int DEFAULT NULL COMMENT '类型 1订单附件 2完成凭证 3申诉凭证',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单附件表';

-- 订单进度表
CREATE TABLE IF NOT EXISTS `order_progress` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint DEFAULT NULL COMMENT '订单id',
  `status` int DEFAULT NULL COMMENT '进度状态',
  `content` varchar(200) DEFAULT NULL COMMENT '进度内容',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单进度表';

-- 订单支付表
CREATE TABLE IF NOT EXISTS `order_payment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint DEFAULT NULL COMMENT '订单id',
  `payment_type` int DEFAULT NULL COMMENT '支付方式',
  `amount` decimal(10,2) DEFAULT NULL COMMENT '支付金额',
  `status` int DEFAULT NULL COMMENT '支付状态',
  `transaction_id` varchar(100) DEFAULT NULL COMMENT '交易id',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  UNIQUE KEY `uk_transaction_id` (`transaction_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单支付表';

-- 订单聊天表
CREATE TABLE IF NOT EXISTS `order_chat` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint DEFAULT NULL COMMENT '订单id',
  `sender_id` bigint DEFAULT NULL COMMENT '发送者id',
  `sender_type` int DEFAULT NULL COMMENT '发送者类型',
  `content` varchar(500) DEFAULT NULL COMMENT '聊天内容',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单聊天表';

-- 订单申诉表
CREATE TABLE IF NOT EXISTS `order_appeal` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint DEFAULT NULL COMMENT '订单id',
  `appealer_id` bigint DEFAULT NULL COMMENT '申诉者id',
  `appealer_type` int DEFAULT NULL COMMENT '申诉者类型',
  `reason` varchar(500) DEFAULT NULL COMMENT '申诉原因',
  `status` int DEFAULT NULL COMMENT '申诉状态',
  `result` varchar(500) DEFAULT NULL COMMENT '处理结果',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `handle_time` datetime DEFAULT NULL COMMENT '处理时间',
  `handle_id` bigint DEFAULT NULL COMMENT '处理人id',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单申诉表';

-- 跑腿申请表
CREATE TABLE IF NOT EXISTS `runner_apply` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uid` bigint DEFAULT NULL COMMENT '用户id',
  `school_id` bigint DEFAULT NULL COMMENT '学校id',
  `school_name` varchar(100) DEFAULT NULL COMMENT '学校名称',
  `realname` varchar(50) DEFAULT NULL COMMENT '姓名',
  `gender` int DEFAULT NULL COMMENT '性别 0 女 1 男',
  `student_card_url` varchar(255) DEFAULT NULL COMMENT '学生证',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `status` int DEFAULT NULL COMMENT '申请状态 0驳回 1 通过 2申请中',
  `remarks` varchar(200) DEFAULT NULL COMMENT '备注',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_id` bigint DEFAULT NULL COMMENT '更新人',
  PRIMARY KEY (`id`),
  KEY `idx_uid` (`uid`),
  KEY `idx_school_id` (`school_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='跑腿申请表';

-- 每日数据统计表
CREATE TABLE IF NOT EXISTS `statistics_daily` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `total_orders` int DEFAULT NULL COMMENT '总订单量',
  `canceled_orders` int DEFAULT NULL COMMENT '取消订单量',
  `appealed_orders` int DEFAULT NULL COMMENT '申诉订单量',
  `completed_orders` int DEFAULT NULL COMMENT '完成订单量',
  `completion_rate` decimal(5,2) DEFAULT NULL COMMENT '完单率(%)',
  `delivery_orders` int DEFAULT NULL COMMENT '帮取送订单量',
  `purchase_orders` int DEFAULT NULL COMMENT '代买订单量',
  `universal_orders` int DEFAULT NULL COMMENT '万能服务订单量',
  `delivery_rate` decimal(5,2) DEFAULT NULL COMMENT '帮取送订单占比(%)',
  `purchase_rate` decimal(5,2) DEFAULT NULL COMMENT '代买订单占比(%)',
  `universal_rate` decimal(5,2) DEFAULT NULL COMMENT '万能订单占比(%)',
  `total_payment` decimal(15,2) DEFAULT NULL COMMENT '总收款金额',
  `total_refund` decimal(15,2) DEFAULT NULL COMMENT '总退款金额',
  `platform_profit` decimal(15,2) DEFAULT NULL COMMENT '平台总收益',
  `agent_profit` decimal(15,2) DEFAULT NULL COMMENT '代理总收益',
  `runner_profit` decimal(15,2) DEFAULT NULL COMMENT '跑腿总收益',
  `total_visits` int DEFAULT NULL COMMENT '总访问量',
  `unique_visitors` int DEFAULT NULL COMMENT '独立访问用户数',
  `malicious_requests` int DEFAULT NULL COMMENT '恶意请求数量',
  `new_users` int DEFAULT NULL COMMENT '新增用户数',
  `active_users` int DEFAULT NULL COMMENT '活跃用户数',
  `new_runners` int DEFAULT NULL COMMENT '新增跑腿用户数',
  `active_runners` int DEFAULT NULL COMMENT '活跃跑腿用户数',
  `create_time` date DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='每日数据统计表';

-- 支付记录表
CREATE TABLE IF NOT EXISTS `money_recode` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uid` bigint DEFAULT NULL COMMENT '用户id',
  `type` int DEFAULT NULL COMMENT '记录类型',
  `amount` decimal(10,2) DEFAULT NULL COMMENT '金额',
  `status` int DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_uid` (`uid`),
  KEY `idx_type` (`type`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付记录表';

-- 资金流水表
CREATE TABLE IF NOT EXISTS `capital_flow` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uid` bigint DEFAULT NULL COMMENT '用户id',
  `type` int DEFAULT NULL COMMENT '流水类型',
  `amount` decimal(10,2) DEFAULT NULL COMMENT '金额',
  `balance` decimal(10,2) DEFAULT NULL COMMENT '操作后余额',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_uid` (`uid`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='资金流水表';

-- 文件存储表
CREATE TABLE IF NOT EXISTS `oss` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL COMMENT '文件名',
  `url` varchar(255) DEFAULT NULL COMMENT '文件地址',
  `size` bigint DEFAULT NULL COMMENT '文件大小',
  `type` varchar(20) DEFAULT NULL COMMENT '文件类型',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文件存储表';

-- 文件存储配置表
CREATE TABLE IF NOT EXISTS `oss_config` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `oss_type` varchar(20) DEFAULT NULL COMMENT '存储类型',
  `endpoint` varchar(100) DEFAULT NULL COMMENT '端点',
  `bucket_name` varchar(100) DEFAULT NULL COMMENT '桶名',
  `access_key` varchar(100) DEFAULT NULL COMMENT '访问key',
  `secret_key` varchar(100) DEFAULT NULL COMMENT '密钥',
  `region` varchar(50) DEFAULT NULL COMMENT '区域',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文件存储配置表';

-- 权限表
CREATE TABLE IF NOT EXISTS `perm` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL COMMENT '权限名称',
  `code` varchar(50) DEFAULT NULL COMMENT '权限代码',
  `type` int DEFAULT NULL COMMENT '权限类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='权限表';

-- 角色权限关联表
CREATE TABLE IF NOT EXISTS `role_perm` (
  `role_id` bigint NOT NULL COMMENT '角色id',
  `perm_id` bigint NOT NULL COMMENT '权限id',
  PRIMARY KEY (`role_id`,`perm_id`),
  KEY `idx_perm_id` (`perm_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色权限关联表';

-- 插入初始数据
-- 插入默认学校
INSERT INTO `school` (`belong_uid`, `adcode`, `name`, `logo`, `status`, `profit_plat`, `profit_agent`, `profit_runner`, `floor_price`, `create_time`, `update_time`) 
VALUES (1, '110100', '示例大学', 'https://example.com/logo.png', 1, 10, 5, 85, 5.00, NOW(), NOW()) 
ON DUPLICATE KEY UPDATE update_time = NOW();

-- 插入默认超级管理员
INSERT INTO `user` (`uid`, `device_type`, `user_type`, `create_time`, `update_time`) 
VALUES (1, 0, 0, NOW(), NOW()) 
ON DUPLICATE KEY UPDATE update_time = NOW();

-- 插入默认超级管理员PC账号（密码：admin123）
INSERT INTO `user_pc` (`uid`, `username`, `password`, `phone`, `name`, `student_card_url`, `id_card_url`, `sex`, `status`, `avatar`, `email_enable`, `update_time`) 
VALUES (1, 'admin', '$2a$10$eOe6p6J6j6e6p6J6j6e6e6p6J6j6e6p6J6j6e6p6J6j6e6p6J', '13800138000', '超级管理员', 'https://example.com/card.png', 'https://example.com/idcard.png', 1, 1, 'https://example.com/avatar.png', 1, NOW()) 
ON DUPLICATE KEY UPDATE update_time = NOW();

-- 插入默认用户钱包
INSERT INTO `wallet` (`uid`, `withdrawn`, `balance`, `create_time`, `update_time`) 
VALUES (1, 0.00, 0.00, NOW(), NOW()) 
ON DUPLICATE KEY UPDATE update_time = NOW();

-- 插入默认标签
INSERT INTO `tags` (`name`, `type`) VALUES ('紧急', 1) ON DUPLICATE KEY UPDATE id = id;
INSERT INTO `tags` (`name`, `type`) VALUES ('易碎', 1) ON DUPLICATE KEY UPDATE id = id;
INSERT INTO `tags` (`name`, `type`) VALUES ('贵重', 1) ON DUPLICATE KEY UPDATE id = id;

-- 插入默认权限
INSERT INTO `perm` (`name`, `code`, `type`) VALUES ('系统管理', 'system:manage', 0) ON DUPLICATE KEY UPDATE id = id;
INSERT INTO `perm` (`name`, `code`, `type`) VALUES ('用户管理', 'user:manage', 0) ON DUPLICATE KEY UPDATE id = id;
INSERT INTO `perm` (`name`, `code`, `type`) VALUES ('订单管理', 'order:manage', 0) ON DUPLICATE KEY UPDATE id = id;

-- 插入默认角色权限关联
INSERT INTO `role_perm` (`role_id`, `perm_id`) VALUES (1, 1) ON DUPLICATE KEY UPDATE role_id = role_id;
INSERT INTO `role_perm` (`role_id`, `perm_id`) VALUES (1, 2) ON DUPLICATE KEY UPDATE role_id = role_id;
INSERT INTO `role_perm` (`role_id`, `perm_id`) VALUES (1, 3) ON DUPLICATE KEY UPDATE role_id = role_id;

-- 脚本执行完成
SELECT '数据库初始化完成' AS message;
