/*
 Navicat Premium Data Transfer

 Source Server         : localhost-8.0
 Source Server Type    : MySQL
 Source Server Version : 80026
 Source Host           : localhost:3306
 Source Schema         : verio

 Target Server Type    : MySQL
 Target Server Version : 80026
 File Encoding         : 65001

 Date: 16/03/2022 21:54:51
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_feedback
-- ----------------------------
DROP TABLE IF EXISTS `t_feedback`;
CREATE TABLE `t_feedback` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '反馈标题',
  `content` varchar(1000) NOT NULL COMMENT '反馈内容',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `status` int NOT NULL COMMENT '处理状态：0待处理，1已处理',
  `reply` varchar(1000) DEFAULT NULL COMMENT '回复内容',
  `contact_name` varchar(100) DEFAULT NULL COMMENT '联系人姓名',
  `contact_email` varchar(100) DEFAULT NULL COMMENT '联系人邮箱',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `t_feedback_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `t_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of t_feedback
-- ----------------------------
BEGIN;
INSERT INTO `t_feedback` VALUES (1, '2021-03-14 13:48:47', '标题标题标题标题', '2222', 1001, 1, NULL, '张先生', '8888@qq.com');
INSERT INTO `t_feedback` VALUES (2, '2021-03-14 13:48:47', '标题标题标题标题', '内容内容内容内容', 1001, 0, NULL, '张先生', '8888@qq.com');
INSERT INTO `t_feedback` VALUES (3, '2021-03-14 13:48:47', '标题标题标题标题', '内容内容内容内容', 1001, 1, '好的！！！', '张先生', '8888@qq.com');
INSERT INTO `t_feedback` VALUES (4, '2021-03-14 13:48:47', '标题标题标题标题', '内容内容内容内容', 1001, 1, '谢谢反馈，已经解决了', '张先生', '8888@qq.com');
INSERT INTO `t_feedback` VALUES (6, '2021-03-14 19:58:52', '测试反馈一下', '测试反馈一下测试反馈一下测试反馈一下测试反馈一下测试反馈一下', 1005, 1, 'OK！', '周韵', 'zhouyu@qq.com');
COMMIT;

-- ----------------------------
-- Table structure for t_house
-- ----------------------------
DROP TABLE IF EXISTS `t_house`;
CREATE TABLE `t_house` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `user_id` bigint NOT NULL COMMENT '房东用户ID',
  `rent_type` varchar(20) NOT NULL COMMENT '出租类型：整租whole/ 合租share',
  `title` varchar(200) NOT NULL COMMENT '房屋名称',
  `content` text COMMENT '详细描述内容',
  `city` varchar(100) NOT NULL COMMENT '城市名称',
  `address` varchar(200) DEFAULT NULL COMMENT '详细地址，具体门牌号',
  `thumbnail_url` varchar(200) DEFAULT NULL COMMENT '缩略图URL',
  `slide_url` varchar(1000) DEFAULT NULL COMMENT '轮播图URL',
  `month_rent` int NOT NULL COMMENT '月租金额',
  `status` int NOT NULL DEFAULT '1' COMMENT '0未租出，1已租出，,-1已下架,-2待审核，-3审核不通过',
  `certificate_no` varchar(50) NOT NULL COMMENT '房产证号',
  `toilet_num` int NOT NULL COMMENT '卫生间数量',
  `kitchen_num` int NOT NULL COMMENT '厨房数量',
  `living_room_num` int NOT NULL COMMENT '客厅数量',
  `bedroom_num` int NOT NULL COMMENT '卧室数量',
  `has_air_conditioner` int NOT NULL COMMENT '是否有空调，1有，0无',
  `area` decimal(10,2) NOT NULL COMMENT '面积',
  `floor` int NOT NULL COMMENT '当前所在楼层数',
  `max_floor` int NOT NULL COMMENT '房子最大楼层数',
  `has_elevator` int NOT NULL COMMENT '是否有电梯',
  `build_year` int NOT NULL COMMENT '建成年份',
  `direction` varchar(20) DEFAULT NULL COMMENT '朝向',
  `last_order_start_time` datetime DEFAULT NULL COMMENT '上次开始入住时间',
  `last_order_end_time` datetime DEFAULT NULL COMMENT '上次结束入住时间',
  `longitude_latitude` varchar(100) DEFAULT NULL COMMENT '经纬度',
  `contact_name` varchar(100) DEFAULT NULL COMMENT '联系人姓名',
  `contact_phone` varchar(100) DEFAULT NULL COMMENT '联系人手机',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `create_time` (`create_time`) USING BTREE,
  CONSTRAINT `t_house_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `t_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of t_house
-- ----------------------------
BEGIN;
INSERT INTO `t_house` VALUES (1, '2021-03-15 19:40:07', 1000, 'share', '合租-世界花园-4居室-A卧', '优质好房，欢迎入住！！！', '北京', '广东省深圳市南山区世界之窗世纪花园小区12栋305室A卧', '/uploads/f73c9a99609345fba643e8106dea6b4e.png', '[\"/uploads/f73c9a99609345fba643e8106dea6b4e.png\",\"/uploads/bbede939735448a4a39ff285be7c51a1.png\",\"/uploads/2f0c72b03587446582d2afa629f9465d.png\",\"/uploads/abb9f46c32314ce78cbe7491f66df628.png\",\"/uploads/0b7fdd26b1094e30bace755f22b84f51.png\"]', 2500, 1, '1000000000', 1, 1, 1, 4, 1, 25.00, 3, 30, 1, 2010, '朝南', NULL, NULL, '113.978951,22.545783', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (2, '2021-03-15 19:40:07', 1000, 'share', '合租-世界花园-4居室-B卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区世界之窗世纪花园小区12栋305室B卧', '/assets/img/indoors/3.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2200, 1, '1000000000', 1, 1, 1, 4, 1, 22.00, 3, 30, 1, 2010, '朝南', '2021-03-15 11:06:32', '2022-02-14 22:56:57', '113.978951,22.545783', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (3, '2021-03-15 19:40:07', 1000, 'share', '合租-世界花园-4居室-C卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区世界之窗世纪花园小区12栋305室C卧', '/assets/img/indoors/4.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 3000, 1, '1000000000', 1, 1, 1, 4, 1, 30.00, 3, 30, 1, 2010, '朝北', NULL, NULL, '113.978951,22.545783', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (4, '2021-03-15 19:40:07', 1000, 'share', '合租-世界花园-4居室-D卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区世界之窗世纪花园小区12栋305室D卧', '/assets/img/indoors/5.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 1800, 0, '1000000000', 1, 1, 1, 4, 1, 18.00, 3, 30, 1, 2010, '朝西', '2021-03-15 10:55:54', '2023-10-27 00:00:00', '113.978951,22.545783', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (11, '2021-03-13 19:40:07', 1000, 'share', '合租-龙城西苑-4居室-A卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区科技园南龙城新苑小区12栋305室A卧', '/assets/img/indoors/6.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 3000, 1, '1000000001', 1, 1, 1, 4, 1, 30.00, 3, 30, 1, 2010, '朝东', NULL, NULL, '113.933216,22.524803', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (12, '2021-03-13 19:40:07', 1000, 'share', '合租-龙城西苑-4居室-B卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区科技园南龙城新苑小区12栋305室B卧', '/assets/img/indoors/1.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2800, 1, '1000000001', 1, 1, 1, 4, 1, 28.00, 3, 30, 1, 2010, '朝北', NULL, NULL, '113.933216,22.524803', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (13, '2021-03-13 19:40:07', 1000, 'share', '合租-龙城西苑-4居室-C卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区科技园南龙城新苑小区12栋305室C卧', '/assets/img/indoors/2.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2600, 1, '1000000001', 1, 1, 1, 4, 1, 26.00, 3, 30, 1, 2010, '朝西', NULL, NULL, '113.933216,22.524803', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (14, '2021-03-13 19:40:07', 1000, 'share', '合租-龙城西苑-4居室-D卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区科技园南龙城新苑小区12栋305室D卧', '/assets/img/indoors/3.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2400, 1, '1000000001', 1, 1, 1, 4, 1, 24.00, 3, 30, 1, 2010, '朝南', NULL, NULL, '113.933216,22.524803', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (21, '2021-03-13 19:40:07', 1000, 'share', '合租-金众小区-4居室-A卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区金众小区12栋305室A卧', '/assets/img/indoors/4.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 3000, 1, '1000000002', 1, 1, 1, 4, 1, 30.00, 3, 30, 1, 2010, '朝东', NULL, NULL, '114.01862,22.543646', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (22, '2021-03-13 19:40:07', 1000, 'share', '合租-金众小区-4居室-B卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区金众小区12栋305室B卧', '/assets/img/indoors/5.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2800, 1, '1000000002', 1, 1, 1, 4, 1, 28.00, 3, 30, 1, 2010, '朝北', NULL, NULL, '114.01862,22.543646', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (23, '2021-03-13 19:40:07', 1000, 'share', '合租-金众小区-4居室-C卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区金众小区12栋305室C卧', '/assets/img/indoors/6.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2600, 1, '1000000002', 1, 1, 1, 4, 1, 26.00, 3, 30, 1, 2010, '朝西', NULL, NULL, '114.01862,22.543646', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (24, '2021-03-13 19:40:07', 1000, 'share', '合租-金众小区4居室-D卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区金众小区12栋305室D卧', '/assets/img/indoors/1.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2400, 1, '1000000002', 1, 1, 1, 4, 1, 24.00, 3, 30, 1, 2010, '朝南', NULL, NULL, '114.01862,22.543646', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (31, '2021-03-13 19:40:07', 1000, 'share', '合租-椰树花园-4居室-A卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区金众小区12栋305室A卧', '/assets/img/indoors/2.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 3000, 1, '1000000003', 1, 1, 1, 4, 1, 30.00, 3, 30, 1, 2010, '朝东', NULL, NULL, '114.044645,22.531124', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (32, '2021-03-13 19:40:07', 1000, 'share', '合租-椰树花园-4居室-B卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区金众小区12栋305室B卧', '/assets/img/indoors/3.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2800, 1, '1000000003', 1, 1, 1, 4, 1, 28.00, 3, 30, 1, 2010, '朝北', NULL, NULL, '114.044645,22.531124', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (33, '2021-03-13 19:40:07', 1000, 'share', '合租-椰树花园-4居室-C卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区金众小区12栋305室C卧', '/assets/img/indoors/4.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2600, 1, '1000000003', 1, 1, 1, 4, 1, 26.00, 3, 30, 1, 2010, '朝西', NULL, NULL, '114.044645,22.531124', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (34, '2021-03-13 19:40:07', 1000, 'share', '合租-椰树花园4居室-D卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区金众小区12栋305室D卧', '/assets/img/indoors/5.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2400, 1, '1000000003', 1, 1, 1, 4, 1, 24.00, 3, 30, 1, 2010, '朝南', NULL, NULL, '114.044645,22.531124', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (41, '2021-03-13 19:40:07', 1000, 'share', '合租-竹园小区-4居室-A卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区竹园小区12栋305室A卧', '/assets/img/indoors/6.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 3000, 1, '1000000004', 1, 1, 1, 4, 1, 30.00, 3, 30, 1, 2010, '朝东', NULL, NULL, '114.022414,22.545682', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (42, '2021-03-13 19:40:07', 1000, 'share', '合租-竹园小区-4居室-B卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区竹园小区12栋305室B卧', '/assets/img/indoors/1.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2800, 0, '1000000004', 1, 1, 1, 4, 1, 28.00, 3, 30, 1, 2010, '朝北', '2021-03-14 19:48:40', '2021-04-02 00:00:00', '114.022414,22.545682', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (43, '2021-03-13 19:40:07', 1000, 'share', '合租-竹园小区-4居室-C卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区竹园小区12栋305室C卧', '/assets/img/indoors/2.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2600, 1, '1000000004', 1, 1, 1, 4, 1, 26.00, 3, 30, 1, 2010, '朝西', NULL, NULL, '114.022414,22.545682', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (44, '2021-03-13 19:40:07', 1000, 'share', '合租-竹园小区-4居室-D卧', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市福田区竹园小区12栋305室D卧', '/assets/img/indoors/3.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 2400, 0, '1000000004', 1, 1, 1, 4, 1, 24.00, 3, 30, 1, 2010, '朝南', '2021-03-14 19:51:54', '2022-04-30 00:00:00', '114.022414,22.545682', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (100, '2021-03-13 20:07:47', 1000, 'whole', '整租-桃苑公寓-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头桃苑公寓12栋602室', '/assets/img/indoors/5.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 8800, 1, '1000000020', 1, 1, 1, 3, 1, 110.00, 6, 35, 1, 2007, '朝北', NULL, NULL, '113.930485,22.534048', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (101, '2021-03-13 20:07:47', 1000, 'whole', '整租-桃苑公寓-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头桃苑公寓11栋601室', '/assets/img/indoors/6.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 8800, 1, '1000000021', 1, 1, 1, 3, 1, 110.00, 6, 35, 1, 2007, '朝北', NULL, NULL, '113.930485,22.534048', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (102, '2021-03-13 20:07:47', 1000, 'whole', '整租-桃苑公寓-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头桃苑公寓12栋602室', '/assets/img/indoors/1.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 8800, 1, '1000000022', 1, 1, 1, 3, 1, 110.00, 6, 35, 1, 2007, '朝北', NULL, NULL, '113.930485,22.534048', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (103, '2021-03-13 20:07:47', 1000, 'whole', '整租-桃苑公寓-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头桃苑公寓11栋603室', '/assets/img/indoors/2.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 8800, 1, '1000000023', 1, 1, 1, 3, 1, 110.00, 6, 35, 1, 2007, '朝北', NULL, NULL, '113.930485,22.534048', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (104, '2021-03-13 20:07:47', 1000, 'whole', '整租-桃苑公寓-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头桃苑公寓12栋604室', '/assets/img/indoors/3.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 8800, 1, '1000000020', 1, 1, 1, 3, 1, 110.00, 6, 35, 1, 2007, '朝北', NULL, NULL, '113.930485,22.534048', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (105, '2021-03-13 20:07:47', 1000, 'whole', '整租-桃苑公寓-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头桃苑公寓11栋605室', '/assets/img/indoors/4.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 8800, 1, '1000000021', 1, 1, 1, 3, 1, 110.00, 6, 35, 1, 2007, '朝北', NULL, NULL, '113.930485,22.534048', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (106, '2021-03-13 20:07:47', 1000, 'whole', '整租-桃苑公寓-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头桃苑公寓12栋606室', '/assets/img/indoors/5.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 8800, 1, '1000000022', 1, 1, 1, 3, 1, 110.00, 6, 35, 1, 2007, '朝北', NULL, NULL, '113.930485,22.534048', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (107, '2021-03-13 20:07:47', 1000, 'whole', '整租-桃苑公寓-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头桃苑公寓11栋607室', '/assets/img/indoors/6.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 8800, 1, '1000000023', 1, 1, 1, 3, 1, 110.00, 6, 35, 1, 2007, '朝北', NULL, NULL, '113.930485,22.534048', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (110, '2021-03-13 20:07:47', 1000, 'whole', '整租-泰安轩-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头泰安轩12栋501', '/assets/img/indoors/3.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 4800, 1, '1000000020', 1, 1, 1, 3, 1, 120.00, 5, 35, 1, 2012, '朝北', NULL, NULL, '114.031235,22.540339', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (111, '2021-03-13 20:07:47', 1000, 'whole', '整租-泰安轩-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头泰安轩12栋502', '/assets/img/indoors/4.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 9800, 1, '1000000021', 1, 1, 1, 3, 1, 120.00, 5, 35, 1, 2012, '朝北', NULL, NULL, '114.031235,22.540339', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (112, '2021-03-13 20:07:47', 1000, 'whole', '整租-泰安轩-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头泰安轩12栋503', '/assets/img/indoors/5.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 9800, 1, '1000000022', 1, 1, 1, 3, 1, 120.00, 5, 35, 1, 2012, '朝北', '2021-03-14 18:43:36', '2021-03-14 21:36:34', '114.031235,22.540339', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (113, '2021-03-13 20:07:47', 1000, 'whole', '整租-泰安轩-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头泰安轩12栋504', '/assets/img/indoors/6.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 9800, 1, '1000000023', 1, 1, 1, 3, 1, 120.00, 5, 35, 1, 2012, '朝北', NULL, NULL, '114.031235,22.540339', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (114, '2021-03-13 20:07:47', 1000, 'whole', '整租-泰安轩-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头泰安轩12栋505', '/assets/img/indoors/1.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 9800, 1, '1000000020', 1, 1, 1, 3, 1, 120.00, 5, 35, 1, 2012, '朝北', NULL, NULL, '114.031235,22.540339', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (116, '2021-03-13 20:07:47', 1000, 'whole', '整租-泰安轩-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头泰安轩12栋507', '/assets/img/indoors/3.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 8800, -1, '1000000022', 1, 1, 1, 3, 1, 120.00, 5, 35, 1, 2012, '朝北', NULL, NULL, '114.031235,22.540339', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (117, '2021-03-13 20:07:47', 1000, 'whole', '整租-泰安轩-3室1厅', '优质好房，欢迎入住！！！', '深圳市', '广东省深圳市南山区南头泰安轩12栋508', '/assets/img/indoors/4.jpg', '[\"/assets/img/pl-1.jpg\",\"/assets/img/pl-2.jpg\",\"/assets/img/pl-3.jpg\",\"/assets/img/pl-4.jpg\",\"/assets/img/pl-5.jpg\",\"/assets/img/pl-6.jpg\",\"/assets/img/pl-7.jpg\",\"/assets/img/pl-8.jpg\"]', 9800, 0, '1000000023', 1, 1, 1, 3, 1, 120.00, 5, 35, 1, 2012, '朝北', '2021-03-15 10:52:13', '2025-04-05 00:00:00', '114.031235,22.540339', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (120, '2021-03-15 19:40:07', 1000, 'whole', '整租-世界花园-三室一厅', '优质好房，欢迎入住！！！', '北京', '广东省深圳市南山区南头泰安轩12栋308', '/uploads/6c70130b9a504744bd7700de6799da6c.png', '[\"/uploads/7092b27328764dee89c67dbd329eac68.png\",\"/uploads/3e63ed582ef74b6294fa1f2e1028396f.png\",\"/uploads/5b0c872bf1ad4427b7a95546426c2ded.png\",\"/uploads/7792477a4b2e4d459c763a670809934d.png\",\"/uploads/6c70130b9a504744bd7700de6799da6c.png\"]', 8000, 1, '1000000088', 1, 1, 1, 3, 1, 88.00, 3, 30, 1, 2010, '朝南', '2021-03-15 10:34:18', '2021-03-15 10:34:42', '113.978951,22.545783', '马先生', '13512344322');
INSERT INTO `t_house` VALUES (121, '2022-02-13 20:27:47', 1, 'share', '大单间-玉翠新村', '大单间超级好，看了都喜欢', '深圳', '大单间-玉翠新村', '/uploads/ae81639b72ce42ecaab978b0b76aa776.png', '[\"/uploads/ae81639b72ce42ecaab978b0b76aa776.png\"]', 999, -2, 'AB000001', 1, 1, 1, 1, 1, 30.00, 5, 5, 1, 2022, '南', NULL, NULL, '113.971682,22.654683', '陈先生', '18370093079');
COMMIT;

-- ----------------------------
-- Table structure for t_mark
-- ----------------------------
DROP TABLE IF EXISTS `t_mark`;
CREATE TABLE `t_mark` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `house_id` bigint NOT NULL COMMENT '房子ID',
  PRIMARY KEY (`id`),
  KEY `house_id` (`house_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `t_mark_ibfk_1` FOREIGN KEY (`house_id`) REFERENCES `t_house` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `t_mark_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `t_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of t_mark
-- ----------------------------
BEGIN;
INSERT INTO `t_mark` VALUES (2, '2021-03-14 13:39:52', 1001, 42);
INSERT INTO `t_mark` VALUES (3, '2021-03-14 18:14:42', 1001, 116);
INSERT INTO `t_mark` VALUES (4, '2021-03-14 19:58:03', 1005, 43);
INSERT INTO `t_mark` VALUES (5, '2021-03-14 19:58:09', 1005, 34);
INSERT INTO `t_mark` VALUES (6, '2021-03-15 10:32:01', 1, 120);
INSERT INTO `t_mark` VALUES (7, '2021-03-15 10:52:39', 1003, 111);
INSERT INTO `t_mark` VALUES (8, '2021-03-15 10:52:42', 1003, 41);
INSERT INTO `t_mark` VALUES (9, '2021-03-17 18:53:51', 1, 110);
COMMIT;

-- ----------------------------
-- Table structure for t_news
-- ----------------------------
DROP TABLE IF EXISTS `t_news`;
CREATE TABLE `t_news` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `summary` varchar(1000) NOT NULL COMMENT '摘要',
  `content` text NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of t_news
-- ----------------------------
BEGIN;
INSERT INTO `t_news` VALUES (2, '2022-02-20 13:44:34', '租房族必看的六大注意事项', '针对第一次租房的朋友们分享租房小妙招，请备好纸笔做好笔记，当租房时遇到这种情况才能巧妙“化险为夷”。\r\n\r\n--摘要\r\n\r\n 房子的来源渠道\r\n\r\n 1. 朋友介绍的：比较保险的一种方式，但是得知房子的信息是有限的\r\n\r\n 2. 通过中介公司：通过中介公司找房能迅速找到合适的房子，一般手续都会比较正规，但是通过中介找房需要支付中介费，至少相当于半个月的房租。\r\n\r\n 3. 自己直接上门寻找：这种方式比较适合寻找老房子，年头长的楼房下的小广告或者是小区公告栏的，贴出联系方式，直接看房租房，也不 需要中介费。\r\n\r\n  4. 网上租房：这是一个比较现代化的方式，现在也开发了许多找房APP，方便随时', '针对第一次租房的朋友们分享租房小妙招，请备好纸笔做好笔记，当租房时遇到这种情况才能巧妙“化险为夷”。\r\n\r\n--摘要<br><br>\r\n\r\n 房子的来源渠道<br><br>\r\n\r\n 1. 朋友介绍的：比较保险的一种方式，但是得知房子的信息是有限的<br><br>\r\n\r\n 2. 通过中介公司：通过中介公司找房能迅速找到合适的房子，一般手续都会比较正规，但是通过中介找房需要支付中介费，至少相当于半个月的房租。<br><br>\r\n\r\n 3. 自己直接上门寻找：这种方式比较适合寻找老房子，年头长的楼房下的小广告或者是小区公告栏的，贴出联系方式，直接看房租房，也不 需要中介费。<br><br>\r\n\r\n  4. 网上租房：这是一个比较现代化的方式，现在也开发了许多找房APP，方便随时随地找房<br><br>\r\n\r\n\r\n确认房屋安全和查看功能设施<br><br>\r\n\r\n1. 不能只图便宜，一定要认真检查房子是否是待拆迁的房子甚至是危楼。时下很多房主为了能收租更多的钱，将房子改造成小间出租，租房时一定要确认这种房子是否存在安全隐患，例如漏水，电路布置等，确认房子是不是隔断房，一定要事先去检查，确认后再签合同。\r\n<br>\r\n2. 租房时要对房内设施检查仔细，如门窗是否正常，下水道是否畅通，有无经常漏水的状况等。缴纳租金前，勿忘试用各种开关，水，电，煤气等，以免入住后出现不必要的麻烦。女生租房可是一定要注意！房间的门锁是否能锁好，是否能关严实。<br><br>\r\n\r\n有房主的房屋出租<br><br>\r\n\r\n1. 签订合同前，一定要让房主拿出产权证和身份证，进行核对。<br><br>\r\n\r\n如果不是产权人，则要看房东的公房租赁证和身份证是否相符。最好不要租有二房东，三房东的多次转租房，以免上当受骗。签下合同后，要留下房东的联系方式，越详细越好。签订合同之前，查看房子的之前的水电费，物业费是否结清，以免以后需要你来支付。<br><br>\r\n\r\n2. 租房协议有纸为证，交押金要收据。<br><br>\r\n\r\n租房一定要双方协商后签订合同，不恩能够单单有口头协议，以免租住后出现纠纷。房东一般会要求缴纳两个月的押金，一定要索取收据，退房时记得凭收据拿回押金。签订合同时要仔细阅读合同条款，对于模糊内容要详加询问，并落实在字面上。<br><br>\r\n\r\n3.违约责任要明确<br>\r\n\r\n比如，出租人逾期交付房屋，或者租期结束承租人逾期退租的，可以每日按高于租金标准收取违约金，若出租人擅自收回房屋，或者承租人擅自退租的，可约定一次性承担较高的违约金，也可以约定支付未使用租期的租金作为违约金等等细节问题，都要在租房时留意。<br><br>\r\n\r\n居住后的安全问题<br><br>\r\n\r\n入住前最好要求房东换锁，这个真的很重要，租房后确定这个钥匙就只有你和房东才有。前房客偷偷留下出租房的钥匙，日后前来盗窃事件时有发生，为了安全起见，入住前最好要求房东更换门锁。<br><br>\r\n\r\n\r\n租房新形式-合租<br><br>\r\n\r\n合租房的对象最好找和自己志趣相投，爱好相同的一些朋友，同事，同学，大家彼此了解熟悉，合租一套住房可以共同分担租金，又可以在生活上互相帮助。<br><br>\r\n\r\n\r\nQ酱准备的这些租房干货，希望能带给有梦想敢拼搏的朋友们一点帮助。租房的注意事项虽然很繁琐，但为了能够保障自己的权益，还是需要多多留意的。<br><br>\r\n\r\n上海青客租房网专门为梦想打拼的年轻人设立的安全靠谱的租房网站。<br>\r\n\r\n且现已在南京，武汉，杭州，苏州，北京，嘉兴都有相应的房源，无需中介费，免费看房，采用押一付一的方式，让初来乍到的你也能在这陌生都市拥有个温暖的小家。<br>');
INSERT INTO `t_news` VALUES (3, '2022-02-20 13:43:46', '选小区要注意什么？', '\r\n1.突然在网上看到一个小区里的房租比周围的便宜一半，还是家具齐全，精装修，心不心动？那百分百是假房源。我以前遇到过一个房东直租，说精装修，什么家具都有，实际是什么都没有，连床垫都没有，房东说他想找一个自带家具的租客，我真的服了，那你发什么精装修。\r\n2.确定一个小区后，签约前可以先在网上搜搜看这个小区有没有什么新闻，负面新闻太多建议换一个小区。房租不要太高，不能超过每月收入的30%，否则你的交通费，生活费，社交费什么的加起来可能会行程入不敷出的局面。\r\n3.一定要认真看合同上的每一条内容，因为很多口头上约定的事并没有写进合同里，中介反悔了，你也没有办法，可以额外写进合同里。\r\n4.看房最好', '\r\n1.突然在网上看到一个小区里的房租比周围的便宜一半，还是家具齐全，精装修，心不心动？那百分百是假房源。我以前遇到过一个房东直租，说精装修，什么家具都有，实际是什么都没有，连床垫都没有，房东说他想找一个自带家具的租客，我真的服了，那你发什么精装修。<br><br>\r\n2.确定一个小区后，签约前可以先在网上搜搜看这个小区有没有什么新闻，负面新闻太多建议换一个小区。房租不要太高，不能超过每月收入的30%，否则你的交通费，生活费，社交费什么的加起来可能会行程入不敷出的局面。<br><br>\r\n3.一定要认真看合同上的每一条内容，因为很多口头上约定的事并没有写进合同里，中介反悔了，你也没有办法，可以额外写进合同里。<br><br>\r\n4.看房最好约在6-7点左右，因为那时上班的人都回来了，可以趁机观察这个小区的居住情况，人多不多，老年人居多还是年轻人居多。而且可以实际感受到房子隔音效果，楼上楼下吵不吵。<br><br>\r\n5.周边配套环境怎么样，有没有超市、菜市，有没有地铁，地铁离小区远不远。<br><br>\r\n6.小区到公司的通勤时间是多久，怎样规划时间，坐地铁？坐公交？还是地铁+公交？<br><br>\r\n7.如果有想要改动房子的情况一定要和房东把细节说清楚，例如贴墙纸之类的，否则你的押金就别想要回来了，房东不找你额外赔钱都算好的了。8.决定租房之后要先检查好房子的设备有没有坏，最好是房东跟着一起去，检查比如热水器、空调有没有问题，如果有问题，一定要立即很跟房东说。电费、水费、天燃气有没有付清，你也不想为别人买单吧。<br><br>\r\n9.看看采光怎么样，这点对于南方的朋友来说尤其重要，男方天气很潮湿，如果房间没有太阳，那房间就会漂浮着一股霉味。<br><br>\r\n10.有条件，最好选择自己住。我是在优趣生活上看的房，整租的一室一厅也才一千来块，虽说才40个平方，家具也很简单，但独居的话绝对足够了，后期可以添置小家具，而且自己一个人也很自由。');
INSERT INTO `t_news` VALUES (4, '2022-02-20 13:46:04', '租客租房经验分享', '1.先说个废话，经济独立的情况下，能独居还是要独居。最近一次的租房，在北京，住的自如，整个房间很小，分成三个卧室，每个房间里人数不同，碰到人很多就没办法了，比如带孩子的。自如方便是方便了，但是碰到这种情况也挺无语的。\r\n2.预算范围内，能离上班地方近是第一选择。其次，离公共交通站点近。你不知道这两项能给你的生活带来多大的帮助。\r\n3.如果时间多，上豆瓣看看，这是个拼室友的好地方。当然中介广告也不少。我在广州两次租房，都是通过豆瓣，碰到的室友都很不错，性价比也很高。但是个人感觉还是靠运气成分居多。\r\n4.时间紧张，就通过一些平台找房吧，不是58那种纯广告，也不是安居客链家那种二房东。可以直接租个', '1.先说个废话，经济独立的情况下，能独居还是要独居。最近一次的租房，在北京，住的自如，整个房间很小，分成三个卧室，每个房间里人数不同，碰到人很多就没办法了，比如带孩子的。自如方便是方便了，但是碰到这种情况也挺无语的。<br><br>\r\n2.预算范围内，能离上班地方近是第一选择。其次，离公共交通站点近。你不知道这两项能给你的生活带来多大的帮助。<br><br>\r\n3.如果时间多，上豆瓣看看，这是个拼室友的好地方。当然中介广告也不少。我在广州两次租房，都是通过豆瓣，碰到的室友都很不错，性价比也很高。但是个人感觉还是靠运气成分居多。<br><br>\r\n4.时间紧张，就通过一些平台找房吧，不是58那种纯广告，也不是安居客链家那种二房东。可以直接租个公寓。像《生活大爆炸》里谢耳朵他们租的公寓一样。现在，国内租公寓也是个非常棒的选择。家具家电配备齐全，管理也很完善，一般公共交通也很方便。国家对这种长租公寓也很支持，像很多地产开发商都在推自己的长租公寓，像冠寓，泊寓啊，郎诗寓啊等等。利益相关，如果你不知道怎么选择和对比，可以去异乡好居，全球长租公寓预订平台。很多标准化的公寓都可以通过这个平台找。<br><br>\r\n5.除非明确在一个城市会长期居住，否则少买大件物品。上次我在广州买了全套双立人，结果临时确定要来北京，有一把很好的菜刀没办法物流。德邦还把我的煎锅丢了。');
INSERT INTO `t_news` VALUES (5, '2022-02-20 13:48:10', '第一次租房，我想这是很多人都会经历', '注意事项：\r\n1、低价虚假广告要注意。当租房者通过报纸、网站等信息渠道看到所刊登的房屋租价明显低于其正常市场价格时就要引起注意了。因为这些虚假信息有可能是某些不法中介为了牟取不正当利益，以此为诱饵骗取租房者上当的一种手段。\r\n2、房东个人情况查仔细。承租房屋时，租房者对于房东的个人情况要验查仔细。如果是房东本人出面签约时，最好查看其房产证与身份证；如果是帮助朋友出租房屋，那么一定要有出租委托书、朋友的房产证、身份证或复印件；\r\n3、承租房屋家电、家具清点好。租房者在承租房屋时一定要清点好房屋内部设施如家电、家具等，并且在看房时检查一下家电的正常运作情况，家具的完好程度等，然后将其一一列入到清单', '注意事项：<br><br>\r\n1、低价虚假广告要注意。当租房者通过报纸、网站等信息渠道看到所刊登的房屋租价明显低于其正常市场价格时就要引起注意了。因为这些虚假信息有可能是某些不法中介为了牟取不正当利益，以此为诱饵骗取租房者上当的一种手段。<br><br>\r\n2、房东个人情况查仔细。承租房屋时，租房者对于房东的个人情况要验查仔细。如果是房东本人出面签约时，最好查看其房产证与身份证；如果是帮助朋友出租房屋，那么一定要有出租委托书、朋友的房产证、身份证或复印件；<br><br>\r\n3、承租房屋家电、家具清点好。租房者在承租房屋时一定要清点好房屋内部设施如家电、家具等，并且在看房时检查一下家电的正常运作情况，家具的完好程度等，然后将其一一列入到清单内。最好注明如果出现故障时维修费用由谁来承担，责任划分不清。<br><br>\r\n\r\n租房过程中需要注意什么？<br><br>\r\n1、物业杂费等合同附件写清楚.双方达成协议，除了签署正规的《房屋租赁合同》之外，对于房屋内的设备、租赁期间的水、电、煤、气、有线电视、电话、物业维修基金等相关费用的结算与承担也要详细写清楚并且作为其合同附件收好，以免给自己带来不必要的麻烦。<br><br>\r\n2、房屋押金问题看明白。租房者在交纳房屋押金时要与业主协商好是押一付三、押二付三还是押二付四。因为当租房者合同期满要求退租时，房主可能会以房屋设施损坏或者其他藉口作为条件来苛扣租房者押金，造成租客不必要的损失。<br><br>\r\n3、根据自身条件谋求合适房屋。旺季租赁，租客很难在短时间内找到合适的房屋。因此，租客在租房时不应单一的寻求工作地点周边的房屋，也可根据自身需求，特别是在租金承受能力有限的情况下，只要交通便利，上下班时间不长，距离远一些的房屋也应列入选择租赁范围之内。PS：如果是成都需要租房的朋友，可以考虑成都本地知名公寓：同创公寓。清新简约的装修风格，深受年轻人的喜爱。贴心服务，只为给你带来更加舒适的租房体验。');
INSERT INTO `t_news` VALUES (6, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
INSERT INTO `t_news` VALUES (7, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
INSERT INTO `t_news` VALUES (8, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
INSERT INTO `t_news` VALUES (9, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
INSERT INTO `t_news` VALUES (10, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
INSERT INTO `t_news` VALUES (11, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
INSERT INTO `t_news` VALUES (12, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
INSERT INTO `t_news` VALUES (13, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
INSERT INTO `t_news` VALUES (14, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
INSERT INTO `t_news` VALUES (15, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
INSERT INTO `t_news` VALUES (16, '2021-03-13 23:25:01', '新闻标题新闻标题新闻标题新闻标题', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.', 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn\'t anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.');
COMMIT;

-- ----------------------------
-- Table structure for t_order
-- ----------------------------
DROP TABLE IF EXISTS `t_order`;
CREATE TABLE `t_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `customer_user_id` bigint NOT NULL COMMENT '租客用户ID',
  `owner_user_id` bigint NOT NULL COMMENT '房东用户ID',
  `status` int NOT NULL COMMENT '订单状态：-2待签合同，-1待付款，0生效中，1已到期，-3租客已取消',
  `house_id` bigint NOT NULL COMMENT '房子ID',
  `month_rent` int NOT NULL COMMENT '月租金',
  `day_num` int NOT NULL COMMENT '租住日数',
  `total_amount` int NOT NULL COMMENT '总金额',
  `start_date` datetime DEFAULT NULL COMMENT '开始日期',
  `end_date` datetime DEFAULT NULL COMMENT '结束日期',
  PRIMARY KEY (`id`),
  KEY `owner_user_id` (`owner_user_id`) USING BTREE,
  KEY `customer_user_id` (`customer_user_id`) USING BTREE,
  KEY `create_time` (`create_time`) USING BTREE,
  KEY `house_id` (`house_id`),
  CONSTRAINT `t_order_ibfk_1` FOREIGN KEY (`owner_user_id`) REFERENCES `t_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `t_order_ibfk_2` FOREIGN KEY (`customer_user_id`) REFERENCES `t_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `t_order_ibfk_3` FOREIGN KEY (`house_id`) REFERENCES `t_house` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of t_order
-- ----------------------------
BEGIN;
INSERT INTO `t_order` VALUES (1, '2021-03-14 18:16:29', 1001, 1000, -2, 116, 8800, 31, 9083, '2021-03-14 18:16:29', '2021-04-14 00:00:00');
INSERT INTO `t_order` VALUES (2, '2021-03-14 18:16:59', 1001, 1000, -2, 112, 9800, 20, 6520, '2021-03-14 18:16:59', '2021-04-03 00:00:00');
INSERT INTO `t_order` VALUES (3, '2021-03-14 18:17:24', 1001, 1000, -3, 113, 9800, 18, 5868, '2021-03-14 18:17:24', '2021-04-01 00:00:00');
INSERT INTO `t_order` VALUES (4, '2021-03-14 18:30:45', 1001, 1000, -2, 112, 9800, 18, 5868, '2021-03-14 18:30:45', '2021-04-01 00:00:00');
INSERT INTO `t_order` VALUES (5, '2021-03-14 18:30:47', 1001, 1000, -1, 112, 9800, 18, 5868, '2021-03-14 18:30:47', '2021-04-01 00:00:00');
INSERT INTO `t_order` VALUES (6, '2021-03-14 18:43:36', 1001, 1000, 1, 112, 9800, 0, 0, '2021-03-14 18:43:36', '2021-03-14 21:36:34');
INSERT INTO `t_order` VALUES (7, '2021-03-14 19:48:40', 1001, 1000, 1, 42, 2800, 19, 1767, '2021-03-14 19:48:40', '2021-04-02 00:00:00');
INSERT INTO `t_order` VALUES (8, '2021-03-14 19:51:54', 1005, 1000, 0, 44, 2400, 412, 32960, '2021-03-14 19:51:54', '2022-04-30 00:00:00');
INSERT INTO `t_order` VALUES (9, '2021-03-15 10:34:18', 1001, 1, 1, 120, 8000, 0, 0, '2021-03-15 10:34:18', '2021-03-15 10:34:42');
INSERT INTO `t_order` VALUES (10, '2021-03-15 10:52:13', 1003, 1000, 0, 117, 9800, 1482, 483132, '2021-03-15 10:52:13', '2025-04-05 00:00:00');
INSERT INTO `t_order` VALUES (11, '2021-03-15 10:55:54', 1006, 1000, 0, 4, 1800, 956, 57360, '2021-03-15 10:55:54', '2023-10-27 00:00:00');
INSERT INTO `t_order` VALUES (12, '2021-03-15 11:06:32', 1004, 1000, 1, 2, 2200, -336, -24528, '2021-03-15 11:06:32', '2022-02-14 22:56:57');
COMMIT;

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `create_time` datetime NOT NULL COMMENT '注册时间',
  `user_name` varchar(30) NOT NULL COMMENT '用户名/账号',
  `user_display_name` varchar(30) NOT NULL COMMENT '姓名',
  `phone` varchar(20) NOT NULL COMMENT '手机号',
  `email` varchar(20) NOT NULL COMMENT '电子邮箱',
  `user_pass` varchar(100) NOT NULL COMMENT '密码',
  `id_card` varchar(30) DEFAULT NULL COMMENT '身份证',
  `user_avatar` varchar(100) DEFAULT NULL COMMENT '头像',
  `user_desc` varchar(200) DEFAULT NULL COMMENT '个人描述',
  `status` int NOT NULL DEFAULT '0' COMMENT '状态：1正常，0禁用',
  `role` varchar(20) NOT NULL COMMENT '角色，管理员admin/房东owner/租客customer',
  `sex` varchar(20) DEFAULT NULL COMMENT '性别',
  `hobby` varchar(200) DEFAULT NULL COMMENT '业务爱好',
  `job` varchar(100) DEFAULT NULL COMMENT '职业',
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_name` (`user_name`) USING BTREE,
  KEY `create_time` (`create_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1010 DEFAULT CHARSET=utf8mb3;

-- ----------------------------
-- Records of t_user
-- ----------------------------
BEGIN;
INSERT INTO `t_user` VALUES (1, '2021-03-13 19:34:54', 'admin', '管理员', '13512344321', '847064370@qq.com', '123456', '1111111', '/assets/img/default-avatar.jpg', '我是管理员用户哦，服务大家', 0, 'admin', '男', '游泳,跑步', '互联网/计算机');
INSERT INTO `t_user` VALUES (1000, '2021-03-13 19:34:54', 'mayun', '马昀', '13512344322', '847064370@qq.com', '123456', '11111111222', '/assets/img/default-avatar.jpg', '我是马芸，不是那个马云哦，我是一个房东', 0, 'owner', '男', '游泳,跑步', '互联网/计算机');
INSERT INTO `t_user` VALUES (1001, '2021-03-13 19:34:54', 'zhangsan', '张三', '13512224322', '847064370@qq.com', '123456', '11111111222', '/assets/img/default-avatar.jpg', '我是张三，一个在找房子的年轻人', 0, 'customer', '男', '游泳,跑步', '互联网/计算机');
INSERT INTO `t_user` VALUES (1002, '2021-03-14 09:35:16', 'hanxin2', '韩信', '13512341234', '847064370@qq.com', '123456', NULL, '/assets/img/default-avatar.jpg', NULL, 0, 'customer', '男', '游泳,跑步', '互联网/计算机');
INSERT INTO `t_user` VALUES (1003, '2021-03-14 19:49:37', 'lisi', '李四', '13412346789', '847064370@qq.com', '123456', NULL, '/assets/img/default-avatar.jpg', NULL, 0, 'customer', '男', '游泳,跑步', '互联网/计算机');
INSERT INTO `t_user` VALUES (1004, '2021-03-14 19:49:57', 'wangwu', '王五', '13211112222', '847064370@qq.com', '123456', NULL, '/assets/img/default-avatar.jpg', NULL, 0, 'customer', '男', '游泳,跑步', '互联网/计算机');
INSERT INTO `t_user` VALUES (1005, '2021-03-14 19:50:27', 'zhouyun', '周韵', '13512335566', '847064370@qq.com', '123456', '123123123122199', '/assets/img/default-avatar.jpg', '', 0, 'customer', '女', '游泳,跑步', '文化/传媒');
INSERT INTO `t_user` VALUES (1006, '2021-03-14 19:49:37', 'tom', '汤姆', '13412346789', '847064370@qq.com', '123456', '123123123122122', '/assets/img/default-avatar.jpg', '', 0, 'customer', '男', '游泳,跑步,游戏', '互联网/计算机');
INSERT INTO `t_user` VALUES (1007, '2021-03-14 19:49:57', 'jerry', '杰瑞', '13211112222', '847064370@qq.com', '123456', NULL, '/assets/img/default-avatar.jpg', NULL, 0, 'customer', '男', '游泳,跑步', '互联网/计算机');
INSERT INTO `t_user` VALUES (1008, '2021-03-14 19:50:27', 'frank', '法兰克', '13512335566', '847064370@qq.com', '123456', '123123123122199', '/assets/img/default-avatar.jpg', '', 0, 'customer', '女', '游泳,跑步', '文化/传媒');
INSERT INTO `t_user` VALUES (1009, '2022-02-14 22:57:49', 'CHEN', 'CHEN', '18370093079', '18370093079@qq.com', '123456', '', '/assets/img/default-avatar.jpg', '还没有填写！', 0, 'customer', '保密', '还没有填写！', '其他');
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
