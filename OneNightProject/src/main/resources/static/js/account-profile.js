const BASE_API = "http://localhost:8081/api/v1/customers";

const PROFILE_API = `${BASE_API}/profile`;
const CHANGE_PASSWORD_API = `${BASE_API}/change-password`;

document.addEventListener("DOMContentLoaded", () => {

    loadProfile();

    document
        .getElementById("update-profile-form")
        .addEventListener(
            "submit",
            updateProfile
        );

});

function getToken() {

    return localStorage.getItem("accessToken");

}

async function loadProfile() {

    try {

        const response = await fetch(PROFILE_API, {

            headers: {

                Authorization: `Bearer ${getToken()}`

            }

        });

        if (!response.ok) {

            throw new Error("Cannot load profile");

        }

        const user = await response.json();

        fillProfile(user);

    }

    catch (error) {

        console.error(error);

        alert("Cannot load profile.");

    }

}

function fillProfile(user) {

    const names = (user.fullName ?? "").trim().split(" ");

    document.getElementById("account-fn").value =
        names[0] ?? "";

    document.getElementById("account-ln").value =
        names.slice(1).join(" ");

    document.getElementById("account-email-form").value =
        user.email ?? "";

    document.getElementById("account-phone").value =
        user.phone ?? "";

}

async function updateProfile(e) {

    e.preventDefault();

    const firstName =
        document.getElementById("account-fn")
            .value
            .trim();

    const lastName =
        document.getElementById("account-ln")
            .value
            .trim();

    const phone =
        document.getElementById("account-phone")
            .value
            .trim();

    const currentPassword =
        document.getElementById("account-current-pass")
            .value;

    const newPassword =
        document.getElementById("account-pass")
            .value;

    const confirmPassword =
        document.getElementById("account-confirm-pass")
            .value;

    try {

        //---------------------------------------------------
        // Update Profile
        //---------------------------------------------------

        const profileRequest = {

            firstName,

            lastName,

            phone

        };

        const profileResponse = await fetch(PROFILE_API, {

            method: "PUT",

            headers: {

                Authorization: `Bearer ${getToken()}`,

                "Content-Type": "application/json"

            },

            body: JSON.stringify(profileRequest)

        });

        if (!profileResponse.ok) {

            throw new Error("Update profile failed");

        }

        //---------------------------------------------------
        // Change Password (optional)
        //---------------------------------------------------

        if (
            currentPassword !== "" ||
            newPassword !== "" ||
            confirmPassword !== ""
        ) {

            if (
                currentPassword === "" ||
                newPassword === "" ||
                confirmPassword === ""
            ) {

                alert("Please fill all password fields.");

                return;

            }

            if (newPassword !== confirmPassword) {

                alert("Confirm password does not match.");

                return;

            }

            await changePassword(

                currentPassword,

                newPassword,

                confirmPassword

            );

        }

        alert("Profile updated successfully.");

        document.getElementById("account-current-pass").value = "";
        document.getElementById("account-pass").value = "";
        document.getElementById("account-confirm-pass").value = "";

        loadProfile();

    }

    catch (error) {

        console.error(error);

        alert(error.message);

    }

}

async function changePassword(

    currentPassword,

    newPassword,

    confirmPassword

) {

    const request = {

        currentPassword,

        newPassword,

        confirmPassword

    };

    const response = await fetch(CHANGE_PASSWORD_API, {

        method: "PUT",

        headers: {

            Authorization: `Bearer ${getToken()}`,

            "Content-Type": "application/json"

        },

        body: JSON.stringify(request)

    });

    if (!response.ok) {

        const message = await response.text();

        throw new Error(message || "Change password failed.");

    }

}