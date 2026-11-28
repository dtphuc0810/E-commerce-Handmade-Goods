const TRENDING_PRODUCT_API =
    "http://localhost:8081/api/v1/products/trending";

const WISHLIST_API =
    "http://localhost:8081/api/v1/wishlist";

const PROMOTION_API =
    "http://localhost:8081/api/v1/seller/promotions";

document.addEventListener(
    "DOMContentLoaded",
    loadTrendingProducts
);

// ==========================
// LOAD TRENDING PRODUCTS
// ==========================

async function loadTrendingProducts() {

    try {

        const response =
            await fetch(TRENDING_PRODUCT_API);

        if (!response.ok) {

            throw new Error(
                "Cannot load trending products"
            );

        }

        let products =
            await response.json();

        // Fallback: khi DB chưa ghi nhận lượt xem nào (chưa có sản phẩm
        // "trending"), hiển thị các sản phẩm mới nhất để trang chủ luôn
        // có dữ liệu thật thay vì để trống.
        if (!products || products.length === 0) {

            const fallbackResponse =
                await fetch(
                    "http://localhost:8081/api/v1/products?page=0&size=8&sortBy=id&ascending=false"
                );

            if (fallbackResponse.ok) {

                const pageData =
                    await fallbackResponse.json();

                products = pageData.content || [];

            }

        }

        await renderTrendingProducts(products);

    } catch (error) {

        console.error(
            "Load trending products error:",
            error
        );

    }

}

async function getProductPromotion(productId) {

    try {

        const response = await fetch(
            `${PROMOTION_API}/${productId}/product`
        );

        if (!response.ok) {
            return null;
        }

        return await response.json();

    } catch (e) {

        console.error(e);

        return null;

    }

}

// ==========================
// RENDER PRODUCTS
// ==========================

async function renderTrendingProducts(products) {

    const container =
        document.getElementById(
            "trending-product-list"
        );

    if (!container) {

        return;

    }

    if (!products || products.length === 0) {

        container.innerHTML = `

            <div class="col-12 text-center">

                <h5>
                    Chưa có sản phẩm nổi bật
                </h5>

            </div>

        `;

        return;

    }

    const token =
        localStorage.getItem("accessToken");

    let html = "";

    for (const product of products) {

        let checkWishlist = false;

        if (token) {

            try {

                const response =
                    await fetch(

                        `${WISHLIST_API}/${product.id}/check`,

                        {

                            headers: {

                                Authorization:
                                    `Bearer ${token}`

                            }

                        }

                    );

                if (response.ok) {

                    checkWishlist =
                        await response.json();

                }

            } catch (error) {

                console.error(
                    error
                );

            }



        }

        const promotion =
            await getProductPromotion(product.id);

        html += createTrendingProductCard(
            product,
            checkWishlist,
            promotion
        );

    }

    container.innerHTML = html;

}



// ==========================
// PRODUCT CARD
// ==========================

function createTrendingProductCard(
    product,
    checkWishlist = false,
    promotion = null
) {

    const imageUrl =
        (product.images && product.images.length > 0)
            ? product.images[0].imageUrl
            : "img/shop/catalog/06.jpg";

    let discountPrice = product.price;
    let hasDiscount = false;

    if (promotion) {

        if (promotion.discountType === "PERCENTAGE") {

            discountPrice =
                product.price -
                product.price *
                promotion.discountValue / 100;

        } else {

            discountPrice =
                product.price -
                promotion.discountValue;

        }

        if (discountPrice < 0) {
            discountPrice = 0;
        }

        hasDiscount =
            discountPrice < product.price;
    }

    return `

        <div class="col-lg-3 col-md-4 col-sm-6 px-2 mb-4">

            <div class="card product-card h-100">

                ${
        hasDiscount
            ?
            `
                        <span class="badge badge-danger badge-shadow">

                            -${calculateDiscount(
                                product.price,
                                discountPrice
                            )}%
            
                                    </span>
                                    `
                        :
                        ""
                }

                <a
                    href="#"
                    class="btn-wishlist btn-sm"
                    data-wishlisted="${checkWishlist}"
                    onclick="toggleWishlist(event, ${product.id}, this)">

                    <i class="czi-heart ${checkWishlist ? "text-danger" : ""}"></i>

                </a>

                <a
                    class="card-img-top d-block overflow-hidden"
                    href="shop-single-v1.html?id=${product.id}">

                    <img
                        src="${imageUrl}"
                        alt="${product.name}"
                        style="width: 100%; height: 240px; object-fit: cover;">

                </a>

                <div class="card-body py-2">

                    <a
                        class="product-meta d-block font-size-xs pb-1"
                        href="#">

                        ${product.categoryName || ""}

                    </a>

                    <h3 class="product-title font-size-sm">

                        <a
                            href="shop-single-v1.html?id=${product.id}">

                            ${product.name}

                        </a>

                    </h3>

                    <div class="d-flex justify-content-between">

                        <div class="product-price">

                            ${
        hasDiscount
            ?
            `
                                    <span class="text-accent">

                                        ${formatPrice(discountPrice)}

                                    </span>

                                    <del class="font-size-sm text-muted ml-2">

                                        ${formatPrice(product.price)}

                                    </del>
                                    `
            :
            `
                                    <span class="text-accent">

                                        ${formatPrice(product.price)}

                                    </span>
                                    `
    }

                        </div>

                    </div>

                </div>

                <div class="card-body card-body-hidden">

                    <button
                        class="btn btn-primary btn-sm btn-block mb-2"
                        onclick="addToCart(${product.id})">

                        <i class="czi-cart font-size-sm mr-1"></i>

                        Thêm vào giỏ

                    </button>

                    <div class="text-center">

                        <a
                            class="nav-link-style font-size-ms"
                            href="#"
                            onclick="quickView(event, ${product.id})">

                            <i class="czi-eye align-middle mr-1"></i>

                            Xem nhanh

                        </a>

                    </div>

                </div>

            </div>

        </div>

    `;

}

