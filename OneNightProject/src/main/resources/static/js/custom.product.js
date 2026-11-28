// =====================================================
// TRANG SẢN PHẨM TÙY CHỈNH (custom-product.html)
// - Render dữ liệu thật của sản phẩm theo ?id= trên URL
// - Render động các custom field do seller tạo (TEXT/TEXTAREA/SELECT/RADIO/CHECKBOX)
// - Mỗi option được chọn cộng thêm extraPrice vào giá
// - Add to cart gửi customizations, server tự tính lại giá (nguồn đúng)
// =====================================================

const API_BASE = "http://localhost:8081/api/v1";

const CART_API = `${API_BASE}/carts`;

// Trạng thái sản phẩm hiện tại
let currentProduct = null;

let customFields = [];

// ==========================
// INIT
// ==========================

document.addEventListener("DOMContentLoaded", () => {

    const productId = getProductId();

    if (!productId) {

        showError("Không tìm thấy mã sản phẩm trên đường dẫn.");

        return;
    }

    loadProduct(productId);

    const form = document.getElementById("customProductForm");

    if (form) {

        form.addEventListener("submit", (e) => {

            e.preventDefault();

            addToCart(productId);
        });
    }
});

function getProductId() {

    const params = new URLSearchParams(window.location.search);

    return params.get("id") || params.get("productId");
}

// ==========================
// LOAD PRODUCT + CUSTOMIZATION
// ==========================

async function loadProduct(productId) {

    try {

        const [productRes, customRes] = await Promise.all([

            fetch(`${API_BASE}/products/${productId}`),

            fetch(`${API_BASE}/products/${productId}/customization`)
        ]);

        if (!productRes.ok) {
            throw new Error("Không tải được sản phẩm");
        }

        currentProduct = await productRes.json();

        // Customization là tùy chọn: có thể trả rỗng
        if (customRes.ok) {

            const data = await customRes.json();

            customFields = (data.fields || [])
                .filter(f => f.active !== false);

        } else {

            customFields = [];
        }

        renderProduct();

        renderCustomFields();

        recalcTotal();

    } catch (error) {

        console.error("Load custom product error:", error);

        showError("Không tải được sản phẩm. Vui lòng thử lại.");
    }
}

// ==========================
// RENDER PRODUCT INFO
// ==========================

function renderProduct() {

    const p = currentProduct;

    // Tên + breadcrumb
    setText("product-name", p.name);
    setText("breadcrumb-product", p.name);
    document.title = `HandMade Store | ${p.name}`;

    // Mô tả
    setText("product-description", p.description || "");

    // Đánh giá
    const ratingEl = document.getElementById("product-rating");
    if (ratingEl) {
        ratingEl.innerHTML =
            renderStars(p.averageRating) +
            `<span class="d-inline-block font-size-sm text-body align-middle mt-1 ml-1">${p.totalReviews ?? 0} đánh giá</span>`;
    }

    // Giá
    renderPrice();

    // Ảnh
    renderGallery(p.images || []);

    // Số lượng theo tồn kho
    const qty = document.getElementById("quantity");
    if (qty) {
        qty.max = p.stock > 0 ? p.stock : 1;
    }
}

function basePrice() {

    const price = Number(currentProduct.price) || 0;

    const discount = currentProduct.discountPrice != null
        ? Number(currentProduct.discountPrice)
        : null;

    return (discount != null && discount > 0 && discount < price)
        ? discount
        : price;
}

function renderPrice() {

    const priceEl = document.getElementById("product-price");
    if (!priceEl) return;

    const price = Number(currentProduct.price) || 0;
    const base = basePrice();

    priceEl.innerHTML = base < price
        ? `<span class="h3 font-weight-normal text-accent mr-2">${fmtVnd(base)}</span>
           <del class="text-muted font-size-lg mr-2">${fmtVnd(price)}</del>`
        : `<span class="h3 font-weight-normal text-accent mr-1">${fmtVnd(price)}</span>`;
}

function renderGallery(images) {

    const main = document.getElementById("gallery-main");
    const thumbs = document.getElementById("gallery-thumbs");

    const urls = images.length > 0
        ? images.map(img => img.imageUrl)
        : ["img/shop/single/gallery/01.jpg"];

    if (main) {
        main.src = urls[0];
        main.alt = currentProduct.name;
    }

    if (thumbs) {

        // Chỉ hiện dải thumbnail khi có nhiều hơn 1 ảnh
        if (urls.length <= 1) {
            thumbs.innerHTML = "";
            return;
        }

        thumbs.innerHTML = urls.map((url, i) => `
            <a href="#"
               class="cp-gallery-thumb d-inline-block border mr-2 mb-2 ${i === 0 ? "border-primary" : ""}"
               onclick="selectGalleryImage(event, '${url}', this)">
                <img src="${url}" alt="${currentProduct.name}">
            </a>
        `).join("");
    }
}

