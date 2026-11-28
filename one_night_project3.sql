/*
 Navicat Premium Dump SQL

 Source Server         : MySQL
 Source Server Type    : MySQL
 Source Server Version : 100432 (10.4.32-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : one_night_project

 Target Server Type    : MySQL
 Target Server Version : 100432 (10.4.32-MariaDB)
 File Encoding         : 65001

 Date: 03/07/2026 11:22:18
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for brands
-- ----------------------------
DROP TABLE IF EXISTS `brands`;
CREATE TABLE `brands`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of brands
-- ----------------------------
INSERT INTO `brands` VALUES (1, 'Handmade Việt');
INSERT INTO `brands` VALUES (2, 'Artisan Craft');
INSERT INTO `brands` VALUES (3, 'Mộc Handmade');
INSERT INTO `brands` VALUES (4, 'Thổ Cẩm Việt');
INSERT INTO `brands` VALUES (5, 'Bamboo & Wood');

-- ----------------------------
-- Table structure for cart_item_customizations
-- ----------------------------
DROP TABLE IF EXISTS `cart_item_customizations`;
CREATE TABLE `cart_item_customizations`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cart_item_id` bigint NOT NULL,
  `field_id` bigint NOT NULL,
  `option_id` bigint NULL DEFAULT NULL,
  `text_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `extra_price` decimal(38, 2) NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_cart_customize_field`(`field_id` ASC) USING BTREE,
  INDEX `fk_cart_customize_option`(`option_id` ASC) USING BTREE,
  INDEX `idx_cart_customize_item`(`cart_item_id` ASC) USING BTREE,
  CONSTRAINT `fk_cart_customize_field` FOREIGN KEY (`field_id`) REFERENCES `custom_fields` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_cart_customize_item` FOREIGN KEY (`cart_item_id`) REFERENCES `cart_items` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_cart_customize_option` FOREIGN KEY (`option_id`) REFERENCES `custom_field_options` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cart_item_customizations
-- ----------------------------
INSERT INTO `cart_item_customizations` VALUES (10, 28, 35, 91, NULL, 15000.00, '2026-07-03 10:01:17');
INSERT INTO `cart_item_customizations` VALUES (11, 28, 36, 93, NULL, 0.00, '2026-07-03 10:01:17');
INSERT INTO `cart_item_customizations` VALUES (12, 28, 37, 96, NULL, 0.00, '2026-07-03 10:01:17');
INSERT INTO `cart_item_customizations` VALUES (13, 28, 38, NULL, 'hoa', 0.00, '2026-07-03 10:01:17');
INSERT INTO `cart_item_customizations` VALUES (14, 28, 39, 98, NULL, 12000.00, '2026-07-03 10:01:17');

-- ----------------------------
-- Table structure for cart_items
-- ----------------------------
DROP TABLE IF EXISTS `cart_items`;
CREATE TABLE `cart_items`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cart_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL DEFAULT 1,
  `is_customized` tinyint(1) NOT NULL DEFAULT 0,
  `customization_price` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `customized` bit(1) NOT NULL,
  `discount_amount` decimal(38, 2) NOT NULL,
  `original_price` decimal(38, 2) NOT NULL,
  `price_custom_product` decimal(38, 2) NOT NULL,
  `promotion_id` bigint NULL DEFAULT NULL,
  `promotion_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `unit_price` decimal(38, 2) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_cart_item_cart`(`cart_id` ASC) USING BTREE,
  INDEX `idx_cart_item_product`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_cart_item_cart` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_cart_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 29 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cart_items
-- ----------------------------
INSERT INTO `cart_items` VALUES (15, 3, 51, 4, 0, 0.00, b'0', 0.00, 350000.00, 0.00, NULL, NULL, 350000.00);
INSERT INTO `cart_items` VALUES (16, 3, 52, 1, 0, 0.00, b'0', 0.00, 120000.00, 0.00, NULL, NULL, 120000.00);
INSERT INTO `cart_items` VALUES (25, 1, 57, 1, 0, 0.00, b'0', 70000.00, 450000.00, 0.00, 12, 'Giảm 70K Giá sách gỗ mini', 380000.00);
INSERT INTO `cart_items` VALUES (26, 1, 52, 3, 0, 0.00, b'0', 20000.00, 120000.00, 0.00, 7, 'Giảm 20K Bát gỗ thủ công', 100000.00);
INSERT INTO `cart_items` VALUES (27, 1, 51, 1, 0, 0.00, b'0', 52500.00, 350000.00, 0.00, 6, 'Giảm 15% Áo len đan tay', 297500.00);
INSERT INTO `cart_items` VALUES (28, 1, 58, 1, 0, 0.00, b'1', 27000.00, 180000.00, 27000.00, 13, 'Giảm 15% Giỏ xách len đan tay', 180000.00);

-- ----------------------------
-- Table structure for carts
-- ----------------------------
DROP TABLE IF EXISTS `carts`;
CREATE TABLE `carts`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `status` enum('ACTIVE','ABANDONED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_cart_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_cart_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_cart_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of carts
-- ----------------------------
INSERT INTO `carts` VALUES (1, 4, 'ACTIVE', '2026-06-20 00:00:00', '2026-06-27 00:00:00');
INSERT INTO `carts` VALUES (2, 5, 'ACTIVE', '2026-06-21 00:00:00', '2026-06-27 00:00:00');
INSERT INTO `carts` VALUES (3, 6, 'ABANDONED', '2026-06-15 00:00:00', '2026-06-20 00:00:00');
INSERT INTO `carts` VALUES (4, 1, 'ACTIVE', '2026-07-02 23:46:30', '2026-07-02 23:46:30');

-- ----------------------------
-- Table structure for categories
-- ----------------------------
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_category_parent`(`parent_id` ASC) USING BTREE,
  CONSTRAINT `fk_category_parent` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of categories
-- ----------------------------
INSERT INTO `categories` VALUES (1, 'Trang sức handmade', NULL);
INSERT INTO `categories` VALUES (2, 'Đồ gỗ thủ công', NULL);
INSERT INTO `categories` VALUES (3, 'Thổ cẩm & Dệt may', NULL);
INSERT INTO `categories` VALUES (4, 'Đồ trang trí', NULL);
INSERT INTO `categories` VALUES (5, 'Vòng tay', 1);
INSERT INTO `categories` VALUES (6, 'Móc khóa', 1);
INSERT INTO `categories` VALUES (7, 'Hộp gỗ', 2);
INSERT INTO `categories` VALUES (8, 'Túi thổ cẩm', 3);

-- ----------------------------
-- Table structure for comments
-- ----------------------------
DROP TABLE IF EXISTS `comments`;
CREATE TABLE `comments`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `parent_id` bigint NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `status` enum('VISIBLE','HIDDEN') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VISIBLE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_comment_product`(`product_id` ASC) USING BTREE,
  INDEX `idx_comment_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_comment_parent`(`parent_id` ASC) USING BTREE,
  CONSTRAINT `fk_comment_parent` FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_comment_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_comment_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of comments
-- ----------------------------

-- ----------------------------
-- Table structure for custom_field_options
-- ----------------------------
DROP TABLE IF EXISTS `custom_field_options`;
CREATE TABLE `custom_field_options`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `field_id` bigint NOT NULL,
  `label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `extra_price` decimal(38, 2) NULL DEFAULT NULL,
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_custom_option_field`(`field_id` ASC) USING BTREE,
  CONSTRAINT `fk_custom_option_field` FOREIGN KEY (`field_id`) REFERENCES `custom_fields` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of custom_field_options
-- ----------------------------
INSERT INTO `custom_field_options` VALUES (81, 31, 'Gỗ thông', 'pine', 0.00, NULL, 1, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (82, 31, 'Gỗ sồi', 'oak', 30000.00, NULL, 2, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (83, 31, 'Gỗ óc chó', 'walnut', 60000.00, NULL, 3, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (84, 32, '12 cm', 'd12', 0.00, NULL, 1, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (85, 32, '16 cm', 'd16', 25000.00, NULL, 2, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (86, 32, '20 cm', 'd20', 50000.00, NULL, 3, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (87, 34, 'Đánh bóng sáp ong', 'wax_polish', 20000.00, NULL, 1, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (88, 34, 'Hộp quà kèm thiệp', 'gift_box', 35000.00, NULL, 2, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (89, 35, 'Be kem', 'beige', 0.00, NULL, 1, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (90, 35, 'Nâu đất', 'earth_brown', 0.00, NULL, 2, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (91, 35, 'Xanh pastel', 'pastel_blue', 15000.00, NULL, 3, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (92, 35, 'Hồng ruốc', 'dusty_pink', 15000.00, NULL, 4, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (93, 36, 'Nhỏ (20 cm)', 'small', 0.00, NULL, 1, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (94, 36, 'Vừa (28 cm)', 'medium', 30000.00, NULL, 2, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (95, 36, 'Lớn (35 cm)', 'large', 60000.00, NULL, 3, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (96, 37, 'Quai len đan', 'yarn_handle', 0.00, NULL, 1, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (97, 37, 'Quai da tổng hợp', 'leather_handle', 40000.00, NULL, 2, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (98, 39, 'Charm treo trang trí', 'deco_charm', 12000.00, NULL, 1, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_field_options` VALUES (99, 39, 'Túi vải lót bên trong', 'inner_lining', 25000.00, NULL, 2, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');

-- ----------------------------
-- Table structure for custom_fields
-- ----------------------------
DROP TABLE IF EXISTS `custom_fields`;
CREATE TABLE `custom_fields`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `field_type` enum('TEXT','TEXTAREA','SELECT','CHECKBOX','RADIO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `required` tinyint(1) NOT NULL DEFAULT 0,
  `placeholder` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `min_length` int NULL DEFAULT NULL,
  `max_length` int NULL DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_custom_field_product`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_custom_field_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 40 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of custom_fields
-- ----------------------------
INSERT INTO `custom_fields` VALUES (31, 52, 'Loại gỗ', 'Chọn loại gỗ chế tác bát', 'RADIO', 1, NULL, NULL, NULL, 1, 1, '2026-07-03 09:57:23', '2026-07-03 09:57:23');
INSERT INTO `custom_fields` VALUES (32, 52, 'Đường kính', 'Chọn kích thước đường kính bát', 'SELECT', 1, NULL, NULL, NULL, 2, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_fields` VALUES (33, 52, 'Khắc tên / lời chúc', 'Nhập chữ muốn khắc dưới đáy bát (miễn phí)', 'TEXT', 0, 'Ví dụ: Gia đình An Khang', NULL, 30, 3, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_fields` VALUES (34, 52, 'Dịch vụ thêm', 'Chọn các dịch vụ kèm theo (có thể chọn nhiều)', 'CHECKBOX', 0, NULL, NULL, NULL, 4, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_fields` VALUES (35, 58, 'Màu len chủ đạo', 'Chọn màu len cho giỏ', 'RADIO', 1, NULL, NULL, NULL, 1, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_fields` VALUES (36, 58, 'Kích thước', 'Chọn kích thước giỏ', 'SELECT', 1, NULL, NULL, NULL, 2, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_fields` VALUES (37, 58, 'Kiểu quai', 'Chọn kiểu quai xách', 'RADIO', 0, NULL, NULL, NULL, 3, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_fields` VALUES (38, 58, 'Thêu tên', 'Nhập tên/chữ muốn thêu lên giỏ (miễn phí)', 'TEXT', 0, 'Ví dụ: Mẹ Yêu', NULL, 20, 4, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');
INSERT INTO `custom_fields` VALUES (39, 58, 'Phụ kiện kèm', 'Chọn phụ kiện đi kèm (có thể chọn nhiều)', 'CHECKBOX', 0, NULL, NULL, NULL, 5, 1, '2026-07-03 09:57:24', '2026-07-03 09:57:24');

-- ----------------------------
-- Table structure for email_verifications
-- ----------------------------
DROP TABLE IF EXISTS `email_verifications`;
CREATE TABLE `email_verifications`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expired_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_email_verification_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_email_verification_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of email_verifications
-- ----------------------------
INSERT INTO `email_verifications` VALUES (1, 4, 'token_verify_001', '2026-02-15 00:00:00', 1);
INSERT INTO `email_verifications` VALUES (2, 5, 'token_verify_002', '2026-02-20 00:00:00', 1);
INSERT INTO `email_verifications` VALUES (3, 6, 'token_verify_003', '2026-03-01 00:00:00', 1);
INSERT INTO `email_verifications` VALUES (4, 1, 'token_verify_admin', '2026-01-15 00:00:00', 1);
INSERT INTO `email_verifications` VALUES (5, 2, 'token_verify_seller1', '2026-01-20 00:00:00', 1);
INSERT INTO `email_verifications` VALUES (6, 3, 'token_verify_seller2', '2026-01-25 00:00:00', 1);

-- ----------------------------
-- Table structure for flyway_schema_history
-- ----------------------------
DROP TABLE IF EXISTS `flyway_schema_history`;
CREATE TABLE `flyway_schema_history`  (
  `installed_rank` int NOT NULL,
  `version` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `script` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `checksum` int NULL DEFAULT NULL,
  `installed_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `installed_on` timestamp NOT NULL DEFAULT current_timestamp(),
  `execution_time` int NOT NULL,
  `success` tinyint(1) NOT NULL,
  PRIMARY KEY (`installed_rank`) USING BTREE,
  INDEX `flyway_schema_history_s_idx`(`success` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flyway_schema_history
-- ----------------------------
INSERT INTO `flyway_schema_history` VALUES (1, '1', 'DATABASE SCHEMA', 'SQL', 'V1__DATABASE_SCHEMA.sql', 1761797383, 'root', '2026-07-02 20:04:14', 368, 1);

-- ----------------------------
-- Table structure for oauth_accounts
-- ----------------------------
DROP TABLE IF EXISTS `oauth_accounts`;
CREATE TABLE `oauth_accounts`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `provider` enum('GOOGLE','FACEBOOK') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_oauth_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_oauth_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of oauth_accounts
-- ----------------------------
INSERT INTO `oauth_accounts` VALUES (1, 4, 'GOOGLE', 'google_user_12345');
INSERT INTO `oauth_accounts` VALUES (2, 5, 'FACEBOOK', 'fb_user_67890');
INSERT INTO `oauth_accounts` VALUES (3, 6, 'GOOGLE', 'google_user_67890');

-- ----------------------------
-- Table structure for order_item_customizations
-- ----------------------------
DROP TABLE IF EXISTS `order_item_customizations`;
CREATE TABLE `order_item_customizations`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_item_id` bigint NOT NULL,
  `field_id` bigint NOT NULL,
  `option_id` bigint NULL DEFAULT NULL,
  `text_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `extra_price` decimal(38, 2) NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_order_customize_field`(`field_id` ASC) USING BTREE,
  INDEX `fk_order_customize_option`(`option_id` ASC) USING BTREE,
  INDEX `idx_order_customize_item`(`order_item_id` ASC) USING BTREE,
  CONSTRAINT `fk_order_customize_field` FOREIGN KEY (`field_id`) REFERENCES `custom_fields` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_order_customize_item` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_order_customize_option` FOREIGN KEY (`option_id`) REFERENCES `custom_field_options` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_item_customizations
-- ----------------------------
INSERT INTO `order_item_customizations` VALUES (20, 44, 35, 91, NULL, 15000.00, '2026-07-03 10:33:31');
INSERT INTO `order_item_customizations` VALUES (21, 44, 36, 93, NULL, 0.00, '2026-07-03 10:33:31');
INSERT INTO `order_item_customizations` VALUES (22, 44, 37, 96, NULL, 0.00, '2026-07-03 10:33:31');
INSERT INTO `order_item_customizations` VALUES (23, 44, 38, NULL, 'hoa', 0.00, '2026-07-03 10:33:31');
INSERT INTO `order_item_customizations` VALUES (24, 44, 39, 98, NULL, 12000.00, '2026-07-03 10:33:31');

-- ----------------------------
-- Table structure for order_items
-- ----------------------------
DROP TABLE IF EXISTS `order_items`;
CREATE TABLE `order_items`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(38, 2) NOT NULL,
  `is_customized` tinyint(1) NOT NULL DEFAULT 0,
  `customization_price` decimal(38, 2) NULL DEFAULT NULL,
  `discount_amount` decimal(38, 2) NULL DEFAULT NULL,
  `discount_price` decimal(38, 2) NULL DEFAULT NULL,
  `original_price` decimal(38, 2) NULL DEFAULT NULL,
  `promotion_id` bigint NULL DEFAULT NULL,
  `promotion_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_item_order`(`order_id` ASC) USING BTREE,
  INDEX `idx_order_item_product`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_order_item_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 45 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_items
-- ----------------------------
INSERT INTO `order_items` VALUES (26, 8, 57, 1, 450000.00, 0, 0.00, 0.00, 450000.00, 450000.00, NULL, NULL);
INSERT INTO `order_items` VALUES (27, 8, 56, 1, 250000.00, 0, 0.00, 0.00, 250000.00, 250000.00, NULL, NULL);
INSERT INTO `order_items` VALUES (28, 8, 52, 1, 120000.00, 0, 0.00, 0.00, 120000.00, 120000.00, NULL, NULL);
INSERT INTO `order_items` VALUES (29, 8, 53, 1, 45000.00, 0, 0.00, 0.00, 45000.00, 45000.00, NULL, NULL);
INSERT INTO `order_items` VALUES (30, 8, 55, 1, 35000.00, 0, 0.00, 0.00, 35000.00, 35000.00, NULL, NULL);
INSERT INTO `order_items` VALUES (31, 8, 59, 1, 220000.00, 0, 0.00, 0.00, 220000.00, 220000.00, NULL, NULL);
INSERT INTO `order_items` VALUES (32, 8, 58, 1, 153000.00, 0, 0.00, 27000.00, 153000.00, 180000.00, 13, 'Giảm 15% Giỏ xách len đan tay');
INSERT INTO `order_items` VALUES (41, 9, 57, 1, 380000.00, 0, 0.00, 70000.00, 380000.00, 450000.00, 12, 'Giảm 70K Giá sách gỗ mini');
INSERT INTO `order_items` VALUES (42, 9, 52, 3, 100000.00, 0, 0.00, 20000.00, 100000.00, 120000.00, 7, 'Giảm 20K Bát gỗ thủ công');
INSERT INTO `order_items` VALUES (43, 9, 51, 1, 297500.00, 0, 0.00, 52500.00, 297500.00, 350000.00, 6, 'Giảm 15% Áo len đan tay');
INSERT INTO `order_items` VALUES (44, 9, 58, 1, 180000.00, 1, 27000.00, 27000.00, 180000.00, 180000.00, 13, 'Giảm 15% Giỏ xách len đan tay');

-- ----------------------------
-- Table structure for order_status_history
-- ----------------------------
DROP TABLE IF EXISTS `order_status_history`;
CREATE TABLE `order_status_history`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `old_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `new_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `changed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_status_history_order`(`order_id` ASC) USING BTREE,
  CONSTRAINT `fk_order_status_history` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_status_history
-- ----------------------------

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `total_price` decimal(18, 2) NOT NULL,
  `status` enum('PENDING','CONFIRMED','SHIPPED','COMPLETED','CANCELLED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `payment_status` enum('UNPAID','PARTIALLY_PAID','PAID','REFUNDED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UNPAID',
  `paid_amount` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `remaining_amount` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `shipping_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `receiver_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `receiver_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_code`(`order_code` ASC) USING BTREE,
  INDEX `idx_order_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (1, 'DH202606001', 4, 850000.00, 'COMPLETED', 'PAID', 850000.00, 0.00, '123 Đường Lê Lợi, Quận 1, TP.HCM', 'Lê Văn C', '0901000004', '2026-06-01 00:00:00', '2026-06-05 00:00:00', NULL);
INSERT INTO `orders` VALUES (2, 'DH202606002', 4, 580000.00, 'SHIPPED', 'PAID', 580000.00, 0.00, '456 Đường Nguyễn Trãi, Quận 5, TP.HCM', 'Lê Văn C', '0901000004', '2026-06-10 00:00:00', '2026-06-27 00:00:00', NULL);
INSERT INTO `orders` VALUES (3, 'DH202606003', 5, 720000.00, 'CONFIRMED', 'UNPAID', 0.00, 720000.00, '789 Đường Võ Thị Sáu, Quận 3, TP.HCM', 'Phạm Thị D', '0901000005', '2026-06-15 00:00:00', '2026-06-16 00:00:00', NULL);
INSERT INTO `orders` VALUES (4, 'DH202606004', 6, 380000.00, 'PENDING', 'UNPAID', 0.00, 380000.00, '321 Đường Lý Tự Trọng, Quận 1, TP.HCM', 'Hoàng Văn E', '0901000006', '2026-06-20 00:00:00', '2026-06-20 00:00:00', NULL);
INSERT INTO `orders` VALUES (5, 'DH202606005', 5, 260000.00, 'CANCELLED', 'REFUNDED', 260000.00, 0.00, '789 Đường Võ Thị Sáu, Quận 3, TP.HCM', 'Phạm Thị D', '0901000005', '2026-06-05 00:00:00', '2026-06-08 00:00:00', '2026-06-08 00:00:00');
INSERT INTO `orders` VALUES (6, 'DH202606006', 4, 790000.00, 'COMPLETED', 'PAID', 790000.00, 0.00, '123 Đường Lê Lợi, Quận 1, TP.HCM', 'Lê Văn C', '0901000004', '2026-06-18 00:00:00', '2026-06-22 00:00:00', NULL);
INSERT INTO `orders` VALUES (7, 'DH202606007', 5, 380000.00, 'PENDING', 'UNPAID', 0.00, 380000.00, '789 Đường Võ Thị Sáu, Quận 3, TP.HCM', 'Phạm Thị D', '0901000005', '2026-06-25 00:00:00', '2026-06-25 00:00:00', NULL);
INSERT INTO `orders` VALUES (8, 'ORD202607030846249959625', 4, 1273000.00, 'CONFIRMED', 'UNPAID', 0.00, 1273000.00, 'kha a', 'Nguyen KHanh', '039746274', '2026-07-03 08:46:24', '2026-07-03 09:19:37', NULL);
INSERT INTO `orders` VALUES (9, 'ORD202607031001466321842', 4, 1184500.00, 'PENDING', 'UNPAID', 0.00, 1184500.00, 'kha a xin', 'ng kha 29', '0428489124', '2026-07-03 10:01:46', '2026-07-03 10:01:46', NULL);

-- ----------------------------
-- Table structure for password_resets
-- ----------------------------
DROP TABLE IF EXISTS `password_resets`;
CREATE TABLE `password_resets`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expired_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_password_reset_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_password_reset_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of password_resets
-- ----------------------------
INSERT INTO `password_resets` VALUES (1, 4, 'reset_token_001', '2026-06-30 00:00:00');
INSERT INTO `password_resets` VALUES (2, 5, 'reset_token_002', '2026-07-01 00:00:00');

-- ----------------------------
-- Table structure for payment_history
-- ----------------------------
DROP TABLE IF EXISTS `payment_history`;
CREATE TABLE `payment_history`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `payment_id` bigint NOT NULL,
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_payment_history_payment`(`payment_id` ASC) USING BTREE,
  CONSTRAINT `fk_payment_history` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of payment_history
-- ----------------------------
INSERT INTO `payment_history` VALUES (1, 1, 'CREATE', 'Tạo thanh toán VNPAY', '2026-06-01 10:25:00');
INSERT INTO `payment_history` VALUES (2, 1, 'SUCCESS', 'Thanh toán thành công', '2026-06-01 10:30:00');
INSERT INTO `payment_history` VALUES (3, 2, 'CREATE', 'Tạo thanh toán MOMO', '2026-06-10 09:10:00');
INSERT INTO `payment_history` VALUES (4, 2, 'SUCCESS', 'Thanh toán thành công', '2026-06-10 09:15:00');
INSERT INTO `payment_history` VALUES (5, 3, 'CREATE', 'Tạo thanh toán COD', '2026-06-06 14:00:00');
INSERT INTO `payment_history` VALUES (6, 3, 'REFUNDED', 'Hoàn tiền đơn hàng', '2026-06-08 11:00:00');
INSERT INTO `payment_history` VALUES (7, 4, 'CREATE', 'Tạo thanh toán ZALOPAY', '2026-06-18 15:15:00');
INSERT INTO `payment_history` VALUES (8, 4, 'SUCCESS', 'Thanh toán thành công', '2026-06-18 15:20:00');

-- ----------------------------
-- Table structure for payments
-- ----------------------------
DROP TABLE IF EXISTS `payments`;
CREATE TABLE `payments`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `payment_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `method` enum('VNPAY','MOMO','ZALOPAY','COD') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` enum('PENDING','SUCCESS','FAIL','CANCELLED','REFUNDED','PARTIAL_REFUND','EXPIRED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `transaction_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `amount` decimal(18, 2) NULL DEFAULT NULL,
  `paid_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `payment_code`(`payment_code` ASC) USING BTREE,
  INDEX `idx_payment_order`(`order_id` ASC) USING BTREE,
  CONSTRAINT `fk_payment_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of payments
-- ----------------------------
INSERT INTO `payments` VALUES (1, 1, 'PAY202606001', 'VNPAY', 'SUCCESS', 'VNPAY_202606001', 850000.00, '2026-06-01 10:30:00', '2026-06-01 10:25:00', '2026-06-01 10:30:00');
INSERT INTO `payments` VALUES (2, 2, 'PAY202606002', 'MOMO', 'SUCCESS', 'MOMO_202606002', 580000.00, '2026-06-10 09:15:00', '2026-06-10 09:10:00', '2026-06-10 09:15:00');
INSERT INTO `payments` VALUES (3, 5, 'PAY202606005', 'COD', 'REFUNDED', 'COD_202606005', 260000.00, '2026-06-06 14:00:00', '2026-06-06 14:00:00', '2026-06-08 11:00:00');
INSERT INTO `payments` VALUES (4, 6, 'PAY202606006', 'ZALOPAY', 'SUCCESS', 'ZALOPAY_202606006', 790000.00, '2026-06-18 15:20:00', '2026-06-18 15:15:00', '2026-06-18 15:20:00');
INSERT INTO `payments` VALUES (5, 8, 'PAY_1783044684240', 'COD', 'PENDING', NULL, 1273000.00, NULL, '2026-07-03 09:11:24', '2026-07-03 09:19:37');
INSERT INTO `payments` VALUES (6, 9, 'PAY_1783047714215', 'COD', 'PENDING', NULL, 16200.00, NULL, '2026-07-03 10:01:54', '2026-07-03 10:02:22');

-- ----------------------------
-- Table structure for product_images
-- ----------------------------
DROP TABLE IF EXISTS `product_images`;
CREATE TABLE `product_images`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `public_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_product_image_product`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_product_image` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 73 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_images
-- ----------------------------
INSERT INTO `product_images` VALUES (49, 51, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009362/ssbfogba7witmdm8bd1n.jpg', NULL);
INSERT INTO `product_images` VALUES (50, 52, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009404/es6reabowwxxtaaeavan.jpg', NULL);
INSERT INTO `product_images` VALUES (51, 53, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009442/bldvbpajdqx9in0ce7fe.jpg', NULL);
INSERT INTO `product_images` VALUES (52, 54, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009624/etc9fhwor2imdpktrdpa.jpg', NULL);
INSERT INTO `product_images` VALUES (53, 55, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009695/iy0obvhax0top5sm2jio.jpg', NULL);
INSERT INTO `product_images` VALUES (54, 56, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009741/lpvbhcsljxhuwg5jomu9.jpg', NULL);
INSERT INTO `product_images` VALUES (55, 57, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009839/tclwlrhisgmqfuikqatf.jpg', NULL);
INSERT INTO `product_images` VALUES (56, 57, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009841/ey5p6hoelllxbjlwxjw0.webp', NULL);
INSERT INTO `product_images` VALUES (57, 57, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009843/udncwp2mr5u3bibpccf1.jpg', NULL);
INSERT INTO `product_images` VALUES (58, 57, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009844/odskddfwvkwlliwanwcu.webp', NULL);
INSERT INTO `product_images` VALUES (59, 58, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009924/gzmycvsdia8kqwjoyofq.jpg', NULL);
INSERT INTO `product_images` VALUES (60, 58, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009926/m41dbyvsbeavhy28p4uv.webp', NULL);
INSERT INTO `product_images` VALUES (61, 59, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783009959/wo1o98rksv6kbkay1cga.jpg', NULL);
INSERT INTO `product_images` VALUES (62, 60, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783051743/aihngxps3s0zmahgrjp3.jpg', NULL);
INSERT INTO `product_images` VALUES (63, 61, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783051852/kosi8bpcffrzfd2aq4d6.jpg', NULL);
INSERT INTO `product_images` VALUES (64, 62, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783051894/ncrqlw5roopbsrtxixa6.jpg', NULL);
INSERT INTO `product_images` VALUES (65, 63, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783051928/oacnse7rauzs3dbluuym.jpg', NULL);
INSERT INTO `product_images` VALUES (66, 64, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783052390/m2yxc1ow46awvd7xdts0.jpg', NULL);
INSERT INTO `product_images` VALUES (67, 64, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783052392/ymfo8mk2uggsxr9tdjdj.jpg', NULL);
INSERT INTO `product_images` VALUES (68, 64, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783052395/qug2ndgdl7slhuyb1gsy.jpg', NULL);
INSERT INTO `product_images` VALUES (69, 65, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783052494/zcmfwazzffleowiufvud.webp', NULL);
INSERT INTO `product_images` VALUES (70, 65, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783052496/ha9p5hbayd1rf4osjmap.webp', NULL);
INSERT INTO `product_images` VALUES (71, 65, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783052500/x4uznoqbk2s4sqtzxiia.jpg', NULL);
INSERT INTO `product_images` VALUES (72, 65, 'https://res.cloudinary.com/dq231bpbf/image/upload/v1783052503/nohvpie0omxvpubel2zj.jpg', NULL);

-- ----------------------------
-- Table structure for product_views
-- ----------------------------
DROP TABLE IF EXISTS `product_views`;
CREATE TABLE `product_views`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `user_id` bigint NULL DEFAULT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_product_view_product`(`product_id` ASC) USING BTREE,
  INDEX `idx_product_view_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_product_view_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_product_view_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_views
-- ----------------------------

-- ----------------------------
-- Table structure for products
-- ----------------------------
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `price` decimal(38, 2) NOT NULL,
  `stock` int NOT NULL DEFAULT 0,
  `status` enum('ACTIVE','OUT_OF_STOCK','DISCONTINUED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `allow_customization` tinyint(1) NOT NULL DEFAULT 0,
  `brand_id` bigint NULL DEFAULT NULL,
  `category_id` bigint NULL DEFAULT NULL,
  `seller_id` bigint NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `discount_price` decimal(38, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_product_brand`(`brand_id` ASC) USING BTREE,
  INDEX `idx_product_category`(`category_id` ASC) USING BTREE,
  INDEX `idx_product_seller`(`seller_id` ASC) USING BTREE,
  CONSTRAINT `fk_product_brand` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_product_seller` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 66 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of products
-- ----------------------------
INSERT INTO `products` VALUES (51, 'Áo len đan tay handmade thời trang', 'Sản phẩm được đan hoàn toàn bằng tay với chất liệu len mềm mại, giữ ấm tốt và có thiết kế thời trang, độc đáo.', 350000.00, 31, 'ACTIVE', 0, NULL, 3, 2, '2026-07-02 23:22:26', '2026-07-02 23:39:16', NULL, NULL);
INSERT INTO `products` VALUES (52, 'Bát gỗ tự nhiên làm thủ công', 'Bát được chế tác từ gỗ nguyên khối, mài nhẵn mịn, an toàn cho sức khỏe và mang lại vẻ đẹp mộc mạc cho căn bếp.', 120000.00, 123, 'ACTIVE', 1, NULL, 2, 2, '2026-07-02 23:23:23', '2026-07-02 23:39:10', NULL, NULL);
INSERT INTO `products` VALUES (53, 'Chậu cây gỗ mini để bàn', 'Chậu trồng cây kích thước nhỏ gọn làm bằng gỗ, thích hợp trang trí bàn làm việc, ban công hoặc làm quà tặng.', 45000.00, 122, 'ACTIVE', 0, NULL, 4, 2, '2026-07-02 23:24:01', '2026-07-02 23:39:03', NULL, NULL);
INSERT INTO `products` VALUES (54, 'Đèn ngủ gỗ thủ công nghệ thuật', 'Đèn ngủ làm từ chất liệu gỗ tự nhiên, thiết kế cắt khắc tinh xảo tạo hiệu ứng ánh sáng ấm áp, thư giãn cho phòng ngủ.\n\n', 280000.00, 42, 'ACTIVE', 0, NULL, 2, 2, '2026-07-02 23:24:55', '2026-07-02 23:38:57', NULL, NULL);
INSERT INTO `products` VALUES (55, 'Đế giữ điện thoại bằng gỗ tiện lợi', 'Giá đỡ điện thoại nhỏ gọn, chắc chắn bằng gỗ giúp bạn thoải mái xem phim, làm việc mà không lo mỏi tay.', 35000.00, 123, 'ACTIVE', 0, NULL, 2, 2, '2026-07-02 23:28:14', '2026-07-02 23:38:52', NULL, NULL);
INSERT INTO `products` VALUES (56, 'Đồng hồ treo tường bằng gỗ vintage', 'Đồng hồ treo tường phong cách tối giản, làm từ gỗ tự nhiên chất lượng cao, vừa xem giờ vừa là điểm nhấn trang trí phòng khách.', 250000.00, 34, 'ACTIVE', 0, NULL, 4, 2, '2026-07-02 23:28:59', '2026-07-02 23:38:44', NULL, NULL);
INSERT INTO `products` VALUES (57, 'Giá sách gỗ đứng mini', 'Kệ sách đứng nhiều tầng bằng gỗ chắc chắn, giúp tối ưu không gian lưu trữ sách vở và đồ đạc ngăn nắp.', 450000.00, 34, 'ACTIVE', 0, NULL, 2, 2, '2026-07-02 23:30:38', '2026-07-02 23:38:40', NULL, NULL);
INSERT INTO `products` VALUES (58, 'Giỏ xách bằng len đan tay', 'Giỏ len được đan tỉ mỉ, thích hợp làm phụ kiện chụp ảnh, đi chơi hoặc đựng các vật dụng cá nhân nhỏ gọn.', 180000.00, 43, 'ACTIVE', 1, NULL, 3, 2, '2026-07-02 23:32:03', '2026-07-02 23:38:36', NULL, NULL);
INSERT INTO `products` VALUES (59, 'Gối tựa lưng bọc len đan tay', 'Gối tựa lưng hoặc ôm sofa với phần vỏ được đan từ len cao cấp, mang lại cảm giác êm ái và ấm cúng cho không gian sống.', 220000.00, 32, 'ACTIVE', 0, NULL, 3, 2, '2026-07-02 23:32:37', '2026-07-02 23:38:29', NULL, NULL);
INSERT INTO `products` VALUES (60, 'Hộp đựng bút bằng gỗ thủ công', 'Hộp cắm bút để bàn làm việc giúp sắp xếp bút thước gọn gàng, chất liệu gỗ sang trọng.', 85000.00, 43, 'ACTIVE', 0, NULL, 7, 2, '2026-07-03 11:09:02', '2026-07-03 11:10:43', NULL, NULL);
INSERT INTO `products` VALUES (61, 'Hộp gỗ đựng trang sức cao cấp', 'Hộp gỗ có nắp đậy, bên trong lót lụa mềm mại giúp bảo quản nhẫn, vòng tay và dây chuyền không bị trầy xước.', 195000.00, 43, 'ACTIVE', 0, NULL, 7, 2, '2026-07-03 11:10:22', '2026-07-03 11:10:22', NULL, NULL);
INSERT INTO `products` VALUES (62, 'Kệ gỗ treo tường phong cách mộc mạc', 'Kệ treo tường thiết kế tối giản, dễ lắp đặt, thích hợp để đồ trang trí, chậu cây nhỏ hoặc sách.', 150000.00, 38, 'ACTIVE', 0, NULL, 4, 2, '2026-07-03 11:11:34', '2026-07-03 11:11:34', NULL, NULL);
INSERT INTO `products` VALUES (63, 'Khăn choàng cổ len đan tay ấm áp', 'Khăn len giữ ấm cổ mùa đông được đan tay khéo léo với nhiều màu sắc nhã nhặn, dễ phối đồ.', 160000.00, 60, 'ACTIVE', 0, NULL, 3, 2, '2026-07-03 11:12:06', '2026-07-03 11:12:06', NULL, NULL);
INSERT INTO `products` VALUES (64, 'Nến thơm tinh dầu hoa khô', 'Nến thơm được làm từ sáp đậu nành tự nhiên, kết hợp với tinh dầu nguyên chất mang lại hương thơm thư giãn, dễ chịu. Bề mặt nến được trang trí tỉ mỉ bằng hoa khô tự nhiên, thích hợp làm quà tặng hoặc decor phòng.', 120000.00, 76, 'ACTIVE', 0, NULL, 4, 2, '2026-07-03 11:19:49', '2026-07-03 11:19:49', NULL, NULL);
INSERT INTO `products` VALUES (65, 'Túi xách sợi tre đan mây', 'Sản phẩm thời trang sinh thái được làm từ sợi tre và mây tự nhiên qua bàn tay khéo léo của các nghệ nhân. Túi có lót vải bên trong, quai xách chắc chắn, mang phong cách mộc mạc nhưng không kém phần thanh lịch.', 250000.00, 14, 'ACTIVE', 0, NULL, 3, 2, '2026-07-03 11:21:34', '2026-07-03 11:21:34', NULL, NULL);

-- ----------------------------
-- Table structure for promotions
-- ----------------------------
DROP TABLE IF EXISTS `promotions`;
CREATE TABLE `promotions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `active` bit(1) NULL DEFAULT NULL,
  `apply_type` enum('COUPON','PRODUCT') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_type` enum('FIXED_AMOUNT','PERCENTAGE') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_value` decimal(38, 2) NOT NULL,
  `end_date` datetime(6) NULL DEFAULT NULL,
  `max_discount_amount` decimal(38, 2) NULL DEFAULT NULL,
  `min_order_value` decimal(38, 2) NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `start_date` datetime(6) NULL DEFAULT NULL,
  `usage_limit` int NULL DEFAULT NULL,
  `used_count` int NULL DEFAULT NULL,
  `product_id` bigint NULL DEFAULT NULL,
  `seller_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK5ukm0jhih3cbin6dhkppos7ot`(`product_id` ASC) USING BTREE,
  INDEX `FK9vrkhuuy1gswl5q5aga654yca`(`seller_id` ASC) USING BTREE,
  CONSTRAINT `FK5ukm0jhih3cbin6dhkppos7ot` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `FK9vrkhuuy1gswl5q5aga654yca` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of promotions
-- ----------------------------
INSERT INTO `promotions` VALUES (6, b'1', 'PRODUCT', 'AOLEN15', 'PERCENTAGE', 15.00, '2026-09-30 23:59:59.000000', 60000.00, 300000.00, 'Giảm 15% Áo len đan tay', '2026-07-01 00:00:00.000000', 100, 0, 51, 2);
INSERT INTO `promotions` VALUES (7, b'1', 'PRODUCT', 'BATGO20K', 'FIXED_AMOUNT', 20000.00, '2026-09-30 23:59:59.000000', 20000.00, 100000.00, 'Giảm 20K Bát gỗ thủ công', '2026-07-01 00:00:00.000000', 80, 0, 52, 2);
INSERT INTO `promotions` VALUES (8, b'1', 'PRODUCT', 'CHAUCAY10', 'PERCENTAGE', 10.00, '2026-09-30 23:59:59.000000', 10000.00, 40000.00, 'Giảm 10% Chậu cây gỗ mini', '2026-07-01 00:00:00.000000', 120, 0, 53, 2);
INSERT INTO `promotions` VALUES (9, b'1', 'PRODUCT', 'DENNGU40K', 'FIXED_AMOUNT', 40000.00, '2026-09-30 23:59:59.000000', 40000.00, 250000.00, 'Giảm 40K Đèn ngủ gỗ', '2026-07-01 00:00:00.000000', 60, 0, 54, 2);
INSERT INTO `promotions` VALUES (10, b'1', 'PRODUCT', 'DEDT20', 'PERCENTAGE', 20.00, '2026-09-30 23:59:59.000000', 10000.00, 30000.00, 'Giảm 20% Đế điện thoại gỗ', '2026-07-01 00:00:00.000000', 150, 0, 55, 2);
INSERT INTO `promotions` VALUES (11, b'1', 'PRODUCT', 'DONGHO12', 'PERCENTAGE', 12.00, '2026-09-30 23:59:59.000000', 40000.00, 200000.00, 'Giảm 12% Đồng hồ treo tường', '2026-07-01 00:00:00.000000', 70, 0, 56, 2);
INSERT INTO `promotions` VALUES (12, b'1', 'PRODUCT', 'GIASACH70K', 'FIXED_AMOUNT', 70000.00, '2026-09-30 23:59:59.000000', 70000.00, 400000.00, 'Giảm 70K Giá sách gỗ mini', '2026-07-01 00:00:00.000000', 50, 0, 57, 2);
INSERT INTO `promotions` VALUES (13, b'1', 'PRODUCT', 'GIOXACH15', 'PERCENTAGE', 15.00, '2026-09-30 23:59:59.000000', 30000.00, 150000.00, 'Giảm 15% Giỏ xách len đan tay', '2026-07-01 00:00:00.000000', 90, 0, 58, 2);

-- ----------------------------
-- Table structure for reviews
-- ----------------------------
DROP TABLE IF EXISTS `reviews`;
CREATE TABLE `reviews`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `rating` int NOT NULL,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `status` enum('VISIBLE','HIDDEN') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VISIBLE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_review`(`user_id` ASC, `product_id` ASC) USING BTREE,
  INDEX `idx_review_product`(`product_id` ASC) USING BTREE,
  INDEX `idx_review_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_review_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_review_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of reviews
-- ----------------------------

-- ----------------------------
-- Table structure for user_addresses
-- ----------------------------
DROP TABLE IF EXISTS `user_addresses`;
CREATE TABLE `user_addresses`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `receiver_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `receiver_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_address_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_address_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_addresses
-- ----------------------------
INSERT INTO `user_addresses` VALUES (1, 4, 'Lê Văn C', '0901000004', '123 Đường Lê Lợi, Quận 1, TP.HCM', 1, '2026-01-15 00:00:00', '2026-06-27 00:00:00');
INSERT INTO `user_addresses` VALUES (2, 4, 'Lê Văn C', '0901000004', '456 Đường Nguyễn Trãi, Quận 5, TP.HCM', 0, '2026-02-20 00:00:00', '2026-06-27 00:00:00');
INSERT INTO `user_addresses` VALUES (3, 5, 'Phạm Thị D', '0901000005', '789 Đường Võ Thị Sáu, Quận 3, TP.HCM', 1, '2026-01-20 00:00:00', '2026-06-27 00:00:00');
INSERT INTO `user_addresses` VALUES (4, 6, 'Hoàng Văn E', '0901000006', '321 Đường Lý Tự Trọng, Quận 1, TP.HCM', 1, '2026-02-01 00:00:00', '2026-06-27 00:00:00');

-- ----------------------------
-- Table structure for user_profiles
-- ----------------------------
DROP TABLE IF EXISTS `user_profiles`;
CREATE TABLE `user_profiles`  (
  `user_id` bigint NOT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `date_of_birth` date NULL DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  PRIMARY KEY (`user_id`) USING BTREE,
  CONSTRAINT `fk_profile_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_profiles
-- ----------------------------
INSERT INTO `user_profiles` VALUES (1, 'https://res.cloudinary.com/demo/image/upload/admin_avatar.jpg', '1990-01-01', '123 Đường Admin, Quận 1, TP.HCM');
INSERT INTO `user_profiles` VALUES (2, 'https://res.cloudinary.com/demo/image/upload/seller1_avatar.jpg', '1988-05-15', '456 Đường Nguyễn Văn A, Quận 2, TP.HCM');
INSERT INTO `user_profiles` VALUES (3, 'https://res.cloudinary.com/demo/image/upload/seller2_avatar.jpg', '1992-08-20', '789 Đường Trần Thị B, Quận 3, TP.HCM');
INSERT INTO `user_profiles` VALUES (4, 'https://res.cloudinary.com/demo/image/upload/customer1_avatar.jpg', '1995-03-10', '321 Đường Lê Văn C, Quận 4, TP.HCM');
INSERT INTO `user_profiles` VALUES (5, 'https://res.cloudinary.com/demo/image/upload/customer2_avatar.jpg', '1998-07-25', '654 Đường Phạm Thị D, Quận 5, TP.HCM');
INSERT INTO `user_profiles` VALUES (6, 'https://res.cloudinary.com/demo/image/upload/customer3_avatar.jpg', '1993-11-30', '987 Đường Hoàng Văn E, Quận 6, TP.HCM');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `full_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `role` enum('USER','SELLER','ADMIN') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('ACTIVE','INACTIVE','BANNED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_email`(`email` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'admin@handmade.com', '$2a$10$ujljO3RYuvgXZiOvmBZCyOl8tJkzz6hS2JVB5Gvs5nE.SRCK07M76', 'Admin Handmade', '0901000001', 'ADMIN', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-27 08:01:14', NULL);
INSERT INTO `users` VALUES (2, 'seller.nguyen@handmade.com', '$2a$10$DCRvaZVnJLtknvW0LkeM1eIXevFgWzekGcdSN/7/ziwrahQw9r.EO', 'Nguyễn Văn A', '0901000002', 'SELLER', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-26 18:08:30', NULL);
INSERT INTO `users` VALUES (3, 'seller.tran@handmade.com', '$2a$10$MIJGaSP2SdeqlqpF5WUdVOBRK9LZz7tWoqGLtnFydJCfMPJgaFXpW', 'Trần Thị B', '0901000003', 'SELLER', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-26 18:08:30', NULL);
INSERT INTO `users` VALUES (4, 'customer.le@handmade.com', '$2a$10$78D6n5XfAFve51taplLkDuaDlPX..ZLeS1PaN5pu/RztHxnphU2LG', 'Lê Văn C', '0901000004', 'USER', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-27 15:19:58', NULL);
INSERT INTO `users` VALUES (5, 'customer.pham@handmade.com', '$2a$10$iNNEVUZLVWZEHzRDIdIlL.4J8N2Mohw7R/Lm2SORMx4LfzLpp68gS', 'Phạm Thị D', '0901000005', 'USER', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-26 18:08:30', NULL);
INSERT INTO `users` VALUES (6, 'customer.hoang@handmade.com', '$2a$10$JUYCCwnQm2rdWcdjv7OOWuKBEnkaF6RdeHU.eZ17b7T/2sfUHSpM6', 'Hoàng Văn E', '0901000006', 'USER', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-26 18:08:30', NULL);

-- ----------------------------
-- Table structure for verification_token
-- ----------------------------
DROP TABLE IF EXISTS `verification_token`;
CREATE TABLE `verification_token`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `expiry_date` datetime(6) NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `UKp678btf3r9yu6u8aevyb4ff0m`(`token` ASC) USING BTREE,
  UNIQUE INDEX `UKq6jibbenp7o9v6tq178xg88hg`(`user_id` ASC) USING BTREE,
  CONSTRAINT `FK3asw9wnv76uxu3kr1ekq4i1ld` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of verification_token
-- ----------------------------
INSERT INTO `verification_token` VALUES (1, '2026-02-15 00:00:00.000000', 'verify_token_001', 4);
INSERT INTO `verification_token` VALUES (2, '2026-02-20 00:00:00.000000', 'verify_token_002', 5);
INSERT INTO `verification_token` VALUES (3, '2026-03-01 00:00:00.000000', 'verify_token_003', 6);
INSERT INTO `verification_token` VALUES (4, '2026-01-15 00:00:00.000000', 'verify_token_admin', 1);
INSERT INTO `verification_token` VALUES (5, '2026-01-20 00:00:00.000000', 'verify_token_seller1', 2);
INSERT INTO `verification_token` VALUES (6, '2026-01-25 00:00:00.000000', 'verify_token_seller2', 3);

-- ----------------------------
-- Table structure for wishlist_items
-- ----------------------------
DROP TABLE IF EXISTS `wishlist_items`;
CREATE TABLE `wishlist_items`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `wishlist_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_wishlist_product`(`wishlist_id` ASC, `product_id` ASC) USING BTREE,
  UNIQUE INDEX `UK1tt7y773rvi7jkh499ipw7r8w`(`wishlist_id` ASC, `product_id` ASC) USING BTREE,
  INDEX `fk_wishlist_item_product`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_wishlist_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_wishlist_item_wishlist` FOREIGN KEY (`wishlist_id`) REFERENCES `wishlists` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wishlist_items
-- ----------------------------
INSERT INTO `wishlist_items` VALUES (17, 1, 54);
INSERT INTO `wishlist_items` VALUES (18, 1, 55);
INSERT INTO `wishlist_items` VALUES (9, 1, 56);
INSERT INTO `wishlist_items` VALUES (19, 1, 57);
INSERT INTO `wishlist_items` VALUES (16, 1, 58);

-- ----------------------------
-- Table structure for wishlists
-- ----------------------------
DROP TABLE IF EXISTS `wishlists`;
CREATE TABLE `wishlists`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_wishlist_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wishlists
-- ----------------------------
INSERT INTO `wishlists` VALUES (1, 4);

SET FOREIGN_KEY_CHECKS = 1;