// ==========================
// TOGGLE WISHLIST
// ==========================

async function toggleWishlist(
    event,
    productId,
    element
) {

    event.preventDefault();

    const token =
        localStorage.getItem("accessToken");

    if (!token) {

        alert("Vui lòng đăng nhập!");

        return;

    }

    const wishlisted =
        element.dataset.wishlisted === "true";

    try {

        const response =
            await fetch(

                `${WISHLIST_API}/${productId}`,

                {

                    method:
                        wishlisted
                            ? "DELETE"
                            : "POST",

                    headers: {

                        Authorization:
                            `Bearer ${token}`

                    }

                }

            );

        if (!response.ok) {

            throw new Error(
                "Wishlist request failed."
            );

        }

        const icon =
            element.querySelector("i");

        if (wishlisted) {

            icon.classList.remove(
                "text-danger"
            );

            element.dataset.wishlisted =
                "false";

        } else {

            icon.classList.add(
                "text-danger"
            );

            element.dataset.wishlisted =
                "true";

        }

    } catch (error) {

        console.error(
            "Wishlist error:",
            error
        );

        alert(
            "Không thể cập nhật danh sách yêu thích"
        );

    }

}

// ==========================
// FORMAT PRICE
// ==========================

function formatPrice(price) {

    return new Intl.NumberFormat(
        "vi-VN"
    ).format(price) + " ₫";

}

// ==========================
// CALCULATE DISCOUNT
// ==========================

function calculateDiscount(
    originalPrice,
    discountPrice
) {

    return Math.round(

        (
            (
                originalPrice -
                discountPrice
            )
            /
            originalPrice
        ) * 100

    );

}
// ==========================
// QUICK VIEW (xem nhanh - render dữ liệu thật từ database)
// ==========================

async function quickView(event, productId) {

    if (event) {
        event.preventDefault();
    }

    try {

        const [productResponse, promotionResponse] =
            await Promise.all([

                fetch(`http://localhost:8081/api/v1/products/${productId}`),

                fetch(`http://localhost:8081/api/v1/seller/promotions/${productId}/product`)

            ]);

        if (!productResponse.ok) {

            throw new Error("Cannot load product");

        }

        const product =
            await productResponse.json();

        let promotion = null;

        // Khuyến mãi tùy chọn: endpoint có thể trả 200 với body rỗng.
        if (promotionResponse.ok) {

            const promotionText =
                await promotionResponse.text();

            promotion = promotionText
                ? JSON.parse(promotionText)
                : null;

        }

        renderQuickView(product, promotion);

        if (window.jQuery) {

            jQuery("#quick-view").modal("show");

        }

    } catch (error) {

        console.error(error);

        alert("Không tải được sản phẩm");

    }

}