function selectGalleryImage(event, url, el) {

    event.preventDefault();

    const main = document.getElementById("gallery-main");
    if (main) main.src = url;

    document
        .querySelectorAll("#gallery-thumbs .border")
        .forEach(t => t.classList.remove("border-primary"));

    el.classList.add("border-primary");
}

// ==========================
// RENDER CUSTOM FIELDS (động theo fieldType)
// ==========================

function renderCustomFields() {

    const container = document.getElementById("custom-fields-container");
    if (!container) return;

    if (!customFields.length) {

        container.innerHTML = "";

        return;
    }

    container.innerHTML = customFields.map(field => {

        const required = field.required
            ? ` <span class="text-danger">*</span>`
            : "";

        const desc = field.description
            ? `<small class="form-text text-muted mb-1">${field.description}</small>`
            : "";

        return `
            <div class="form-group" data-field-wrap="${field.id}">
                <label class="font-weight-medium">${field.name}${required}</label>
                ${desc}
                ${renderFieldInput(field)}
            </div>
        `;

    }).join("");

    // Gắn sự kiện tính lại giá khi thay đổi lựa chọn
    container
        .querySelectorAll("[data-field-id]")
        .forEach(el => {
            el.addEventListener("change", recalcTotal);
            el.addEventListener("input", recalcTotal);
        });
}

function renderFieldInput(field) {

    const type = field.fieldType;

    const options = (field.options || [])
        .filter(o => o.active !== false);

    if (type === "TEXT") {

        return `<input type="text" class="form-control"
                    data-field-id="${field.id}" data-field-type="TEXT"
                    ${field.required ? "required" : ""}
                    ${field.maxLength ? `maxlength="${field.maxLength}"` : ""}
                    placeholder="${field.placeholder || ""}">`;
    }

    if (type === "TEXTAREA") {

        return `<textarea class="form-control" rows="3"
                    data-field-id="${field.id}" data-field-type="TEXTAREA"
                    ${field.required ? "required" : ""}
                    ${field.maxLength ? `maxlength="${field.maxLength}"` : ""}
                    placeholder="${field.placeholder || ""}"></textarea>`;
    }

    if (type === "SELECT") {

        return `<select class="custom-select"
                    data-field-id="${field.id}" data-field-type="SELECT">
                    <option value="">-- Chọn --</option>
                    ${options.map(o => `
                        <option value="${o.id}" data-extra="${o.extraPrice || 0}">
                            ${o.label}${extraLabel(o.extraPrice)}
                        </option>
                    `).join("")}
                </select>`;
    }

    if (type === "RADIO") {

        return `<div class="position-relative">
                    ${options.map(o => `
                        <div class="custom-control custom-radio mb-2">
                            <input class="custom-control-input" type="radio"
                                   name="field-${field.id}"
                                   id="opt-${o.id}"
                                   value="${o.id}"
                                   data-field-id="${field.id}" data-field-type="RADIO"
                                   data-extra="${o.extraPrice || 0}">
                            <label class="custom-control-label" for="opt-${o.id}">
                                ${o.label}${extraLabel(o.extraPrice)}
                            </label>
                        </div>
                    `).join("")}
                </div>`;
    }

    if (type === "CHECKBOX") {

        return `<div class="position-relative">
                    ${options.map(o => `
                        <div class="custom-control custom-checkbox mb-2">
                            <input class="custom-control-input" type="checkbox"
                                   id="opt-${o.id}"
                                   value="${o.id}"
                                   data-field-id="${field.id}" data-field-type="CHECKBOX"
                                   data-extra="${o.extraPrice || 0}">
                            <label class="custom-control-label" for="opt-${o.id}">
                                ${o.label}${extraLabel(o.extraPrice)}
                            </label>
                        </div>
                    `).join("")}
                </div>`;
    }

    return "";
}

function extraLabel(extraPrice) {

    const extra = Number(extraPrice) || 0;

    return extra > 0 ? ` (+${fmtVnd(extra)})` : "";
}

// ==========================
// TÍNH GIÁ (base + tổng extraPrice option đã chọn) * số lượng
// ==========================

function selectedExtraTotal() {

    let extra = 0;

    // SELECT
    document
        .querySelectorAll('select[data-field-type="SELECT"]')
        .forEach(sel => {
            const opt = sel.options[sel.selectedIndex];
            if (opt && opt.value) {
                extra += Number(opt.dataset.extra) || 0;
            }
        });

    // RADIO
    document
        .querySelectorAll('input[data-field-type="RADIO"]:checked')
        .forEach(r => {
            extra += Number(r.dataset.extra) || 0;
        });

    // CHECKBOX
    document
        .querySelectorAll('input[data-field-type="CHECKBOX"]:checked')
        .forEach(c => {
            extra += Number(c.dataset.extra) || 0;
        });

    return extra;
}

