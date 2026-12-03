(() => {
    const mount = document.getElementById("app-header");
    if (!mount) {
        return;
    }

    const script = document.currentScript;
    const contextPath = script?.dataset.contextPath ?? "";
    const currentPath = window.location.pathname.substring(contextPath.length);
    const isListActive = currentPath === "/" || currentPath.includes("dept_select");
    const isInsertActive = currentPath.includes("dept_insert");

    mount.innerHTML = `
        <nav class="navbar navbar-expand-lg navbar-light app-navbar sticky-top" aria-label="주요 메뉴">
            <div class="container">
                <a class="navbar-brand d-flex align-items-center gap-2" href="${contextPath}/dept_select">
                    <span class="app-brand-mark" aria-hidden="true">D</span>
                    <span>
                        <span class="d-block fw-semibold lh-1">DeptFlow</span>
                        <small class="text-body-secondary">Department Management</small>
                    </span>
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                        data-bs-target="#appNavbar" aria-controls="appNavbar"
                        aria-expanded="false" aria-label="메뉴 열기">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="appNavbar">
                    <ul class="navbar-nav ms-auto gap-lg-1 py-2 py-lg-0">
                        <li class="nav-item">
                            <a class="nav-link px-3${isListActive ? " active" : ""}"
                               ${isListActive ? 'aria-current="page"' : ""}
                               href="${contextPath}/dept_select">부서 조회</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link px-3${isInsertActive ? " active" : ""}"
                               ${isInsertActive ? 'aria-current="page"' : ""}
                               href="${contextPath}/dept_insert">신규 부서</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>`;
})();
