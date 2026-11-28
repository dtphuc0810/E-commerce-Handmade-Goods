

let product = null;
let product_detail = null;
let customization = null;
let extraPrice = 0;
let quantity = 0;

document.addEventListener("DOMContentLoaded", async () => {

    await loadCustomization();

    document
        .getElementById("customProductForm")
        .addEventListener(
            "submit",
            handleAddToCart
        );

});

function getProductId() {

    const params =
        new URLSearchParams(window.location.search);

    return params.get("id");

}

async function loadCustomization() {

    try {

        const productId = getProductId();

        const response =
            await fetch(
                `http://localhost:8081/api/v1/seller/products/${productId}/customization/user-page`
            );

        console.log(response);

        if (!response.ok) {

            throw new Error("Cannot load customization");

        }

        const response_product_detail =
            await fetch(
                `http://localhost:8081/api/v1/products/${productId}`
            );

        customization =
            await response.json();

        product_detail =
            await response_product_detail.json();

        product = customization;

        renderProduct();

        renderFields();

    }

    catch (e) {

        console.error(e);

        alert("Cannot load product.");

    }

}


function renderProduct() {

    document.getElementById(
        "product-name"
    ).textContent =
        customization.productName;

    document.getElementById(
        "product-description"
    ).textContent =
        product_detail.description;

    document.getElementById(
        "product-price"
    ).textContent =
        formatPrice(product_detail.price);

    document.getElementById(
        "base-price"
    ).textContent =
        formatPrice(product_detail.price);

    renderQuantity(
        product_detail.stock
    );

    updateTotalPrice();

}

function renderQuantity(stock){

    const select =
        document.getElementById("quantity");

    let html = "";

    for(let i=1;i<=10;i++){

        html += `
            <option value="${i}">
                ${i}
            </option>
        `;

    }

    select.innerHTML = html;

}

function renderFields() {

    const container =
        document.getElementById(
            "custom-fields-container"
        );

    container.innerHTML = "";

    customization.fields.forEach(field => {

        container.innerHTML += createField(field);

    });

}

function createField(field){

    switch(field.fieldType){

        case "TEXT":
            return renderText(field);

        case "TEXTAREA":
            return renderTextarea(field);

        case "SELECT":
            return renderSelect(field);

        case "RADIO":
            return renderRadio(field);

        case "CHECKBOX":
            return renderCheckbox(field);

        default:
            return "";

    }

}

function renderText(field){

    return `

<div class="form-group">

<label>

${field.name}

${field.required ? "*" : ""}

</label>

<input

class="form-control"

type="text"

id="field-${field.id}"

placeholder="${field.placeholder ?? ""}"

maxlength="${field.maxLength ?? ""}"

${field.required ? "required" : ""}

/>

<small class="text-muted">

${field.description ?? ""}

</small>

</div>

`;

}

function renderTextarea(field){

    return `

<div class="form-group">

<label>

${field.name}

</label>

<textarea

class="form-control"

rows="4"

id="field-${field.id}"

placeholder="${field.placeholder ?? ""}"

></textarea>

</div>

`;

}

function renderSelect(field) {

    let html = "";

    if (!field.required) {

        html += `
            <option value="" data-price="0">
                -- Không chọn --
            </option>
        `;

    }

    field.options.forEach(option => {

        html += `
            <option
                value="${option.id}"
                data-price="${option.extraPrice}">
                ${option.label}
                (+${formatPrice(option.extraPrice)})
            </option>
        `;

    });

    return `
        <div class="form-group">

            <label>${field.name}</label>

            <select
                class="custom-select custom-option"
                data-field="${field.id}">

                ${html}

            </select>

        </div>
    `;

}

function renderRadio(field){

    let html = "";

    if(!field.required){

        html += `
        <div class="custom-control custom-radio mb-2">

            <input
                class="custom-control-input custom-option"
                type="radio"
                name="field-${field.id}"
                id="option-none-${field.id}"
                value=""
                data-price="0"
                checked>

            <label
                class="custom-control-label"
                for="option-none-${field.id}">

                Không chọn

            </label>

        </div>
        `;

    }

    field.options.forEach(option=>{

        html += `
        <div class="custom-control custom-radio mb-2">

            <input
                class="custom-control-input custom-option"
                type="radio"
                name="field-${field.id}"
                id="option-${option.id}"
                value="${option.id}"
                data-price="${option.extraPrice}">

            <label
                class="custom-control-label"
                for="option-${option.id}">

                ${option.label}
                (+${formatPrice(option.extraPrice)})

            </label>

        </div>
        `;

    });

    return `
        <div class="form-group">

            <label>${field.name}</label>

            ${html}

        </div>
    `;

}

function renderCheckbox(field) {

    let html = "";

    field.options.forEach(option => {

        html += `

<div class="custom-control custom-checkbox mb-2">

<input

class="custom-control-input custom-option"

type="checkbox"

name="field-${field.id}"

id="option-${option.id}"

value="${option.id}"

data-price="${option.extraPrice}"

>

<label

class="custom-control-label"

for="option-${option.id}"

>

${option.label}

(+${formatPrice(option.extraPrice)})

</label>

</div>

`;

    });

    return `

<div class="form-group">

<label>

${field.name}

</label>

${html}

</div>

`;

}

