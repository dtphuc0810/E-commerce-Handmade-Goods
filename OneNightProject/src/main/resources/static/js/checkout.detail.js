document.addEventListener(
    "DOMContentLoaded",
    () => {

        document
            .getElementById("create-order-btn")
            ?.addEventListener(
                "click",
                createOrder
            );
    }
);

// Ghi chú: tóm tắt đơn hàng (order summary) được render bởi checkout.summary.js
// dùng chung cho tất cả các bước checkout.

// =====================
// CREATE ORDER
// =====================

async function createOrder() {

    try {

        const fullName =
            document
                .getElementById("checkout-fn")
                .value
                .trim();

        const phoneNumber =
            document
                .getElementById("checkout-phone")
                .value
                .trim();

        const shippingAddress =
            document
                .getElementById("checkout-address")
                .value
                .trim();

        const sameAddress =
            document
                .getElementById("same-address")
                .checked;

        // Validate

        if (
            !fullName ||
            !phoneNumber ||
            !shippingAddress
        ) {

            alert(
                "Vui lòng điền đầy đủ thông tin bắt buộc"
            );

            return;
        }

        const request = {

            fullName,
            phoneNumber,
            shippingAddress
        };


        const response =
            await fetch(
                "http://localhost:8081/api/v1/orders",
                {
                    method: "POST",

                    headers: {
                        "Content-Type":
                            "application/json",

                        Authorization:
                            `Bearer ${localStorage.getItem("accessToken")}`
                    },

                    body:
                        JSON.stringify(
                            request
                        )
                }
            );


        if (!response.ok) {

            throw new Error(
                "Create order failed"
            );
        }

        const order =
            await response.json();

        console.log(
            "Order created:",
            order
        );

        alert(
            "Tạo đơn hàng thành công"
        );

        // Sang bước 3: Vận chuyển (mang theo orderId để nối tiếp luồng)
        window.location.href =
            `checkout-shipping.html?orderId=${order.id}`;

    } catch (error) {

        console.error(error);

        alert(
            "Không thể tạo đơn hàng"
        );
    }
}
