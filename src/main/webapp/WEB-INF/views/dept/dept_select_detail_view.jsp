<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>부서 개별 조회</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <c:url var="globalCssUrl" value="/resources/css/global.css"/>
    <link href="${globalCssUrl}" rel="stylesheet">
</head>
<body class="bg-body-tertiary">
<div class="app-shell">
<div id="app-header"></div>
<main class="container py-4 py-lg-5 app-main">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
        <div>
            <h1 class="h3 mb-1">부서 개별 조회</h1>
            <p class="text-body-secondary mb-0">선택한 부서의 상세정보입니다.</p>
        </div>
        <c:url var="deptSelectUrl" value="/dept_select"/>
        <a class="btn btn-outline-secondary" href="${deptSelectUrl}">전체 목록</a>
    </div>

    <c:choose>
        <c:when test="${not empty dept}">
            <div class="card shadow-sm">
                <div class="card-header fw-semibold">부서정보</div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-bordered align-middle mb-0">
                            <tbody>
                            <tr>
                                <th scope="row" class="table-light w-25">부서번호</th>
                                <td><c:out value="${dept.deptno}"/></td>
                            </tr>
                            <tr>
                                <th scope="row" class="table-light">부서명</th>
                                <td><c:out value="${dept.dname}"/></td>
                            </tr>
                            <tr>
                                <th scope="row" class="table-light">지역</th>
                                <td><c:out value="${dept.loc}"/></td>
                            </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <div class="d-flex justify-content-end gap-2 mt-3">
                <c:url var="deptUpdateUrl" value="/dept_update">
                    <c:param name="deptno" value="${dept.deptno}"/>
                </c:url>
                <c:url var="deptDeleteUrl" value="/dept_delete">
                    <c:param name="deptno" value="${dept.deptno}"/>
                </c:url>
                <a class="btn btn-primary" href="${deptUpdateUrl}">부서 수정</a>
                <a class="btn btn-outline-danger" href="${deptDeleteUrl}">부서 삭제</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="alert alert-warning" role="alert">
                해당 부서정보를 찾을 수 없습니다.
            </div>
        </c:otherwise>
    </c:choose>
</main>
<div id="app-footer"></div>
</div>
<c:url var="headerJsUrl" value="/resources/js/header.js"/>
<c:url var="footerJsUrl" value="/resources/js/footer.js"/>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script src="${headerJsUrl}" data-context-path="${pageContext.request.contextPath}"></script>
<script src="${footerJsUrl}"></script>
</body>
</html>
