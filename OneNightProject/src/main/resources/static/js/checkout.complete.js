// =====================================================
// TRANG HOÀN TẤT ĐƠN HÀNG (checkout-complete.html)
// Hiển thị mã đơn hàng thật nếu URL có ?orderId=...
// (COD chuyển sang trang này kèm orderId). Không có thì ẩn dòng mã đơn.
// =====================================================

document.addEventListener(
    "DOMContentLoaded",
    () => {

        const orderId =
            new URLSearchParams(window.location.search)
                .get("orderId");

        const line =
            document.getElementById("order-code-line");

        const code =
            document.getElementById("order-code");

        if (orderId && line && code) {

            code.textContent = `#${orderId}`;

            line.style.display = "";
        }
    }
);
