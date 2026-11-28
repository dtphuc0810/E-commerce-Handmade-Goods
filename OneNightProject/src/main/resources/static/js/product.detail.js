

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

        const productId = getProductId();

        const [productResponse, promotionResponse] =
            await Promise.all([

                fetch(`http://localhost:8081/api/v1/products/${productId}`),

                fetch(`http://localhost:8081/api/v1/seller/promotions/${productId}/product`)

            ]);

        if (!productResponse.ok) {

            throw new Error(
                "Cannot load product"
            );

        }

        const product =
            await productResponse.json();

        console.log("Product:", product);

        let promotion = null;

        // Khuyến mãi là tùy chọn: endpoint có thể trả 200 với body RỖNG
        // (sản phẩm không có KM). Gọi .json() trên body rỗng sẽ ném lỗi,
        // nên đọc text trước và chỉ parse khi có nội dung. Bọc try riêng
        // để lỗi khuyến mãi không chặn việc hiển thị sản phẩm.
        try {

            if (promotionResponse.ok) {

                const promotionText =
                    await promotionResponse.text();

                promotion = promotionText
                    ? JSON.parse(promotionText)
                    : null;

                console.log("Promotion:", promotion);

            }

        } catch (promotionError) {

            console.warn(
                "Không có khuyến mãi hoặc lỗi parse khuyến mãi:",
                promotionError
            );

            promotion = null;

        }

        renderProduct(
            product,
            promotion
        );

        await createProductView(product.id);

    } catch (error) {

        console.error(error);

        alert("Cannot load product");

    }

}

// =========================
// RENDER PRODUCT
// =========================

function renderProduct(
    product,
    promotion
) {
    console.log("1");
    document.getElementById(
        "product-name"
    ).textContent =
        product.name;

    // Nút "Cá nhân hóa": chỉ hiện khi sản phẩm cho phép tùy chỉnh,
    // và mang theo id để trang custom-product.html tải đúng sản phẩm.
    const customizeLink =
        document.getElementById("customize-link");

    if (customizeLink) {

        if (product.allowCustomization) {

            customizeLink.href =
                `custom-product.html?id=${product.id}`;

            customizeLink.classList.remove("d-none");

        } else {

            customizeLink.classList.add("d-none");
        }
    }

    const pageTitle =
        document.getElementById(
            "page-product-title"
        );
    if (pageTitle) pageTitle.textContent = product.name;

    console.log("2");

    const priceElement =
        document.getElementById(
            "product-price"
        );

    console.log("3");

    if (promotion) {

        console.log("4");

        const discountPrice =
            calculatePromotionPrice(
                product.price,
                promotion
            );

        console.log("5");

        const discountPercent =
            calculateDiscount(
                product.price,
                discountPrice
            );

        console.log("6");

        priceElement.innerHTML = `

        <span class="h4 text-danger font-weight-bold">

            ${formatPrice(discountPrice)}

        </span>

        <br>

        <del class="text-muted">

            ${formatPrice(product.price)}

        </del>

        <span class="badge badge-danger ml-2">

            -${discountPercent}%

        </span>

    `;

    } else {

        priceElement.innerHTML = `

        <span class="h4 text-accent font-weight-bold">

            ${formatPrice(product.price)}

        </span>

    `;

    }

    document.getElementById(
        "product-stock"
    ).innerHTML =
        `<i class="czi-security-check"></i>
         Còn hàng (${product.stock})`;

    document.getElementById(
        "product-description"
    ).innerHTML =
        `<li>${product.description}</li>`;

    document.getElementById(
        "product-information"
    ).innerHTML =
        `
        <li>Mã sản phẩm: ${product.id}</li>
        <li>Danh mục: ${product.categoryName ?? "—"}</li>
        <li>Cá nhân hóa: ${product.allowCustomization ? "Có thể khắc/cá nhân hóa theo yêu cầu" : "Không hỗ trợ"}</li>
        <li>Tồn kho: ${product.stock}</li>
        `;

    renderGallery(
        product.images
    );

    renderQuantity(
        product.stock
    );
}

// =========================
// GALLERY (ảnh sản phẩm thật)
// =========================

function renderGallery(images) {

    const mainImage =
        document.getElementById(
            "main-product-image"
        );

    const thumbs =
        document.getElementById(
            "product-thumbs"
        );

    if (!mainImage || !thumbs) return;

    const urls =
        (images && images.length > 0)
            ? images.map(img => img.imageUrl)
            : ["img/shop/catalog/06.jpg"];

    mainImage.src = urls[0];

    thumbs.innerHTML = urls
        .map((url, index) => `
            <a href="#"
               class="hm-thumb ${index === 0 ? "active" : ""}"
               onclick="selectProductImage(event, '${url}', this)">
                <img src="${url}" alt="Ảnh sản phẩm ${index + 1}">
            </a>
        `)
        .join("");
}

function selectProductImage(event, url, el) {

    event.preventDefault();

    document.getElementById(
        "main-product-image"
    ).src = url;

    document
        .querySelectorAll("#product-thumbs .hm-thumb")
        .forEach(t => t.classList.remove("active"));

    el.classList.add("active");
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

function calculatePromotionPrice(
    price,
    promotion
) {

    let finalPrice =
        Number(price);

    if (
        promotion.discountType ===
        "PERCENTAGE"
    ) {

        let discount =
            finalPrice *
            Number(
                promotion.discountValue
            ) / 100;

        if (
            promotion.maxDiscountAmount &&
            discount >
            Number(
                promotion.maxDiscountAmount
            )
        ) {

            discount =
                Number(
                    promotion.maxDiscountAmount
                );

        }

        finalPrice -= discount;

    } else {

        finalPrice -=
            Number(
                promotion.discountValue
            );

    }

    return Math.max(
        finalPrice,
        0
    );

}

function calculateDiscount(
    originalPrice,
    discountPrice
) {

    return Math.round(
        (
            (originalPrice - discountPrice)
            / originalPrice
        ) * 100
    );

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
                       "Content-Type": "application/json",
                       Authorization: `Bearer ${localStorage.getItem("accessToken")}`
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

async function createProductView(productId) {

    const token =
        localStorage.getItem("accessToken");

    // Chưa đăng nhập thì không lưu lượt xem
    if (!token) {
        return;
    }

    try {

        const response =
            await fetch(

                `${VIEW_API}/${productId}/view`,

                {

                    method: "POST",

                    headers: {

                        Authorization:
                            `Bearer ${token}`

                    }

                }

            );

        console.log(response);

        if (!response.ok) {

            throw new Error(
                "Create product view failed"
            );

        }

    }

    catch (e) {

        console.error(
            "Create view error:",
            e
        );

    }

}