// =====================================================
// BƯỚC GIAO HÀNG (checkout-shipping.html)
// Trang tĩnh: chỉ cần mang orderId từ URL chuyển tiếp sang
// bước Thanh toán để không đứt chuỗi orderId của luồng checkout.
// =====================================================

document.addEventListener(
    "DOMContentLoaded",
    () => {

        const params =
            new URLSearchParams(
                window.location.search
            );

        const orderId =
            params.get("orderId");

        if (!orderId) {
            return;
        }

        // Gắn orderId vào mọi nút "Tiếp tục: Thanh toán"
        document
            .querySelectorAll('a[href="checkout-payment.html"]')
            .forEach(link => {

                link.href =
                    `checkout-payment.html?orderId=${orderId}`;
            });
    }
);
