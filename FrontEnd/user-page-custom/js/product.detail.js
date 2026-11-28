document.addEventListener(
    "DOMContentLoaded",
    () => {

        loadProduct();

        document
            .getElementById("add-cart-form")
            .addEventListener(
                "submit",
                handleAddToCart
            );
    }
);

// =========================
// GET PRODUCT ID
// =========================

function getProductId() {

    const params =
        new URLSearchParams(
            window.location.search
        );

    return params.get("id");
}

// =========================
// LOAD PRODUCT
// =========================

async function loadProduct() {

    try {

        const productId =
            getProductId();

        const response =
            await fetch(
                `http://localhost:8081/api/v1/products/${productId}`
            );

        if (!response.ok) {

            throw new Error(
                "Cannot load product"
            );
        }

        const product =
            await response.json();

        renderProduct(product);

    } catch (error) {

        console.error(error);

        alert(
            "Cannot load product"
        );
    }
}

// =========================
// RENDER PRODUCT
// =========================

function renderProduct(product) {

    document.getElementById(
        "product-name"
    ).textContent =
        product.name;

    document.getElementById(
        "product-price"
    ).textContent =
        formatPrice(product.price);

    document.getElementById(
        "product-stock"
    ).innerHTML =
        `<i class="czi-security-check"></i>
         Available (${product.stock})`;

    document.getElementById(
        "product-description"
    ).innerHTML =
        `<li>${product.description}</li>`;

    document.getElementById(
        "product-information"
    ).innerHTML =
        `
        <li>Product ID: ${product.id}</li>
        <li>Seller ID: ${product.sellerId}</li>
        <li>Status: ${product.status}</li>
        <li>Stock: ${product.stock}</li>
        `;

    renderQuantity(
        product.stock
    );

    renderGallery(
        product.images
    );
}

// =========================
// GALLERY
// =========================

function renderGallery(images) {

    if (!images || images.length === 0) {
        return;
    }

    const previewItems =
        document.querySelectorAll(
            ".cz-preview .cz-preview-item"
        );

    const thumbs =
        document.querySelectorAll(
            ".cz-thumblist .cz-thumblist-item:not(.video-item)"
        );

    previewItems.forEach((item, i) => {

        if (i < images.length) {

            const url = images[i].imageUrl;
            const img = item.querySelector("img");

            img.src = url;
            img.setAttribute("data-zoom", url);
            item.style.display = "";

        } else {
            item.style.display = "none";
        }
    });

    thumbs.forEach((thumb, i) => {

        if (i < images.length) {

            thumb.querySelector("img").src =
                images[i].imageUrl;
            thumb.style.display = "";

        } else {
            thumb.style.display = "none";
        }
    });
}

// =========================
// QUANTITY
// =========================

function renderQuantity(stock) {

    const select =
        document.getElementById(
            "product-quantity"
        );

    let html = "";

    for (
        let i = 1;
        i <= stock;
        i++
    ) {

        html += `
            <option value="${i}">
                ${i}
            </option>
        `;
    }

    select.innerHTML =
        html;
}

// =========================
// FORMAT PRICE
// =========================

function formatPrice(price) {

    return new Intl.NumberFormat(
        "vi-VN"
    ).format(price) + " ₫";
}

// =========================
// ADD TO CART
// =========================

async function handleAddToCart(event) {

    event.preventDefault();

    try {

        const productId =
            getProductId();

        const quantity =
            Number(
                document.getElementById(
                    "product-quantity"
                ).value
            );

        const response =
            await fetch(
                "http://localhost:8081/api/v1/carts",
                {
                    method: "POST",
                    headers: {
                        "Content-Type":
                            "application/json",

                        Authorization:
                            `Bearer ${localStorage.getItem("accessToken")}`
                    },
                }
            );

        if (!response.ok) {

            throw new Error(
                "Add cart failed"
            );
        }

        const data =
            await response.json();

        handleCreateCartItem(
            data.id,
            productId,
            quantity
        );

        console.log(
            "Cart item created:",
            data
        );

        alert(
            "Added to cart successfully"
        );

    } catch (error) {

        console.error(error);

        alert(
            "Add to cart failed"
        );
    }
}

async function handleCreateCartItem(
    cartId,
    productId,
    quantity
) {

    const request = {
        cartId,
        productId,
        quantity
    };

    const response = await fetch(
        "http://localhost:8081/api/v1/carts/items",
               {
                    method: "POST",
                    headers: {
                        "Content-Type":
                            "application/json"
                    },
                    body: JSON.stringify(request)
                }
    );

    if (!response.ok) {
        throw new Error(
            "Cannot create cart item"
        );
    }

    const data =
        await response.json();

    console.log(data);

    return data;
}