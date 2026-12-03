(() => {
    const mount = document.getElementById("app-footer");
    if (!mount) {
        return;
    }

    const year = new Date().getFullYear();
    mount.innerHTML = `
        <footer class="app-footer py-4 mt-auto">
            <div class="container d-flex flex-column flex-sm-row justify-content-between gap-2 small">
                <span>&copy; ${year} DeptFlow</span>
                <span>Spring MVC · JSP · Oracle</span>
            </div>
        </footer>`;
})();
