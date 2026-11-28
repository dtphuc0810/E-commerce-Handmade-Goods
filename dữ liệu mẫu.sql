use one_night_project;

-- =============================================
-- DỮ LIỆU GIẢ CHO CÁC BẢNG
-- CỬA HÀNG CUSTOM ĐỒ HANDMADE
-- =============================================

-- =============================================
-- 1. BẢNG USERS (6 user bao gồm admin, seller, customer)
-- =============================================
INSERT INTO `users` (`id`, `email`, `password`, `full_name`, `phone`, `role`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES 
(1, 'admin@handmade.com', '$2a$10$ujljO3RYuvgXZiOvmBZCyOl8tJkzz6hS2JVB5Gvs5nE.SRCK07M76', 'Admin Handmade', '0901000001', 'ADMIN', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-27 08:01:14', NULL),
(2, 'seller.nguyen@handmade.com', '$2a$10$DCRvaZVnJLtknvW0LkeM1eIXevFgWzekGcdSN/7/ziwrahQw9r.EO', 'Nguyễn Văn A', '0901000002', 'SELLER', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-26 18:08:30', NULL),
(3, 'seller.tran@handmade.com', '$2a$10$MIJGaSP2SdeqlqpF5WUdVOBRK9LZz7tWoqGLtnFydJCfMPJgaFXpW', 'Trần Thị B', '0901000003', 'SELLER', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-26 18:08:30', NULL),
(4, 'customer.le@handmade.com', '$2a$10$78D6n5XfAFve51taplLkDuaDlPX..ZLeS1PaN5pu/RztHxnphU2LG', 'Lê Văn C', '0901000004', 'USER', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-27 15:19:58', NULL),
(5, 'customer.pham@handmade.com', '$2a$10$iNNEVUZLVWZEHzRDIdIlL.4J8N2Mohw7R/Lm2SORMx4LfzLpp68gS', 'Phạm Thị D', '0901000005', 'USER', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-26 18:08:30', NULL),
(6, 'customer.hoang@handmade.com', '$2a$10$JUYCCwnQm2rdWcdjv7OOWuKBEnkaF6RdeHU.eZ17b7T/2sfUHSpM6', 'Hoàng Văn E', '0901000006', 'USER', 'ACTIVE', '2025-12-31 17:00:00', '2026-06-26 18:08:30', NULL);

-- =============================================
-- 2. BẢNG USER_PROFILES
-- =============================================
INSERT INTO `user_profiles` (`user_id`, `avatar`, `date_of_birth`, `address`) VALUES
(1, 'https://res.cloudinary.com/demo/image/upload/admin_avatar.jpg', '1990-01-01', '123 Đường Admin, Quận 1, TP.HCM'),
(2, 'https://res.cloudinary.com/demo/image/upload/seller1_avatar.jpg', '1988-05-15', '456 Đường Nguyễn Văn A, Quận 2, TP.HCM'),
(3, 'https://res.cloudinary.com/demo/image/upload/seller2_avatar.jpg', '1992-08-20', '789 Đường Trần Thị B, Quận 3, TP.HCM'),
(4, 'https://res.cloudinary.com/demo/image/upload/customer1_avatar.jpg', '1995-03-10', '321 Đường Lê Văn C, Quận 4, TP.HCM'),
(5, 'https://res.cloudinary.com/demo/image/upload/customer2_avatar.jpg', '1998-07-25', '654 Đường Phạm Thị D, Quận 5, TP.HCM'),
(6, 'https://res.cloudinary.com/demo/image/upload/customer3_avatar.jpg', '1993-11-30', '987 Đường Hoàng Văn E, Quận 6, TP.HCM');

-- =============================================
-- 3. BẢNG USER_ADDRESSES
-- =============================================
INSERT INTO `user_addresses` (`id`, `user_id`, `receiver_name`, `receiver_phone`, `address`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 4, 'Lê Văn C', '0901000004', '123 Đường Lê Lợi, Quận 1, TP.HCM', 1, '2026-01-15 00:00:00', '2026-06-27 00:00:00'),
(2, 4, 'Lê Văn C', '0901000004', '456 Đường Nguyễn Trãi, Quận 5, TP.HCM', 0, '2026-02-20 00:00:00', '2026-06-27 00:00:00'),
(3, 5, 'Phạm Thị D', '0901000005', '789 Đường Võ Thị Sáu, Quận 3, TP.HCM', 1, '2026-01-20 00:00:00', '2026-06-27 00:00:00'),
(4, 6, 'Hoàng Văn E', '0901000006', '321 Đường Lý Tự Trọng, Quận 1, TP.HCM', 1, '2026-02-01 00:00:00', '2026-06-27 00:00:00');

-- =============================================
-- 4. BẢNG BRANDS
-- =============================================
INSERT INTO `brands` (`id`, `name`) VALUES
(1, 'Handmade Việt'),
(2, 'Artisan Craft'),
(3, 'Mộc Handmade'),
(4, 'Thổ Cẩm Việt'),
(5, 'Bamboo & Wood');

-- =============================================
-- 5. BẢNG CATEGORIES
-- =============================================
INSERT INTO `categories` (`id`, `name`, `parent_id`) VALUES
(1, 'Trang sức handmade', NULL),
(2, 'Đồ gỗ thủ công', NULL),
(3, 'Thổ cẩm & Dệt may', NULL),
(4, 'Đồ trang trí', NULL),
(5, 'Vòng tay', 1),
(6, 'Móc khóa', 1),
(7, 'Hộp gỗ', 2),
(8, 'Túi thổ cẩm', 3);

-- =============================================
-- 6. BẢNG PRODUCTS (50 sản phẩm)
-- =============================================
INSERT INTO `products` (`id`, `name`, `description`, `price`, `stock`, `status`, `brand_id`, `category_id`, `seller_id`, `created_at`, `updated_at`, `deleted_at`, `allow_customization`) VALUES
(1, 'Vòng tay đá quý thiên nhiên', 'Vòng tay làm từ đá thạch anh tím tự nhiên, tinh thể trong suốt', 350000.00, 50, 'ACTIVE', 1, 5, 2, '2026-01-10 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(2, 'Móc khóa gấu bông handmade', 'Móc khóa gấu bông len handmade, kích thước 5cm', 89000.00, 120, 'ACTIVE', 1, 6, 2, '2026-01-12 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(3, 'Hộp gỗ đựng trang sức', 'Hộp gỗ thông tinh xảo, khắc họa tiết hoa văn truyền thống', 450000.00, 30, 'ACTIVE', 3, 7, 2, '2026-01-15 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(4, 'Túi thổ cẩm đeo chéo', 'Túi thổ cẩm dân tộc, họa tiết hoa văn màu sắc', 280000.00, 45, 'ACTIVE', 4, 8, 3, '2026-01-18 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(5, 'Vòng tay gỗ trầm hương', 'Vòng tay làm từ gỗ trầm hương nguyên khối, đường kính 8mm', 550000.00, 25, 'ACTIVE', 3, 5, 2, '2026-01-20 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(6, 'Đèn ngủ gỗ mộc', 'Đèn ngủ bằng gỗ mộc, thiết kế đơn giản tinh tế', 380000.00, 20, 'ACTIVE', 5, 4, 3, '2026-01-22 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(7, 'Bộ 3 khung ảnh gỗ', 'Khung ảnh gỗ tự nhiên, bộ 3 kích thước khác nhau', 290000.00, 35, 'ACTIVE', 3, 4, 2, '2026-01-25 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(8, 'Móc khóa da thủ công', 'Móc khóa làm từ da bò thật, cắt và khâu tay', 65000.00, 100, 'ACTIVE', 2, 6, 3, '2026-01-28 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(9, 'Vòng cổ ngọc trai nước ngọt', 'Vòng cổ ngọc trai tự nhiên, dây bạc 925', 720000.00, 15, 'ACTIVE', 1, 5, 2, '2026-02-01 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(10, 'Hộp bút gỗ mộc', 'Hộp bút gỗ mộc, hoàn thiện bằng dầu bóng tự nhiên', 180000.00, 60, 'ACTIVE', 5, 7, 3, '2026-02-05 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(11, 'Bông tai gỗ sồi', 'Bông tai hình tròn làm từ gỗ sồi tự nhiên', 120000.00, 40, 'ACTIVE', 3, 5, 2, '2026-02-10 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(12, 'Vòng tay hạt gỗ bách xù', 'Vòng tay 108 hạt gỗ bách xù tự nhiên', 420000.00, 28, 'ACTIVE', 5, 5, 3, '2026-02-12 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(13, 'Móc khóa thú len', 'Móc khóa thú len handmade, nhiều màu sắc', 79000.00, 150, 'ACTIVE', 1, 6, 2, '2026-02-15 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(14, 'Tranh thêu tay hoa sen', 'Tranh thêu tay hoa sen trên vải lụa', 680000.00, 12, 'ACTIVE', 4, 4, 3, '2026-02-18 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(15, 'Hộp trang sức gỗ khảm trai', 'Hộp gỗ khảm trai, nhiều ngăn đựng', 650000.00, 18, 'ACTIVE', 3, 7, 2, '2026-02-20 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(16, 'Vòng cổ hạt đá mặt trăng', 'Vòng cổ đá mặt trăng tự nhiên, mặt dây chuyền bạc', 890000.00, 10, 'ACTIVE', 2, 5, 3, '2026-02-22 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(17, 'Giỏ đựng đồ len móc', 'Giỏ đựng đồ thủ công từ len móc', 180000.00, 35, 'ACTIVE', 1, 4, 2, '2026-02-25 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(18, 'Đồng hồ treo tường gỗ', 'Đồng hồ treo tường bằng gỗ, mặt số khắc', 450000.00, 15, 'ACTIVE', 5, 4, 3, '2026-02-28 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(19, 'Bộ cốc gỗ thủ công', 'Bộ 4 cốc gỗ tự nhiên, đánh bóng bằng sáp ong', 520000.00, 22, 'ACTIVE', 3, 4, 2, '2026-03-01 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(20, 'Vòng tay dây da bạc', 'Vòng tay dây da đan thủ công, mặt bạc', 290000.00, 30, 'ACTIVE', 2, 5, 3, '2026-03-03 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(21, 'Khăn choàng thổ cẩm', 'Khăn choàng thổ cẩm dân tộc Dao, 100% bông', 380000.00, 20, 'ACTIVE', 4, 8, 3, '2026-03-05 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(22, 'Móc chìa khóa gỗ', 'Móc chìa khóa gỗ hình trái tim', 45000.00, 200, 'ACTIVE', 5, 6, 2, '2026-03-08 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(23, 'Nhẫn gỗ bạc', 'Nhẫn gỗ kết hợp bạc cao cấp', 320000.00, 25, 'ACTIVE', 3, 5, 2, '2026-03-10 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(24, 'Túi xách tay thổ cẩm', 'Túi xách tay thổ cẩm, quai đeo da', 490000.00, 16, 'ACTIVE', 4, 8, 3, '2026-03-12 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(25, 'Đèn ngủ gỗ thông', 'Đèn ngủ làm từ gỗ thông, tạo ánh sáng ấm', 350000.00, 24, 'ACTIVE', 5, 4, 3, '2026-03-15 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(26, 'Vòng tay đá mắt hổ', 'Vòng tay đá mắt hổ tự nhiên, 14mm', 460000.00, 20, 'ACTIVE', 1, 5, 2, '2026-03-18 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(27, 'Khung ảnh gỗ mộc', 'Khung ảnh gỗ mộc, kích thước 20x30cm', 150000.00, 55, 'ACTIVE', 3, 4, 2, '2026-03-20 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(28, 'Thú nhồi bông len', 'Thú nhồi bông len handmade, cao 25cm', 220000.00, 30, 'ACTIVE', 1, 6, 3, '2026-03-22 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(29, 'Vòng cổ trầm hương', 'Vòng cổ trầm hương tự nhiên, hạt 10mm', 780000.00, 12, 'ACTIVE', 3, 5, 2, '2026-03-25 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(30, 'Mâm gỗ đựng trà', 'Mâm gỗ đựng trà, khắc họa tiết sen', 920000.00, 8, 'ACTIVE', 5, 4, 3, '2026-03-28 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(31, 'Bông tai vỏ trai', 'Bông tai làm từ vỏ trai tự nhiên, mạ bạc', 160000.00, 35, 'ACTIVE', 2, 5, 2, '2026-04-01 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(32, 'Túi đeo chéo denim', 'Túi denim thêu tay hoa văn handmade', 310000.00, 28, 'ACTIVE', 4, 8, 3, '2026-04-03 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(33, 'Vòng tay hạt phong thủy', 'Vòng tay hạt phong thủy 5 màu, đá tự nhiên', 380000.00, 32, 'ACTIVE', 1, 5, 2, '2026-04-05 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(34, 'Hộp đựng nhẫn gỗ', 'Hộp đựng nhẫn gỗ mộc, bọc nhung bên trong', 280000.00, 20, 'ACTIVE', 3, 7, 2, '2026-04-08 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(35, 'Móc khóa trái thông', 'Móc khóa trái thông gỗ, sơn màu tự nhiên', 59000.00, 180, 'ACTIVE', 5, 6, 3, '2026-04-10 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(36, 'Khăn quàng cổ len', 'Khăn quàng cổ len thủ công, họa tiết caro', 240000.00, 25, 'ACTIVE', 4, 8, 3, '2026-04-12 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(37, 'Vòng tay đá thạch anh', 'Vòng tay đá thạch anh hồng tự nhiên', 390000.00, 30, 'ACTIVE', 1, 5, 2, '2026-04-15 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(38, 'Đèn dầu gỗ', 'Đèn dầu cổ điển làm từ gỗ mộc', 550000.00, 10, 'ACTIVE', 5, 4, 3, '2026-04-18 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(39, 'Gối thổ cẩm', 'Gối tựa thổ cẩm, vỏ bông, nhồi bông gòn', 320000.00, 15, 'ACTIVE', 4, 8, 3, '2026-04-20 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(40, 'Bộ dao đũa gỗ', 'Bộ 2 dao 2 đũa gỗ tự nhiên', 210000.00, 40, 'ACTIVE', 3, 4, 2, '2026-04-22 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(41, 'Vòng cổ hạt đá thạch anh', 'Vòng cổ thạch anh hồng kết hợp hạt pha lê', 720000.00, 12, 'ACTIVE', 1, 5, 2, '2026-04-25 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(42, 'Mâm gỗ đựng trái cây', 'Mâm gỗ hình bầu dục, đánh bóng tự nhiên', 460000.00, 18, 'ACTIVE', 5, 4, 3, '2026-04-28 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(43, 'Bông tai ngọc trai', 'Bông tai ngọc trai nước ngọt, dây bạc', 280000.00, 22, 'ACTIVE', 2, 5, 2, '2026-05-01 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(44, 'Hộp bút gỗ tự nhiên', 'Hộp đựng bút gỗ cây, có khắc tên', 190000.00, 35, 'ACTIVE', 3, 7, 3, '2026-05-03 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(45, 'Vòng tay chỉ màu', 'Vòng tay đan chỉ màu thủ công, hạt cườm', 65000.00, 200, 'ACTIVE', 1, 5, 2, '2026-05-05 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(46, 'Khung tranh gỗ mộc', 'Khung tranh gỗ, kích thước 40x50cm', 340000.00, 14, 'ACTIVE', 5, 4, 3, '2026-05-08 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(47, 'Túi vải bố thủ công', 'Túi vải bố in hình hoa lá, quai vải', 160000.00, 50, 'ACTIVE', 4, 8, 3, '2026-05-10 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(48, 'Nhẫn bạc đá quý', 'Nhẫn bạc 925 gắn đá topaz tự nhiên', 520000.00, 8, 'ACTIVE', 2, 5, 2, '2026-05-12 00:00:00', '2026-06-27 00:00:00', NULL, b'1'),
(49, 'Thú len móc trang trí', 'Thú len móc trang trí, cao 15cm', 120000.00, 60, 'ACTIVE', 1, 6, 3, '2026-05-15 00:00:00', '2026-06-27 00:00:00', NULL, b'0'),
(50, 'Vòng tay đá mã não', 'Vòng tay đá mã não thiên nhiên, màu sắc đa dạng', 480000.00, 25, 'ACTIVE', 1, 5, 2, '2026-05-18 00:00:00', '2026-06-27 00:00:00', NULL, b'1');

-- =============================================
-- 7. BẢNG PRODUCT_IMAGES
-- =============================================
INSERT INTO `product_images` (`id`, `product_id`, `image_url`, `public_id`) VALUES
(1, 1, 'https://res.cloudinary.com/demo/image/upload/bracelet1_main.jpg', 'handmade/bracelet1_main'),
(2, 1, 'https://res.cloudinary.com/demo/image/upload/bracelet1_detail.jpg', 'handmade/bracelet1_detail'),
(3, 2, 'https://res.cloudinary.com/demo/image/upload/keychain_bear.jpg', 'handmade/keychain_bear'),
(4, 3, 'https://res.cloudinary.com/demo/image/upload/wooden_box1.jpg', 'handmade/wooden_box1'),
(5, 4, 'https://res.cloudinary.com/demo/image/upload/bag_brocade.jpg', 'handmade/bag_brocade'),
(6, 5, 'https://res.cloudinary.com/demo/image/upload/bracelet_agarwood.jpg', 'handmade/bracelet_agarwood'),
(7, 6, 'https://res.cloudinary.com/demo/image/upload/wooden_lamp.jpg', 'handmade/wooden_lamp'),
(8, 7, 'https://res.cloudinary.com/demo/image/upload/frame_set.jpg', 'handmade/frame_set'),
(9, 11, 'https://res.cloudinary.com/demo/image/upload/earring_oak.jpg', 'handmade/earring_oak'),
(10, 12, 'https://res.cloudinary.com/demo/image/upload/bracelet_juniper.jpg', 'handmade/bracelet_juniper'),
(11, 13, 'https://res.cloudinary.com/demo/image/upload/keychain_yarn.jpg', 'handmade/keychain_yarn'),
(12, 14, 'https://res.cloudinary.com/demo/image/upload/embroidery_lotus.jpg', 'handmade/embroidery_lotus'),
(13, 15, 'https://res.cloudinary.com/demo/image/upload/jewelry_box_shell.jpg', 'handmade/jewelry_box_shell'),
(14, 16, 'https://res.cloudinary.com/demo/image/upload/necklace_moonstone.jpg', 'handmade/necklace_moonstone'),
(15, 17, 'https://res.cloudinary.com/demo/image/upload/yarn_basket.jpg', 'handmade/yarn_basket'),
(16, 18, 'https://res.cloudinary.com/demo/image/upload/wall_clock.jpg', 'handmade/wall_clock'),
(17, 19, 'https://res.cloudinary.com/demo/image/upload/wooden_cups.jpg', 'handmade/wooden_cups'),
(18, 20, 'https://res.cloudinary.com/demo/image/upload/leather_bracelet.jpg', 'handmade/leather_bracelet'),
(19, 21, 'https://res.cloudinary.com/demo/image/upload/brocade_scarf.jpg', 'handmade/brocade_scarf'),
(20, 22, 'https://res.cloudinary.com/demo/image/upload/keychain_wooden_heart.jpg', 'handmade/keychain_wooden_heart'),
(21, 23, 'https://res.cloudinary.com/demo/image/upload/wooden_ring.jpg', 'handmade/wooden_ring'),
(22, 24, 'https://res.cloudinary.com/demo/image/upload/brocade_handbag.jpg', 'handmade/brocade_handbag'),
(23, 25, 'https://res.cloudinary.com/demo/image/upload/pine_night_lamp.jpg', 'handmade/pine_night_lamp'),
(24, 26, 'https://res.cloudinary.com/demo/image/upload/tiger_eye_bracelet.jpg', 'handmade/tiger_eye_bracelet'),
(25, 27, 'https://res.cloudinary.com/demo/image/upload/wooden_photo_frame.jpg', 'handmade/wooden_photo_frame'),
(26, 28, 'https://res.cloudinary.com/demo/image/upload/stuffed_yarn_toy.jpg', 'handmade/stuffed_yarn_toy'),
(27, 29, 'https://res.cloudinary.com/demo/image/upload/agarwood_necklace.jpg', 'handmade/agarwood_necklace'),
(28, 30, 'https://res.cloudinary.com/demo/image/upload/tea_tray.jpg', 'handmade/tea_tray'),
(29, 31, 'https://res.cloudinary.com/demo/image/upload/shell_earring.jpg', 'handmade/shell_earring'),
(30, 32, 'https://res.cloudinary.com/demo/image/upload/denim_bag.jpg', 'handmade/denim_bag'),
(31, 33, 'https://res.cloudinary.com/demo/image/upload/fengshui_bracelet.jpg', 'handmade/fengshui_bracelet'),
(32, 34, 'https://res.cloudinary.com/demo/image/upload/ring_box_wood.jpg', 'handmade/ring_box_wood'),
(33, 35, 'https://res.cloudinary.com/demo/image/upload/pinecone_keychain.jpg', 'handmade/pinecone_keychain'),
(34, 36, 'https://res.cloudinary.com/demo/image/upload/wool_scarf.jpg', 'handmade/wool_scarf'),
(35, 37, 'https://res.cloudinary.com/demo/image/upload/rose_quartz_bracelet.jpg', 'handmade/rose_quartz_bracelet'),
(36, 38, 'https://res.cloudinary.com/demo/image/upload/oil_lamp_wood.jpg', 'handmade/oil_lamp_wood'),
(37, 39, 'https://res.cloudinary.com/demo/image/upload/brocade_pillow.jpg', 'handmade/brocade_pillow'),
(38, 40, 'https://res.cloudinary.com/demo/image/upload/wooden_cutlery.jpg', 'handmade/wooden_cutlery'),
(39, 41, 'https://res.cloudinary.com/demo/image/upload/quartz_necklace.jpg', 'handmade/quartz_necklace'),
(40, 42, 'https://res.cloudinary.com/demo/image/upload/fruit_tray_wood.jpg', 'handmade/fruit_tray_wood'),
(41, 43, 'https://res.cloudinary.com/demo/image/upload/pearl_earring.jpg', 'handmade/pearl_earring'),
(42, 44, 'https://res.cloudinary.com/demo/image/upload/pen_box_wood.jpg', 'handmade/pen_box_wood'),
(43, 45, 'https://res.cloudinary.com/demo/image/upload/thread_bracelet.jpg', 'handmade/thread_bracelet'),
(44, 46, 'https://res.cloudinary.com/demo/image/upload/wooden_picture_frame.jpg', 'handmade/wooden_picture_frame'),
(45, 47, 'https://res.cloudinary.com/demo/image/upload/jute_bag.jpg', 'handmade/jute_bag'),
(46, 48, 'https://res.cloudinary.com/demo/image/upload/silver_ring_gem.jpg', 'handmade/silver_ring_gem'),
(47, 49, 'https://res.cloudinary.com/demo/image/upload/yarn_animal.jpg', 'handmade/yarn_animal'),
(48, 50, 'https://res.cloudinary.com/demo/image/upload/agate_bracelet.jpg', 'handmade/agate_bracelet');

-- =============================================
-- 8. BẢNG CUSTOM_FIELDS
-- =============================================
INSERT INTO `custom_fields` (`id`, `product_id`, `name`, `description`, `field_type`, `required`, `placeholder`, `min_length`, `max_length`, `sort_order`, `active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Tên khắc trên vòng', 'Nhập tên bạn muốn khắc lên vòng tay', 'TEXT', 1, 'Nhập tên của bạn', 2, 30, 1, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(2, 1, 'Màu sắc đá', 'Chọn màu đá quý bạn muốn', 'SELECT', 1, NULL, NULL, NULL, 2, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(3, 1, 'Kích thước vòng', 'Chọn kích thước vòng tay phù hợp', 'RADIO', 1, NULL, NULL, NULL, 3, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(4, 1, 'Thêm mặt dây chuyền', 'Bạn có muốn thêm mặt dây chuyền không?', 'CHECKBOX', 0, NULL, NULL, NULL, 4, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(5, 3, 'Màu sắc hộp', 'Chọn màu sắc cho hộp gỗ', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-01-15 00:00:00', '2026-01-15 00:00:00'),
(6, 3, 'Họa tiết khắc', 'Chọn họa tiết hoa văn khắc trên hộp', 'SELECT', 0, NULL, NULL, NULL, 2, 1, '2026-01-15 00:00:00', '2026-01-15 00:00:00'),
(7, 3, 'Lời nhắn', 'Nhập lời nhắn bạn muốn khắc bên trong hộp', 'TEXTAREA', 0, 'Nhập lời nhắn của bạn', 10, 200, 3, 1, '2026-01-15 00:00:00', '2026-01-15 00:00:00'),
(8, 5, 'Kích thước hạt', 'Chọn kích thước hạt vòng', 'RADIO', 1, NULL, NULL, NULL, 1, 1, '2026-01-20 00:00:00', '2026-01-20 00:00:00'),
(9, 5, 'Số lượng hạt', 'Chọn số lượng hạt trên vòng', 'SELECT', 1, NULL, NULL, NULL, 2, 1, '2026-01-20 00:00:00', '2026-01-20 00:00:00'),
(10, 6, 'Màu sắc đèn', 'Chọn màu sắc ánh sáng đèn', 'RADIO', 1, NULL, NULL, NULL, 1, 1, '2026-01-22 00:00:00', '2026-01-22 00:00:00'),
(11, 6, 'Loại gỗ', 'Chọn loại gỗ cho đèn', 'SELECT', 1, NULL, NULL, NULL, 2, 1, '2026-01-22 00:00:00', '2026-01-22 00:00:00'),
(12, 9, 'Màu ngọc trai', 'Chọn màu ngọc trai cho vòng cổ', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-02-01 00:00:00', '2026-02-01 00:00:00'),
(13, 9, 'Chiều dài dây', 'Chọn chiều dài dây chuyền', 'RADIO', 1, NULL, NULL, NULL, 2, 1, '2026-02-01 00:00:00', '2026-02-01 00:00:00'),
(14, 11, 'Màu sắc gỗ', 'Chọn màu sắc gỗ cho bông tai', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-02-10 00:00:00', '2026-02-10 00:00:00'),
(15, 12, 'Kích thước vòng', 'Chọn kích thước vòng tay', 'RADIO', 1, NULL, NULL, NULL, 1, 1, '2026-02-12 00:00:00', '2026-02-12 00:00:00'),
(16, 15, 'Kiểu khảm trai', 'Chọn kiểu khảm trai trên hộp', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-02-20 00:00:00', '2026-02-20 00:00:00'),
(17, 15, 'Ngăn đựng', 'Chọn số ngăn đựng trong hộp', 'RADIO', 1, NULL, NULL, NULL, 2, 1, '2026-02-20 00:00:00', '2026-02-20 00:00:00'),
(18, 16, 'Màu đá', 'Chọn màu đá mặt trăng', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-02-22 00:00:00', '2026-02-22 00:00:00'),
(19, 18, 'Loại gỗ', 'Chọn loại gỗ cho đồng hồ', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-02-28 00:00:00', '2026-02-28 00:00:00'),
(20, 20, 'Màu da', 'Chọn màu da cho vòng tay', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-03-03 00:00:00', '2026-03-03 00:00:00'),
(21, 20, 'Khắc tên', 'Nhập tên bạn muốn khắc trên mặt bạc', 'TEXT', 0, 'Nhập tên của bạn', 2, 20, 2, 1, '2026-03-03 00:00:00', '2026-03-03 00:00:00'),
(22, 23, 'Kích thước nhẫn', 'Chọn kích thước nhẫn', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-03-10 00:00:00', '2026-03-10 00:00:00'),
(23, 25, 'Công suất đèn', 'Chọn công suất đèn phù hợp', 'RADIO', 1, NULL, NULL, NULL, 1, 1, '2026-03-15 00:00:00', '2026-03-15 00:00:00'),
(24, 26, 'Màu đá mắt hổ', 'Chọn màu đá mắt hổ', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-03-18 00:00:00', '2026-03-18 00:00:00'),
(25, 29, 'Chiều dài vòng cổ', 'Chọn chiều dài vòng cổ', 'RADIO', 1, NULL, NULL, NULL, 1, 1, '2026-03-25 00:00:00', '2026-03-25 00:00:00'),
(26, 30, 'Họa tiết khắc', 'Chọn họa tiết khắc trên mâm trà', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-03-28 00:00:00', '2026-03-28 00:00:00'),
(27, 32, 'Màu sắc túi', 'Chọn màu sắc túi denim', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-04-03 00:00:00', '2026-04-03 00:00:00'),
(28, 33, 'Màu sắc phong thủy', 'Chọn màu sắc cho vòng phong thủy', 'RADIO', 1, NULL, NULL, NULL, 1, 1, '2026-04-05 00:00:00', '2026-04-05 00:00:00'),
(29, 34, 'Màu gỗ', 'Chọn màu gỗ cho hộp đựng nhẫn', 'SELECT', 1, NULL, NULL, NULL, 1, 1, '2026-04-08 00:00:00', '2026-04-08 00:00:00'),
(30, 37, 'Kích thước hạt', 'Chọn kích thước hạt thạch anh', 'RADIO', 1, NULL, NULL, NULL, 1, 1, '2026-04-15 00:00:00', '2026-04-15 00:00:00');

-- =============================================
-- 9. BẢNG CUSTOM_FIELD_OPTIONS
-- =============================================
INSERT INTO `custom_field_options` (`id`, `field_id`, `label`, `value`, `extra_price`, `image_url`, `sort_order`, `active`, `created_at`, `updated_at`) VALUES
(1, 2, 'Tím thạch anh', 'amethyst', 0.00, NULL, 1, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(2, 2, 'Xanh ngọc', 'aquamarine', 50000.00, NULL, 2, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(3, 2, 'Hồng pha lê', 'rose_quartz', 30000.00, NULL, 3, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(4, 2, 'Trắng trong', 'clear_quartz', 0.00, NULL, 4, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(5, 3, 'Size S (15cm)', 'S', 0.00, NULL, 1, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(6, 3, 'Size M (17cm)', 'M', 0.00, NULL, 2, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(7, 3, 'Size L (19cm)', 'L', 0.00, NULL, 3, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(8, 3, 'Size XL (21cm)', 'XL', 20000.00, NULL, 4, 1, '2026-01-10 00:00:00', '2026-01-10 00:00:00'),
(9, 5, 'Gỗ tự nhiên', 'natural_wood', 0.00, NULL, 1, 1, '2026-01-15 00:00:00', '2026-01-15 00:00:00'),
(10, 5, 'Màu nâu đậm', 'dark_brown', 0.00, NULL, 2, 1, '2026-01-15 00:00:00', '2026-01-15 00:00:00'),
(11, 5, 'Màu đen', 'black', 50000.00, NULL, 3, 1, '2026-01-15 00:00:00', '2026-01-15 00:00:00'),
(12, 5, 'Màu trắng', 'white', 30000.00, NULL, 4, 1, '2026-01-15 00:00:00', '2026-01-15 00:00:00'),
(13, 6, 'Hoa sen', 'lotus', 0.00, NULL, 1, 1, '2026-01-15 00:00:00', '2026-01-15 00:00:00'),
(14, 6, 'Hoa mai', 'mai_flower', 0.00, NULL, 2, 1, '2026-01-15 00:00:00', '2026-01-15 00:00:00'),
(15, 6, 'Họa tiết truyền thống', 'traditional', 50000.00, NULL, 3, 1, '2026-01-15 00:00:00', '2026-01-15 00:00:00'),
(16, 8, '6mm', '6mm', 0.00, NULL, 1, 1, '2026-01-20 00:00:00', '2026-01-20 00:00:00'),
(17, 8, '8mm', '8mm', 0.00, NULL, 2, 1, '2026-01-20 00:00:00', '2026-01-20 00:00:00'),
(18, 8, '10mm', '10mm', 50000.00, NULL, 3, 1, '2026-01-20 00:00:00', '2026-01-20 00:00:00'),
(19, 9, '108 hạt', '108', 0.00, NULL, 1, 1, '2026-01-20 00:00:00', '2026-01-20 00:00:00'),
(20, 9, '54 hạt', '54', 0.00, NULL, 2, 1, '2026-01-20 00:00:00', '2026-01-20 00:00:00'),
(21, 9, '27 hạt', '27', 0.00, NULL, 3, 1, '2026-01-20 00:00:00', '2026-01-20 00:00:00'),
(22, 10, 'Vàng ấm', 'warm_yellow', 0.00, NULL, 1, 1, '2026-01-22 00:00:00', '2026-01-22 00:00:00'),
(23, 10, 'Trắng', 'white', 0.00, NULL, 2, 1, '2026-01-22 00:00:00', '2026-01-22 00:00:00'),
(24, 10, 'Xanh', 'blue', 20000.00, NULL, 3, 1, '2026-01-22 00:00:00', '2026-01-22 00:00:00'),
(25, 11, 'Gỗ thông', 'pine_wood', 0.00, NULL, 1, 1, '2026-01-22 00:00:00', '2026-01-22 00:00:00'),
(26, 11, 'Gỗ sồi', 'oak_wood', 50000.00, NULL, 2, 1, '2026-01-22 00:00:00', '2026-01-22 00:00:00'),
(27, 11, 'Gỗ óc chó', 'walnut_wood', 80000.00, NULL, 3, 1, '2026-01-22 00:00:00', '2026-01-22 00:00:00'),
(28, 12, 'Trắng', 'white_pearl', 0.00, NULL, 1, 1, '2026-02-01 00:00:00', '2026-02-01 00:00:00'),
(29, 12, 'Hồng', 'pink_pearl', 50000.00, NULL, 2, 1, '2026-02-01 00:00:00', '2026-02-01 00:00:00'),
(30, 12, 'Đen', 'black_pearl', 100000.00, NULL, 3, 1, '2026-02-01 00:00:00', '2026-02-01 00:00:00'),
(31, 13, '40cm', '40', 0.00, NULL, 1, 1, '2026-02-01 00:00:00', '2026-02-01 00:00:00'),
(32, 13, '45cm', '45', 0.00, NULL, 2, 1, '2026-02-01 00:00:00', '2026-02-01 00:00:00'),
(33, 13, '50cm', '50', 20000.00, NULL, 3, 1, '2026-02-01 00:00:00', '2026-02-01 00:00:00'),
(34, 14, 'Màu vàng', 'yellow_wood', 0.00, NULL, 1, 1, '2026-02-10 00:00:00', '2026-02-10 00:00:00'),
(35, 14, 'Màu nâu', 'brown_wood', 0.00, NULL, 2, 1, '2026-02-10 00:00:00', '2026-02-10 00:00:00'),
(36, 14, 'Màu đen', 'black_wood', 30000.00, NULL, 3, 1, '2026-02-10 00:00:00', '2026-02-10 00:00:00'),
(37, 15, 'Size S (14cm)', 'S', 0.00, NULL, 1, 1, '2026-02-12 00:00:00', '2026-02-12 00:00:00'),
(38, 15, 'Size M (16cm)', 'M', 0.00, NULL, 2, 1, '2026-02-12 00:00:00', '2026-02-12 00:00:00'),
(39, 15, 'Size L (18cm)', 'L', 0.00, NULL, 3, 1, '2026-02-12 00:00:00', '2026-02-12 00:00:00'),
(40, 16, 'Hoa sen', 'lotus_shell', 0.00, NULL, 1, 1, '2026-02-20 00:00:00', '2026-02-20 00:00:00'),
(41, 16, 'Hoa lan', 'orchid_shell', 0.00, NULL, 2, 1, '2026-02-20 00:00:00', '2026-02-20 00:00:00'),
(42, 16, 'Phong cảnh', 'landscape_shell', 80000.00, NULL, 3, 1, '2026-02-20 00:00:00', '2026-02-20 00:00:00'),
(43, 17, '1 ngăn', '1', 0.00, NULL, 1, 1, '2026-02-20 00:00:00', '2026-02-20 00:00:00'),
(44, 17, '2 ngăn', '2', 0.00, NULL, 2, 1, '2026-02-20 00:00:00', '2026-02-20 00:00:00'),
(45, 17, '3 ngăn', '3', 50000.00, NULL, 3, 1, '2026-02-20 00:00:00', '2026-02-20 00:00:00'),
(46, 18, 'Trắng trong', 'white_moon', 0.00, NULL, 1, 1, '2026-02-22 00:00:00', '2026-02-22 00:00:00'),
(47, 18, 'Xanh nhạt', 'blue_moon', 30000.00, NULL, 2, 1, '2026-02-22 00:00:00', '2026-02-22 00:00:00'),
(48, 18, 'Hồng cam', 'peach_moon', 40000.00, NULL, 3, 1, '2026-02-22 00:00:00', '2026-02-22 00:00:00'),
(49, 19, 'Gỗ thông', 'pine', 0.00, NULL, 1, 1, '2026-02-28 00:00:00', '2026-02-28 00:00:00'),
(50, 19, 'Gỗ sồi', 'oak', 60000.00, NULL, 2, 1, '2026-02-28 00:00:00', '2026-02-28 00:00:00'),
(51, 20, 'Nâu', 'brown_leather', 0.00, NULL, 1, 1, '2026-03-03 00:00:00', '2026-03-03 00:00:00'),
(52, 20, 'Đen', 'black_leather', 0.00, NULL, 2, 1, '2026-03-03 00:00:00', '2026-03-03 00:00:00'),
(53, 20, 'Đỏ', 'red_leather', 20000.00, NULL, 3, 1, '2026-03-03 00:00:00', '2026-03-03 00:00:00'),
(54, 22, 'Size 6', '6', 0.00, NULL, 1, 1, '2026-03-10 00:00:00', '2026-03-10 00:00:00'),
(55, 22, 'Size 7', '7', 0.00, NULL, 2, 1, '2026-03-10 00:00:00', '2026-03-10 00:00:00'),
(56, 22, 'Size 8', '8', 0.00, NULL, 3, 1, '2026-03-10 00:00:00', '2026-03-10 00:00:00'),
(57, 22, 'Size 9', '9', 0.00, NULL, 4, 1, '2026-03-10 00:00:00', '2026-03-10 00:00:00'),
(58, 23, '2W', '2W', 0.00, NULL, 1, 1, '2026-03-15 00:00:00', '2026-03-15 00:00:00'),
(59, 23, '3W', '3W', 0.00, NULL, 2, 1, '2026-03-15 00:00:00', '2026-03-15 00:00:00'),
(60, 23, '5W', '5W', 50000.00, NULL, 3, 1, '2026-03-15 00:00:00', '2026-03-15 00:00:00'),
(61, 24, 'Vàng nâu', 'golden_tiger', 0.00, NULL, 1, 1, '2026-03-18 00:00:00', '2026-03-18 00:00:00'),
(62, 24, 'Đỏ', 'red_tiger', 0.00, NULL, 2, 1, '2026-03-18 00:00:00', '2026-03-18 00:00:00'),
(63, 25, '40cm', '40_cm', 0.00, NULL, 1, 1, '2026-03-25 00:00:00', '2026-03-25 00:00:00'),
(64, 25, '45cm', '45_cm', 0.00, NULL, 2, 1, '2026-03-25 00:00:00', '2026-03-25 00:00:00'),
(65, 25, '50cm', '50_cm', 30000.00, NULL, 3, 1, '2026-03-25 00:00:00', '2026-03-25 00:00:00'),
(66, 26, 'Hoa sen', 'lotus_tray', 0.00, NULL, 1, 1, '2026-03-28 00:00:00', '2026-03-28 00:00:00'),
(67, 26, 'Rồng', 'dragon_tray', 100000.00, NULL, 2, 1, '2026-03-28 00:00:00', '2026-03-28 00:00:00'),
(68, 26, 'Phượng', 'phoenix_tray', 100000.00, NULL, 3, 1, '2026-03-28 00:00:00', '2026-03-28 00:00:00'),
(69, 27, 'Xanh denim', 'blue_denim', 0.00, NULL, 1, 1, '2026-04-03 00:00:00', '2026-04-03 00:00:00'),
(70, 27, 'Đen', 'black_denim', 0.00, NULL, 2, 1, '2026-04-03 00:00:00', '2026-04-03 00:00:00'),
(71, 27, 'Trắng', 'white_denim', 20000.00, NULL, 3, 1, '2026-04-03 00:00:00', '2026-04-03 00:00:00'),
(72, 28, 'Vàng', 'gold', 0.00, NULL, 1, 1, '2026-04-05 00:00:00', '2026-04-05 00:00:00'),
(73, 28, 'Đỏ', 'red', 0.00, NULL, 2, 1, '2026-04-05 00:00:00', '2026-04-05 00:00:00'),
(74, 28, 'Xanh', 'green', 0.00, NULL, 3, 1, '2026-04-05 00:00:00', '2026-04-05 00:00:00'),
(75, 28, 'Tím', 'purple', 0.00, NULL, 4, 1, '2026-04-05 00:00:00', '2026-04-05 00:00:00'),
(76, 29, 'Gỗ tự nhiên', 'natural_wood_box', 0.00, NULL, 1, 1, '2026-04-08 00:00:00', '2026-04-08 00:00:00'),
(77, 29, 'Nâu đậm', 'dark_brown_box', 0.00, NULL, 2, 1, '2026-04-08 00:00:00', '2026-04-08 00:00:00'),
(78, 30, '6mm', '6mm_quartz', 0.00, NULL, 1, 1, '2026-04-15 00:00:00', '2026-04-15 00:00:00'),
(79, 30, '8mm', '8mm_quartz', 0.00, NULL, 2, 1, '2026-04-15 00:00:00', '2026-04-15 00:00:00'),
(80, 30, '10mm', '10mm_quartz', 50000.00, NULL, 3, 1, '2026-04-15 00:00:00', '2026-04-15 00:00:00');

-- =============================================
-- 10. BẢNG CARTS
-- =============================================
INSERT INTO `carts` (`id`, `user_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 4, 'ACTIVE', '2026-06-20 00:00:00', '2026-06-27 00:00:00'),
(2, 5, 'ACTIVE', '2026-06-21 00:00:00', '2026-06-27 00:00:00'),
(3, 6, 'ABANDONED', '2026-06-15 00:00:00', '2026-06-20 00:00:00');

-- =============================================
-- 11. BẢNG CART_ITEMS
-- =============================================
INSERT INTO `cart_items` (`id`, `cart_id`, `product_id`, `quantity`, `is_customized`, `customization_price`, `price_custom_product`) VALUES
(1, 1, 1, 2, b'1', 50000.00, 400000.00),
(2, 1, 3, 1, b'0', NULL, 450000.00),
(3, 2, 5, 1, b'1', 30000.00, 580000.00),
(4, 2, 8, 3, b'0', NULL, 195000.00),
(5, 3, 6, 1, b'0', NULL, 380000.00),
(6, 1, 11, 1, b'0', NULL, 120000.00),
(7, 2, 20, 2, b'1', 25000.00, 315000.00),
(8, 2, 33, 1, b'0', NULL, 380000.00),
(9, 3, 26, 1, b'1', 40000.00, 500000.00);

-- =============================================
-- 12. BẢNG CART_ITEM_CUSTOMIZATIONS
-- =============================================
INSERT INTO `cart_item_customizations` (`id`, `cart_item_id`, `field_id`, `option_id`, `text_value`, `extra_price`, `created_at`) VALUES
(1, 1, 1, NULL, 'ALICE', 0.00, '2026-06-20 00:00:00'),
(2, 1, 2, 1, NULL, 0.00, '2026-06-20 00:00:00'),
(3, 1, 3, 7, NULL, 0.00, '2026-06-20 00:00:00'),
(4, 3, 8, 17, NULL, 0.00, '2026-06-21 00:00:00'),
(5, 3, 9, 19, NULL, 0.00, '2026-06-21 00:00:00'),
(6, 7, 20, 51, NULL, 0.00, '2026-06-22 00:00:00'),
(7, 7, 21, NULL, 'M&N', 0.00, '2026-06-22 00:00:00'),
(8, 9, 24, 61, NULL, 0.00, '2026-06-24 00:00:00'),
(9, 9, 1, NULL, 'PHUC LOC THO', 40000.00, '2026-06-24 00:00:00');

-- =============================================
-- 13. BẢNG ORDERS
-- =============================================
INSERT INTO `orders` (`id`, `order_code`, `user_id`, `total_price`, `status`, `payment_status`, `paid_amount`, `remaining_amount`, `shipping_address`, `receiver_name`, `receiver_phone`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'DH202606001', 4, 850000.00, 'COMPLETED', 'PAID', 850000.00, 0.00, '123 Đường Lê Lợi, Quận 1, TP.HCM', 'Lê Văn C', '0901000004', '2026-06-01 00:00:00', '2026-06-05 00:00:00', NULL),
(2, 'DH202606002', 4, 580000.00, 'SHIPPED', 'PAID', 580000.00, 0.00, '456 Đường Nguyễn Trãi, Quận 5, TP.HCM', 'Lê Văn C', '0901000004', '2026-06-10 00:00:00', '2026-06-27 00:00:00', NULL),
(3, 'DH202606003', 5, 720000.00, 'CONFIRMED', 'UNPAID', 0.00, 720000.00, '789 Đường Võ Thị Sáu, Quận 3, TP.HCM', 'Phạm Thị D', '0901000005', '2026-06-15 00:00:00', '2026-06-16 00:00:00', NULL),
(4, 'DH202606004', 6, 380000.00, 'PENDING', 'UNPAID', 0.00, 380000.00, '321 Đường Lý Tự Trọng, Quận 1, TP.HCM', 'Hoàng Văn E', '0901000006', '2026-06-20 00:00:00', '2026-06-20 00:00:00', NULL),
(5, 'DH202606005', 5, 260000.00, 'CANCELLED', 'REFUNDED', 260000.00, 0.00, '789 Đường Võ Thị Sáu, Quận 3, TP.HCM', 'Phạm Thị D', '0901000005', '2026-06-05 00:00:00', '2026-06-08 00:00:00', '2026-06-08 00:00:00'),
(6, 'DH202606006', 4, 790000.00, 'COMPLETED', 'PAID', 790000.00, 0.00, '123 Đường Lê Lợi, Quận 1, TP.HCM', 'Lê Văn C', '0901000004', '2026-06-18 00:00:00', '2026-06-22 00:00:00', NULL),
(7, 'DH202606007', 5, 380000.00, 'PENDING', 'UNPAID', 0.00, 380000.00, '789 Đường Võ Thị Sáu, Quận 3, TP.HCM', 'Phạm Thị D', '0901000005', '2026-06-25 00:00:00', '2026-06-25 00:00:00', NULL);

-- =============================================
-- 14. BẢNG ORDER_ITEMS
-- =============================================
INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `is_customized`, `customization_price`) VALUES
(1, 1, 1, 2, 400000.00, b'1', 50000.00),
(2, 1, 3, 1, 450000.00, b'0', NULL),
(3, 2, 5, 1, 580000.00, b'1', 30000.00),
(4, 3, 9, 1, 720000.00, b'0', NULL),
(5, 4, 6, 1, 380000.00, b'0', NULL),
(6, 5, 8, 4, 65000.00, b'0', NULL),
(7, 6, 16, 1, 890000.00, b'0', NULL),
(8, 6, 27, 1, 150000.00, b'0', NULL),
(9, 7, 25, 1, 350000.00, b'1', 30000.00);

-- =============================================
-- 15. BẢNG ORDER_ITEM_CUSTOMIZATIONS
-- =============================================
INSERT INTO `order_item_customizations` (`id`, `order_item_id`, `field_id`, `option_id`, `text_value`, `extra_price`, `created_at`) VALUES
(1, 1, 1, NULL, 'ALICE', 0.00, '2026-06-01 00:00:00'),
(2, 1, 2, 1, NULL, 0.00, '2026-06-01 00:00:00'),
(3, 1, 3, 7, NULL, 0.00, '2026-06-01 00:00:00'),
(4, 1, 4, NULL, 'Có', 50000.00, '2026-06-01 00:00:00'),
(5, 3, 8, 17, NULL, 0.00, '2026-06-10 00:00:00'),
(6, 3, 9, 19, NULL, 0.00, '2026-06-10 00:00:00'),
(7, 9, 23, 59, NULL, 0.00, '2026-06-25 00:00:00'),
(8, 9, 10, 22, NULL, 0.00, '2026-06-25 00:00:00'),
(9, 9, 11, 25, NULL, 0.00, '2026-06-25 00:00:00');

-- =============================================
-- 16. BẢNG ORDER_STATUS_HISTORY
-- =============================================
INSERT INTO `order_status_history` (`id`, `order_id`, `old_status`, `new_status`, `changed_at`) VALUES
(1, 1, NULL, 'PENDING', '2026-06-01 00:00:00'),
(2, 1, 'PENDING', 'CONFIRMED', '2026-06-02 00:00:00'),
(3, 1, 'CONFIRMED', 'SHIPPED', '2026-06-03 00:00:00'),
(4, 1, 'SHIPPED', 'COMPLETED', '2026-06-05 00:00:00'),
(5, 2, NULL, 'PENDING', '2026-06-10 00:00:00'),
(6, 2, 'PENDING', 'CONFIRMED', '2026-06-11 00:00:00'),
(7, 2, 'CONFIRMED', 'SHIPPED', '2026-06-12 00:00:00'),
(8, 3, NULL, 'PENDING', '2026-06-15 00:00:00'),
(9, 3, 'PENDING', 'CONFIRMED', '2026-06-16 00:00:00'),
(10, 4, NULL, 'PENDING', '2026-06-20 00:00:00'),
(11, 5, NULL, 'PENDING', '2026-06-05 00:00:00'),
(12, 5, 'PENDING', 'CANCELLED', '2026-06-08 00:00:00'),
(13, 6, NULL, 'PENDING', '2026-06-18 00:00:00'),
(14, 6, 'PENDING', 'CONFIRMED', '2026-06-19 00:00:00'),
(15, 6, 'CONFIRMED', 'SHIPPED', '2026-06-20 00:00:00'),
(16, 6, 'SHIPPED', 'COMPLETED', '2026-06-22 00:00:00'),
(17, 7, NULL, 'PENDING', '2026-06-25 00:00:00');

-- =============================================
-- 17. BẢNG PAYMENTS
-- =============================================
INSERT INTO `payments` (`id`, `order_id`, `payment_code`, `method`, `status`, `transaction_id`, `amount`, `paid_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'PAY202606001', 'VNPAY', 'SUCCESS', 'VNPAY_202606001', 850000.00, '2026-06-01 10:30:00', '2026-06-01 10:25:00', '2026-06-01 10:30:00'),
(2, 2, 'PAY202606002', 'MOMO', 'SUCCESS', 'MOMO_202606002', 580000.00, '2026-06-10 09:15:00', '2026-06-10 09:10:00', '2026-06-10 09:15:00'),
(3, 5, 'PAY202606005', 'COD', 'REFUNDED', 'COD_202606005', 260000.00, '2026-06-06 14:00:00', '2026-06-06 14:00:00', '2026-06-08 11:00:00'),
(4, 6, 'PAY202606006', 'ZALOPAY', 'SUCCESS', 'ZALOPAY_202606006', 790000.00, '2026-06-18 15:20:00', '2026-06-18 15:15:00', '2026-06-18 15:20:00');

-- =============================================
-- 18. BẢNG PAYMENT_HISTORY
-- =============================================
INSERT INTO `payment_history` (`id`, `payment_id`, `action`, `description`, `created_at`) VALUES
(1, 1, 'CREATE', 'Tạo thanh toán VNPAY', '2026-06-01 10:25:00'),
(2, 1, 'SUCCESS', 'Thanh toán thành công', '2026-06-01 10:30:00'),
(3, 2, 'CREATE', 'Tạo thanh toán MOMO', '2026-06-10 09:10:00'),
(4, 2, 'SUCCESS', 'Thanh toán thành công', '2026-06-10 09:15:00'),
(5, 3, 'CREATE', 'Tạo thanh toán COD', '2026-06-06 14:00:00'),
(6, 3, 'REFUNDED', 'Hoàn tiền đơn hàng', '2026-06-08 11:00:00'),
(7, 4, 'CREATE', 'Tạo thanh toán ZALOPAY', '2026-06-18 15:15:00'),
(8, 4, 'SUCCESS', 'Thanh toán thành công', '2026-06-18 15:20:00');

-- =============================================
-- 19. BẢNG REVIEWS
-- =============================================
INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `rating`, `comment`, `status`, `created_at`, `deleted_at`) VALUES
(1, 4, 1, 5, 'Sản phẩm rất đẹp, chất lượng tốt, đóng gói cẩn thận', 'VISIBLE', '2026-06-06 00:00:00', NULL),
(2, 4, 3, 4, 'Hộp gỗ đẹp nhưng giá hơi cao', 'VISIBLE', '2026-06-06 00:00:00', NULL),
(3, 5, 8, 5, 'Móc khóa da xinh xắn, thích hợp làm quà tặng', 'VISIBLE', '2026-06-10 00:00:00', NULL),
(4, 5, 9, 3, 'Vòng cổ đẹp nhưng dây hơi ngắn', 'VISIBLE', '2026-06-16 00:00:00', NULL),
(5, 4, 16, 5, 'Vòng cổ đá mặt trăng rất đẹp, mình rất thích', 'VISIBLE', '2026-06-23 00:00:00', NULL),
(6, 5, 25, 4, 'Đèn ngủ gỗ thông tạo không gian ấm áp', 'VISIBLE', '2026-06-22 00:00:00', NULL),
(7, 4, 27, 5, 'Khung ảnh gỗ chất lượng tốt, đơn giản mà tinh tế', 'VISIBLE', '2026-06-23 00:00:00', NULL);

-- =============================================
-- 20. BẢNG COMMENTS
-- =============================================
INSERT INTO `comments` (`id`, `product_id`, `user_id`, `content`, `status`, `parent_id`, `created_at`, `deleted_at`) VALUES
(1, 1, 5, 'Vòng tay này có thể khắc tên không ạ?', 'VISIBLE', NULL, '2026-06-02 00:00:00', NULL),
(2, 1, 2, 'Dạ có thể khắc tên và ngày tháng ạ', 'VISIBLE', 1, '2026-06-03 00:00:00', NULL),
(3, 3, 6, 'Hộp gỗ này có thể tùy chỉnh màu sắc không?', 'VISIBLE', NULL, '2026-06-08 00:00:00', NULL),
(4, 3, 2, 'Hiện tại mình có màu gỗ tự nhiên và màu nâu đậm ạ', 'VISIBLE', 3, '2026-06-09 00:00:00', NULL),
(5, 16, 6, 'Vòng này có thể tùy chỉnh độ dài không ạ?', 'VISIBLE', NULL, '2026-06-20 00:00:00', NULL),
(6, 16, 3, 'Dạ có thể tùy chỉnh theo yêu cầu ạ', 'VISIBLE', 5, '2026-06-21 00:00:00', NULL),
(7, 25, 5, 'Đèn này dùng pin hay sạc điện ạ?', 'VISIBLE', NULL, '2026-06-22 00:00:00', NULL),
(8, 25, 3, 'Dạ đèn sử dụng pin AA ạ', 'VISIBLE', 7, '2026-06-23 00:00:00', NULL),
(9, 11, 4, 'Bông tai này có nhiều màu không ạ?', 'VISIBLE', NULL, '2026-06-25 00:00:00', NULL);

-- =============================================
-- 21. BẢNG WISHLISTS
-- =============================================
INSERT INTO `wishlists` (`id`, `user_id`) VALUES
(1, 4);

-- =============================================
-- 22. BẢNG WISHLIST_ITEMS
-- =============================================
INSERT INTO `wishlist_items` (`id`, `wishlist_id`, `product_id`) VALUES
(1, 1, 5),
(2, 1, 9),
(3, 1, 6),
(4, 1, 16),
(5, 1, 29),
(6, 1, 48);

-- =============================================
-- 23. BẢNG EMAIL_VERIFICATIONS
-- =============================================
INSERT INTO `email_verifications` (`id`, `user_id`, `token`, `expired_at`, `is_verified`) VALUES
(1, 4, 'token_verify_001', '2026-02-15 00:00:00', 1),
(2, 5, 'token_verify_002', '2026-02-20 00:00:00', 1),
(3, 6, 'token_verify_003', '2026-03-01 00:00:00', 1),
(4, 1, 'token_verify_admin', '2026-01-15 00:00:00', 1),
(5, 2, 'token_verify_seller1', '2026-01-20 00:00:00', 1),
(6, 3, 'token_verify_seller2', '2026-01-25 00:00:00', 1);

-- =============================================
-- 24. BẢNG PASSWORD_RESETS
-- =============================================
INSERT INTO `password_resets` (`id`, `user_id`, `token`, `expired_at`) VALUES
(1, 4, 'reset_token_001', '2026-06-30 00:00:00'),
(2, 5, 'reset_token_002', '2026-07-01 00:00:00');

-- =============================================
-- 25. BẢNG PRODUCT_VIEWS
-- =============================================
INSERT INTO `product_views` (`id`, `product_id`, `user_id`, `viewed_at`) VALUES
(1, 1, 4, '2026-06-20 00:00:00'),
(2, 1, 5, '2026-06-21 00:00:00'),
(3, 3, 4, '2026-06-19 00:00:00'),
(4, 5, 6, '2026-06-18 00:00:00'),
(5, 9, 4, '2026-06-22 00:00:00'),
(6, 9, 5, '2026-06-20 00:00:00'),
(7, 11, 4, '2026-06-24 00:00:00'),
(8, 16, 5, '2026-06-23 00:00:00'),
(9, 16, 6, '2026-06-24 00:00:00'),
(10, 25, 4, '2026-06-22 00:00:00'),
(11, 29, 5, '2026-06-21 00:00:00'),
(12, 33, 4, '2026-06-25 00:00:00'),
(13, 37, 6, '2026-06-20 00:00:00'),
(14, 48, 4, '2026-06-26 00:00:00'),
(15, 50, 5, '2026-06-25 00:00:00');

-- =============================================
-- 26. BẢNG OAUTH_ACCOUNTS
-- =============================================
INSERT INTO `oauth_accounts` (`id`, `user_id`, `provider`, `provider_user_id`) VALUES
(1, 4, 'GOOGLE', 'google_user_12345'),
(2, 5, 'FACEBOOK', 'fb_user_67890'),
(3, 6, 'GOOGLE', 'google_user_67890');

-- =============================================
-- 27. BẢNG PROMOTIONS
-- =============================================
INSERT INTO `promotions` (`id`, `active`, `code`, `discount_type`, `discount_value`, `end_date`, `max_discount_amount`, `min_order_value`, `name`, `start_date`, `usage_limit`, `used_count`, `product_id`, `seller_id`) VALUES
(1, b'1', 'PROMO_SUMMER', 'PERCENTAGE', 15.00, '2026-08-31 23:59:59', 100000.00, 500000.00, 'Khuyến mãi hè', '2026-06-01 00:00:00', 100, 45, NULL, 2),
(2, b'1', 'PROMO_WOODEN', 'FIXED_AMOUNT', 50000.00, '2026-07-31 23:59:59', 50000.00, 300000.00, 'Giảm giá đồ gỗ', '2026-06-15 00:00:00', 50, 12, 3, 2),
(3, b'1', 'PROMO_BAG', 'PERCENTAGE', 10.00, '2026-07-15 23:59:59', 50000.00, 200000.00, 'Giảm giá túi', '2026-06-15 00:00:00', 80, 23, 4, 3),
(4, b'1', 'PROMO_WOOD', 'PERCENTAGE', 12.00, '2026-08-31 23:59:59', 80000.00, 400000.00, 'Khuyến mãi đồ gỗ', '2026-06-20 00:00:00', 60, 18, 3, 2),
(5, b'1', 'PROMO_BESTSELLER', 'FIXED_AMOUNT', 30000.00, '2026-07-31 23:59:59', 30000.00, 200000.00, 'Giảm giá sản phẩm bán chạy', '2026-06-25 00:00:00', 100, 35, 1, 2);

-- =============================================
-- 28. BẢNG VERIFICATION_TOKEN
-- =============================================
INSERT INTO `verification_token` (`id`, `expiry_date`, `token`, `user_id`) VALUES
(1, '2026-02-15 00:00:00', 'verify_token_001', 4),
(2, '2026-02-20 00:00:00', 'verify_token_002', 5),
(3, '2026-03-01 00:00:00', 'verify_token_003', 6),
(4, '2026-01-15 00:00:00', 'verify_token_admin', 1),
(5, '2026-01-20 00:00:00', 'verify_token_seller1', 2),
(6, '2026-01-25 00:00:00', 'verify_token_seller2', 3);