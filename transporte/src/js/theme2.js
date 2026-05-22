function setTheme(theme) {
    document.documentElement.setAttribute("data-theme", theme);
    localStorage.setItem("theme", theme);
}

function toggleTheme() {
    const current = document.documentElement.getAttribute("data-theme") || "dark";
    const newTheme = current === "light" ? "dark" : "light";
    setTheme(newTheme);
}

(function () {
    const saved = localStorage.getItem("theme") || "dark";
    setTheme(saved);
})();