// =====================================================
// TÓM TẮT ĐƠN HÀNG (dùng chung cho các bước checkout)
// Render bằng dữ liệu giỏ hàng thật từ API /carts.
// Chỉ chạy khi trang có khối #summary-items.
// =====================================================

document.addEventListener(
    "DOMContentLoaded",
    loadOrderSummary
);

async function loadOrderSummary() {

    // Trang không có khối tóm tắt thì bỏ qua
    if (!document.getElementById("summary-items")) {
        return;
    }

    const token =
        localStorage.getItem("accessToken");

    if (!token) {

        renderOrderSummaryEmpty();

        return;
    }

    try {

        const response =
            await fetch(
                "http://localhost:8081/api/v1/carts",
                {
                    method: "GET",
                    headers: {
                        Authorization:
                            `Bearer ${token}`
                    }
                }
            );

        if (!response.ok) {
            throw new Error("Cannot load cart");
        }

        const cart =
            await response.json();

        renderOrderSummary(cart);

    } catch (error) {

        console.error(
            "Load order summary error:",
            error
        );

        renderOrderSummaryEmpty();
    }
}

function renderOrderSummary(cart) {

    const itemsEl =
        document.getElementById("summary-items");

    const subtotalEl =
        document.getElementById("summary-subtotal");

    const totalEl =
        document.getElementById("summary-total");

    if (
        !cart.cartItems ||
        cart.cartItems.length === 0
    ) {

        renderOrderSummaryEmpty();

        return;
    }

    if (itemsEl) {

        itemsEl.innerHTML =
            cart.cartItems.map(item => {

                const product = item.product;

                const image =
                    product.images &&
                    product.images.length > 0
                        ? product.images[0].imageUrl
                        : "img/no-image.png";

                return `
                    <div class="media align-items-center pb-2 mb-2 border-bottom">

                        <a class="d-block mr-2"
                           href="shop-single-v1.html?id=${product.id}">

                            <img
                                width="64"
                                src="${image}"
                                alt="${product.name}">

                        </a>

                        <div class="media-body">

                            <h6 class="widget-product-title">

                                <a href="shop-single-v1.html?id=${product.id}">
                                    ${product.name}
                                </a>

                            </h6>

                            <div class="widget-product-meta">

                                <span class="text-accent mr-2">
                                    ${formatSummaryPrice(item.itemTotal)}
                                </span>

                                <span class="text-muted">
                                    x ${item.quantity}
                                </span>

                            </div>

                        </div>

                    </div>
                `;

            }).join("");
    }

    if (subtotalEl) {
        subtotalEl.textContent =
            formatSummaryPrice(cart.totalPrice);
    }

    if (totalEl) {
        totalEl.textContent =
            formatSummaryPrice(cart.totalPrice);
    }
}

function renderOrderSummaryEmpty() {

    const itemsEl =
        document.getElementById("summary-items");

    const subtotalEl =
        document.getElementById("summary-subtotal");

    const totalEl =
        document.getElementById("summary-total");

    if (itemsEl) {
        itemsEl.innerHTML = `
            <div class="text-center text-muted py-3">
                Giỏ hàng của bạn đang trống
            </div>
        `;
    }

    if (subtotalEl) {
        subtotalEl.textContent = "0₫";
    }

    if (totalEl) {
        totalEl.textContent = "0₫";
    }
}

function formatSummaryPrice(price) {

    if (price == null) {
        return "0₫";
    }

    return new Intl.NumberFormat("vi-VN")
        .format(Number(price)) + "₫";
}
