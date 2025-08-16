document.getElementById("sub").addEventListener("click", function (e) {
    const confirmed = confirm("ARE YOU SURE TO ENTER YOUR DETAILS?");
    if (confirmed) {
        // ✅ user said OK → move to login page
        window.location.href = "../html/newlogin.html";
    } else {
        // ❌ user said Cancel → stay on page
        e.preventDefault();
    }
});
