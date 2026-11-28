const HOME_PRODUCTS_API =
    "http://localhost:8081/api/v1/products/filter";

document.addEventListener(
    "DOMContentLoaded",
    loadHomeProducts
);

async function loadHomeProducts() {

    try {

        const response = await fetch(
            `${HOME_PRODUCTS_API}?page=0&size=12`,
            {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify({
                    keyword: null,
                    categoryId: null,
                    minPrice: null,
                    maxPrice: null,
                    allowCustomization: null,
                    sortBy: "null"
                })
            }
        );

        if (!response.ok) {
            throw new Error("Cannot load products");
        }

        const data = await response.json();

        renderHomeProducts(data.content ?? []);

    } catch (error) {

        console.error("Load home products error:", error);

        const grid =
            document.getElementById("home-product-grid");

        if (grid) {
            grid.innerHTML =
                `<div class="col-12 text-center text-muted py-4">
                    Không thể tải sản phẩm. Vui lòng thử lại.
                </div>`;
        }
    }
}

function renderHomeProducts(products) {

    const grid =
        document.getElementById("home-product-grid");

    if (!grid) {
        return;
    }

    if (!products || products.length === 0) {

        grid.innerHTML =
            `<div class="col-12 text-center text-muted py-4">
                Chưa có sản phẩm nào.
            </div>`;

        return;
    }

    grid.innerHTML = products
        .map(product => createHomeProductCard(product))
        .join("");
}

function createHomeProductCard(product) {

    const imageUrl =
        (product.images && product.images.length > 0)
            ? product.images[0].imageUrl
            : "img/shop/catalog/06.jpg";

    const price = new Intl.NumberFormat("vi-VN").format(product.price) + "₫";

    return `
        <div class="col-lg-3 col-md-4 col-sm-6 px-2 mb-4">
            <div class="card product-card">
                <button
                    class="btn-wishlist btn-sm"
                    type="button"
                    data-toggle="tooltip"
                    data-placement="left"
                    title="Thêm vào yêu thích">
                    <i class="czi-heart"></i>
                </button>
                <a
                    class="card-img-top d-block overflow-hidden"
                    href="shop-single-v1.html?id=${product.id}">
                    <img
                        src="${imageUrl}"
                        alt="${product.name}"
                        style="width:100%;height:240px;object-fit:cover;">
                </a>
                <div class="card-body py-2">
                    <a class="product-meta d-block font-size-xs pb-1" href="#">
                        ${product.categoryName ?? ""}
                    </a>
                    <h3 class="product-title font-size-sm">
                        <a href="shop-single-v1.html?id=${product.id}">
                            ${product.name}
                        </a>
                    </h3>
                    <div class="d-flex justify-content-between">
                        <div class="product-price">
                            <span class="text-accent">${price}</span>
                        </div>
                    </div>
                </div>
                <div class="card-body card-body-hidden">
                    <button
                        class="btn btn-primary btn-sm btn-block mb-2"
                        type="button"
                        onclick="addToCart(${product.id})">
                        <i class="czi-cart font-size-sm mr-1"></i>
                        Thêm vào giỏ
                    </button>
                </div>
            </div>
            <hr class="d-sm-none">
        </div>
    `;
}
