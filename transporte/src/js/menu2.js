function toggleMenu() {
    document.getElementById("sidebar").classList.toggle("collapsed");
}

function showLoading() {
    document.getElementById("loading").style.display = "flex";
}

function hideLoading() {
    document.getElementById("loading").style.display = "none";
}

window.onload = function () {
    hideLoading();
};