function renderQuickView(product, promotion) {

    const titleEl =
        document.getElementById("quick-view-title");

    const bodyEl =
        document.getElementById("quick-view-body");

    if (!titleEl || !bodyEl) {
        return;
    }

    titleEl.innerHTML = `
        <a href="shop-single-v1.html?id=${product.id}"
           data-toggle="tooltip"
           data-placement="right"
           title="Đến trang sản phẩm">
            ${product.name}
            <i class="czi-arrow-right font-size-lg ml-2"></i>
        </a>
    `;

    const urls =
        (product.images && product.images.length > 0)
            ? product.images.map(img => img.imageUrl)
            : ["img/shop/catalog/06.jpg"];

    const thumbs = urls
        .map((url, index) => `
            <a href="#"
               class="d-inline-block border rounded mr-2 mb-2 ${index === 0 ? "border-primary" : ""}"
               style="width: 4rem; height: 4rem; overflow: hidden;"
               onclick="quickViewSelectImage(event, '${url}', this)">

                <img src="${url}"
                     alt="${product.name}"
                     style="width: 100%; height: 100%; object-fit: cover;">

            </a>
        `)
        .join("");

    let discountPrice = Number(product.price);
    let hasDiscount = false;

    if (promotion) {

        if (promotion.discountType === "PERCENTAGE") {

            discountPrice =
                Number(product.price) -
                Number(product.price) *
                Number(promotion.discountValue) / 100;

        } else {

            discountPrice =
                Number(product.price) -
                Number(promotion.discountValue);

        }

        if (promotion.maxDiscountAmount != null) {

            const maxDiscount =
                Number(promotion.maxDiscountAmount);

            if (Number(product.price) - discountPrice > maxDiscount) {

                discountPrice =
                    Number(product.price) - maxDiscount;

            }

        }

        if (discountPrice < 0) {
            discountPrice = 0;
        }

        hasDiscount =
            discountPrice < Number(product.price);

    }

    const priceHtml =
        hasDiscount
            ? `
                <span class="h3 font-weight-normal text-accent mr-2">
                    ${formatPrice(discountPrice)}
                </span>

                <del class="text-muted font-size-lg mr-2">
                    ${formatPrice(product.price)}
                </del>

                <span class="badge badge-danger badge-shadow align-middle">
                    -${calculateDiscount(Number(product.price), discountPrice)}%
                </span>
            `
            : `
                <span class="h3 font-weight-normal text-accent">
                    ${formatPrice(product.price)}
                </span>
            `;

    const inStock = Number(product.stock) > 0;

    bodyEl.innerHTML = `
        <div class="row">

            <div class="col-lg-7 pr-lg-4">

                <div class="text-center mb-3">

                    <img id="quick-view-main-image"
                         src="${urls[0]}"
                         alt="${product.name}"
                         style="max-width: 100%; max-height: 400px; object-fit: contain;">

                </div>

                <div class="d-flex flex-wrap justify-content-center">
                    ${thumbs}
                </div>

            </div>

            <div class="col-lg-5 pt-4 pt-lg-0">

                <div class="star-rating mb-2">
                    ${renderStars(product.averageRating)}
                    <span class="d-inline-block font-size-sm text-body align-middle ml-1">
                        ${product.totalReviews ?? 0} đánh giá
                    </span>
                </div>

                <div class="mb-3">
                    ${priceHtml}
                </div>

                <div class="font-size-sm mb-3">
                    <span class="text-heading font-weight-medium mr-1">Danh mục:</span>
                    <span class="text-muted">${product.categoryName ?? "—"}</span>
                </div>

                <div class="product-badge ${inStock ? "product-available" : "product-not-available"} mb-3">
                    <i class="czi-security-check"></i>
                    ${inStock ? `Còn hàng (${product.stock})` : "Hết hàng"}
                </div>

                <p class="font-size-sm text-muted mb-4">
                    ${product.description ?? ""}
                </p>

                <button class="btn btn-primary btn-shadow btn-block mb-2"
                        onclick="addToCart(${product.id})"
                        ${inStock ? "" : "disabled"}>
                    <i class="czi-cart font-size-lg mr-2"></i>
                    Thêm vào giỏ
                </button>

                <a class="btn btn-outline-secondary btn-block"
                   href="shop-single-v1.html?id=${product.id}">
                    Xem chi tiết
                    <i class="czi-arrow-right ml-1 mr-n1"></i>
                </a>

            </div>

        </div>
    `;

}

function quickViewSelectImage(event, url, element) {

    event.preventDefault();

    const mainImage =
        document.getElementById("quick-view-main-image");

    if (mainImage) {
        mainImage.src = url;
    }

    document
        .querySelectorAll("#quick-view-body .border")
        .forEach(el => el.classList.remove("border-primary"));

    element.classList.add("border-primary");

}

// ==========================
// RENDER STARS
// ==========================

function renderStars(rating = 0) {

    let html = "";

    const full = Math.round(Number(rating) || 0);

    for (let i = 1; i <= 5; i++) {

        html += i <= full
            ? `<i class="sr-star czi-star-filled active"></i>`
            : `<i class="sr-star czi-star"></i>`;

    }

    return html;

}
