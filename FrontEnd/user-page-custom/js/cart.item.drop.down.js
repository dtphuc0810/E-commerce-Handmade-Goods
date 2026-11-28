async function loadCart() {

    try {

        const token = localStorage.getItem("accessToken");

        if (!token) {
            return;
        }

        const response = await fetch(
            "http://localhost:8081/api/v1/carts",
            {
                method: "GET",
                headers: {
                    Authorization: `Bearer ${token}`
                }
            }
        );

        if (!response.ok) {
            return;
        }

        const data = await response.json();

        const items = data.cartItems ?? [];

        renderCart(items);

        renderCartItemCount(items.length);

    } catch (error) {

        console.error(error);
    }
}


function renderCartItemCount(count) {

    const badge =
        document.getElementById("number-cart-item");

    if (badge) {
        badge.textContent = count;
    }
}

function renderCart(cartItems) {

    const container =
        document.getElementById("cart-items");

    if (!container) {
        return;
    }

    if (!cartItems || cartItems.length === 0) {

        container.innerHTML =
            `<p class="text-muted text-center py-3 font-size-sm">
                Giỏ hàng trống
            </p>`;

        const subtotalEl =
            document.getElementById("cart-subtotal");

        if (subtotalEl) {
            subtotalEl.textContent = formatPrice(0);
        }

        return;
    }

    let subtotal = 0;

    container.innerHTML = cartItems.map(item => {

        subtotal += Number(item.itemTotal ?? 0);

        const productName =
            item.product?.name ?? `Sản phẩm #${item.id}`;

        const imageUrl =
            (item.product?.images?.length > 0)
                ? item.product.images[0].imageUrl
                : "img/shop/cart/widget/04.jpg";

        const productLink =
            item.product?.id
                ? `shop-single-v1.html?id=${item.product.id}`
                : "#";

        return `
            <div class="widget-cart-item py-2 border-bottom">

                <button
                    class="close text-danger"
                    type="button"
                    onclick="removeCartItem(${item.id})">

                    <span>&times;</span>

                </button>

                <div class="media align-items-center">

                    <a class="d-block mr-2" href="${productLink}">

                        <img
                            width="64"
                            src="${imageUrl}"
                            alt="${productName}"
                            style="height:64px;object-fit:cover;">

                    </a>

                    <div class="media-body">

                        <h6 class="widget-product-title">

                            <a href="${productLink}">
                                ${productName}
                            </a>

                        </h6>

                        <div class="widget-product-meta">

                            <span class="text-accent mr-2">
                                ${formatPrice(Number(item.itemTotal ?? 0))}
                            </span>

                            <span class="text-muted">
                                x ${item.quantity}
                            </span>

                        </div>

                    </div>

                </div>

            </div>
        `;

    }).join("");

    const subtotalEl =
        document.getElementById("cart-subtotal");

    if (subtotalEl) {
        subtotalEl.textContent = formatPrice(subtotal);
    }
}

async function removeCartItem(cartItemId) {

    try {

        const token = localStorage.getItem("accessToken");

        const response = await fetch(
            `http://localhost:8081/api/v1/carts/items/${cartItemId}`,
            {
                method: "DELETE",
                headers: {
                    Authorization: `Bearer ${token}`
                }
            }
        );

        if (!response.ok) {
            throw new Error("Cannot remove item");
        }

        loadCart();

    } catch (error) {

        console.error(error);
    }
}

function formatPrice(price) {

    return new Intl.NumberFormat(
        "vi-VN"
    ).format(price) + "₫";
}

loadCart();