function getQuantity() {

    const qtyEl = document.getElementById("quantity");

    const q = qtyEl ? parseInt(qtyEl.value, 10) : 1;

    return (!q || q < 1) ? 1 : q;
}

function recalcTotal() {

    if (!currentProduct) return;

    const extra = selectedExtraTotal();

    const qty = getQuantity();

    const unit = basePrice() + extra;

    setText("custom-extra", extra > 0 ? `+${fmtVnd(extra)}` : "0₫");

    setText("custom-total", fmtVnd(unit * qty));
}

// ==========================
// ADD TO CART
// ==========================

async function addToCart(productId) {

    const token = localStorage.getItem("accessToken");

    if (!token) {

        alert("Vui lòng đăng nhập để thêm vào giỏ hàng.");

        return;
    }

    let customizations;

    try {

        customizations = buildCustomizations();

    } catch (validationError) {

        alert(validationError.message);

        return;
    }

    try {

        // Lấy (hoặc tạo) giỏ hàng của user
        const cartRes = await fetch(CART_API, {
            method: "POST",
            headers: {
                Authorization: `Bearer ${token}`
            }
        });

        if (!cartRes.ok) {
            throw new Error("Không tạo được giỏ hàng");
        }

        const cart = await cartRes.json();

        const body = {
            cartId: cart.id,
            productId: Number(productId),
            quantity: getQuantity(),
            customizations
        };

        const res = await fetch(`${CART_API}/items`, {
            method: "POST",
            headers: {
                "Content-Type": "application/json",
                Authorization: `Bearer ${token}`
            },
            body: JSON.stringify(body)
        });

        if (!res.ok) {

            const msg = await res.text();

            throw new Error(msg || "Thêm vào giỏ hàng thất bại");
        }

        // Cập nhật mini-cart trên navbar nếu có
        if (typeof loadCart === "function") {
            loadCart();
        }

        alert("Đã thêm sản phẩm tùy chỉnh vào giỏ hàng!");

    } catch (error) {

        console.error("Add to cart error:", error);

        alert(error.message || "Thêm vào giỏ hàng thất bại");
    }
}

// Xây danh sách customizations + validate phía client
// (server sẽ tự tính lại extraPrice từ optionIds)
function buildCustomizations() {

    const customizations = [];

    for (const field of customFields) {

        const type = field.fieldType;

        if (type === "TEXT" || type === "TEXTAREA") {

            const el = document.querySelector(`[data-field-id="${field.id}"]`);

            const text = el ? el.value.trim() : "";

            if (field.required && !text) {
                throw new Error(`Vui lòng nhập "${field.name}".`);
            }

            if (text) {
                customizations.push({
                    fieldId: field.id,
                    optionIds: null,
                    textValue: text
                });
            }

            continue;
        }

        if (type === "SELECT" || type === "RADIO") {

            let optionId = null;

            if (type === "SELECT") {
                const sel = document.querySelector(`select[data-field-id="${field.id}"]`);
                if (sel && sel.value) optionId = Number(sel.value);
            } else {
                const checked = document.querySelector(`input[data-field-id="${field.id}"]:checked`);
                if (checked) optionId = Number(checked.value);
            }

            if (field.required && optionId == null) {
                throw new Error(`Vui lòng chọn "${field.name}".`);
            }

            if (optionId != null) {
                customizations.push({
                    fieldId: field.id,
                    optionIds: [optionId],
                    textValue: null
                });
            }

            continue;
        }

        if (type === "CHECKBOX") {

            const ids = Array.from(
                document.querySelectorAll(`input[data-field-id="${field.id}"]:checked`)
            ).map(c => Number(c.value));

            if (field.required && ids.length === 0) {
                throw new Error(`Vui lòng chọn "${field.name}".`);
            }

            if (ids.length > 0) {
                customizations.push({
                    fieldId: field.id,
                    optionIds: ids,
                    textValue: null
                });
            }
        }
    }

    return customizations;
}

// ==========================
// HELPERS
// ==========================

function fmtVnd(price) {

    if (price == null) return "0₫";

    return new Intl.NumberFormat("vi-VN").format(Number(price)) + "₫";
}

function setText(id, text) {

    const el = document.getElementById(id);

    if (el) el.textContent = text;
}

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

function showError(message) {

    const container = document.getElementById("custom-product-body");

    if (container) {
        container.innerHTML = `
            <div class="text-center py-5">
                <i class="czi-close-circle h3 text-muted d-block mb-3"></i>
                <h5>${message}</h5>
                <a href="shop-grid-ls.html" class="btn btn-primary mt-3">
                    <i class="czi-arrow-left mr-2"></i>Về cửa hàng
                </a>
            </div>
        `;
    }
}