document.addEventListener("change", e => {

    if (e.target.id === "quantity") {

        updateTotalPrice();
        return;

    }

    if (!e.target.classList.contains("custom-option"))
        return;

    calculatePrice();

});

    function updateTotalPrice() {

        const quantity = Number(
            document.getElementById("quantity").value
        );

        const total =
            (Number(product_detail.price) + extraPrice) * quantity;

        document.getElementById("total-price").textContent =
            formatPrice(total);

    }

    function calculatePrice() {

        quantity = 0;
        extraPrice = 0;

        // SELECT
        document.querySelectorAll("select.custom-option").forEach(select => {

            const option = select.selectedOptions[0];

            if (!option)
                return;

            if (option.value === "")
                return;

            extraPrice += Number(option.dataset.price || 0);

        });


        // RADIO + CHECKBOX
        document.querySelectorAll("input.custom-option:checked").forEach(input => {
            extraPrice += Number(input.dataset.price || 0);
        });

        document.getElementById("extra-price").textContent =
            formatPrice(extraPrice);

        updateTotalPrice();
    }

    function validateFields() {

        for (const field of customization.fields) {

            if (!field.required)
                continue;

            switch (field.fieldType) {

                case "TEXT":

                case "TEXTAREA":

                    const value = document
                        .getElementById(`field-${field.id}`)
                        .value
                        .trim();

                    if (value === "") {

                        alert(`${field.name} is required`);

                        return false;

                    }

                    break;

                case "SELECT":

                    const select =
                        document.querySelector(
                            `select[data-field="${field.id}"]`
                        );

                    if (!select.value) {

                        alert(`${field.name} is required`);

                        return false;

                    }

                    break;

                case "RADIO":

                    const radio =
                        document.querySelector(
                            `input[name="field-${field.id}"]:checked`
                        );

                    if (!radio) {

                        alert(`${field.name} is required`);

                        return false;

                    }

                    break;

                case "CHECKBOX":

                    const checked =
                        document.querySelectorAll(
                            `input[name="field-${field.id}"]:checked`
                        );

                    if (checked.length === 0) {

                        alert(`${field.name} is required`);

                        return false;

                    }

                    break;

            }

        }

        return true;

    }

    function collectCustomizations() {

        const result = [];

        customization.fields.forEach(field => {

            switch (field.fieldType) {

                case "TEXT":

                case "TEXTAREA":

                    result.push({

                        fieldId: field.id,

                        textValue:

                        document
                            .getElementById(
                                `field-${field.id}`
                            )
                            .value

                    });

                    break;

                case "SELECT":

                    const select =
                        document.querySelector(
                            `select[data-field="${field.id}"]`
                        );

                    if (select.value !== "") {

                        result.push({

                            fieldId: field.id,

                            optionIds: [

                                Number(select.value)

                            ]

                        });

                    }

                    break;

                case "RADIO":

                    const radio =
                        document.querySelector(
                            `input[name="field-${field.id}"]:checked`
                        );

                    if (radio && radio.value !== "") {

                        result.push({

                            fieldId: field.id,

                            optionIds: [

                                Number(radio.value)

                            ]

                        });

                    }

                    break;

                case "CHECKBOX":

                    const ids = [];

                    document

                        .querySelectorAll(
                            `input[name="field-${field.id}"]:checked`
                        )

                        .forEach(item => {

                            ids.push(
                                Number(item.value)
                            );

                        });

                    result.push({

                        fieldId: field.id,

                        optionIds: ids

                    });

                    break;

            }

        });

        return result;

    }

    async function createCart() {

        const response =
            await fetch(
                `http://localhost:8081/api/v1/carts`,

                {

                    method: "POST",

                    headers: {

                        Authorization:
                            `Bearer ${localStorage.getItem("accessToken")}`,

                        "Content-Type":
                            "application/json"

                    }

                }
            );

        if (!response.ok)

            throw new Error("Create cart failed");

        return response.json();

    }

    async function handleAddToCart(e) {

        e.preventDefault();

        if (!validateFields())
            return;

        try {

            const cart =
                await createCart();

            const request = {

                cartId:
                cart.id,

                productId:
                    getProductId(),

                quantity:
                    Number(
                        document
                            .getElementById("quantity")
                            .value
                    ),

                customizations:
                    collectCustomizations()

            };

            console.log(request);

            await saveCartItem(request);

            alert(
                "Added to cart successfully."
            );

        } catch (e) {

            console.error(e);

            alert(
                "Cannot add to cart."
            );

        }

    }

    async function saveCartItem(request) {

        const response =
            await fetch(
                `http://localhost:8081/api/v1/carts/items`,

                {

                    method: "POST",

                    headers: {

                        Authorization:
                            `Bearer ${localStorage.getItem("accessToken")}`,

                        "Content-Type":
                            "application/json"

                    },

                    body:
                        JSON.stringify(request)

                }
            );

        if (!response.ok)

            throw new Error(
                "Save cart item failed"
            );

        return response.json();
    }