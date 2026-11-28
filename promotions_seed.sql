use one_night_project;

-- =============================================
-- 8 PROMOTIONS cho sản phẩm thật (id 51-58)
-- apply_type = PRODUCT (khuyến mãi gắn trực tiếp sản phẩm)
-- Bỏ cột id -> dùng AUTO_INCREMENT, tránh đụng id có sẵn
-- seller_id = 2 (Nguyễn Văn A). Đổi lại cho khớp chủ sản phẩm thật nếu cần.
-- =============================================
INSERT INTO `promotions`
  (`active`, `code`, `discount_type`, `discount_value`, `end_date`, `max_discount_amount`,
   `min_order_value`, `name`, `start_date`, `usage_limit`, `used_count`,
   `apply_type`, `product_id`, `seller_id`)
VALUES
-- 51 Áo len đan tay handmade (350.000đ)
(b'1', 'AOLEN15',   'PERCENTAGE',   15.00, '2026-09-30 23:59:59',  60000.00, 300000.00, 'Giảm 15% Áo len đan tay',        '2026-07-01 00:00:00', 100, 0, 'PRODUCT', 51, 2),
-- 52 Bát gỗ tự nhiên làm thủ công (120.000đ)
(b'1', 'BATGO20K',  'FIXED_AMOUNT', 20000.00, '2026-09-30 23:59:59', 20000.00, 100000.00, 'Giảm 20K Bát gỗ thủ công',       '2026-07-01 00:00:00',  80, 0, 'PRODUCT', 52, 2),
-- 53 Chậu cây gỗ mini để bàn (45.000đ)
(b'1', 'CHAUCAY10', 'PERCENTAGE',   10.00, '2026-09-30 23:59:59',  10000.00,  40000.00, 'Giảm 10% Chậu cây gỗ mini',     '2026-07-01 00:00:00', 120, 0, 'PRODUCT', 53, 2),
-- 54 Đèn ngủ gỗ thủ công (280.000đ)
(b'1', 'DENNGU40K', 'FIXED_AMOUNT', 40000.00, '2026-09-30 23:59:59', 40000.00, 250000.00, 'Giảm 40K Đèn ngủ gỗ',            '2026-07-01 00:00:00',  60, 0, 'PRODUCT', 54, 2),
-- 55 Đế giữ điện thoại bằng gỗ (35.000đ)
(b'1', 'DEDT20',    'PERCENTAGE',   20.00, '2026-09-30 23:59:59',  10000.00,  30000.00, 'Giảm 20% Đế điện thoại gỗ',      '2026-07-01 00:00:00', 150, 0, 'PRODUCT', 55, 2),
-- 56 Đồng hồ treo tường bằng gỗ (250.000đ)
(b'1', 'DONGHO12',  'PERCENTAGE',   12.00, '2026-09-30 23:59:59',  40000.00, 200000.00, 'Giảm 12% Đồng hồ treo tường',   '2026-07-01 00:00:00',  70, 0, 'PRODUCT', 56, 2),
-- 57 Giá sách gỗ đứng mini (450.000đ)
(b'1', 'GIASACH70K','FIXED_AMOUNT', 70000.00, '2026-09-30 23:59:59', 70000.00, 400000.00, 'Giảm 70K Giá sách gỗ mini',      '2026-07-01 00:00:00',  50, 0, 'PRODUCT', 57, 2),
-- 58 Giỏ xách bằng len đan tay (180.000đ)
(b'1', 'GIOXACH15', 'PERCENTAGE',   15.00, '2026-09-30 23:59:59',  30000.00, 150000.00, 'Giảm 15% Giỏ xách len đan tay', '2026-07-01 00:00:00',  90, 0, 'PRODUCT', 58, 2);
