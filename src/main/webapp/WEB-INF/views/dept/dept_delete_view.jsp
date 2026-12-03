<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>부서 삭제 결과</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <c:url var="globalCssUrl" value="/resources/css/global.css"/>
    <link href="${globalCssUrl}" rel="stylesheet">
</head>
<body class="bg-body-tertiary">
<div class="app-shell">
<div id="app-header"></div>
<main class="container py-4 py-lg-5 app-main">
    <div class="row justify-content-center">
        <div class="col-lg-7 col-xl-6">
            <h1 class="h3 mb-4">부서 삭제 결과</h1>

            <c:choose>
                <c:when test="${deleteResult > 0}">
                    <div class="alert alert-success" role="alert">
                        <strong><c:out value="${dept.deptno}"/></strong>번 부서가 삭제되었습니다.
                    </div>
                </c:when>
                <c:when test="${deleteResult == 0}">
                    <div class="alert alert-warning" role="alert">
                        삭제할 부서정보를 찾을 수 없습니다.
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="alert alert-danger" role="alert">
                        <c:out value="${deleteError}"/>
                    </div>
                </c:otherwise>
            </c:choose>

            <div class="d-flex justify-content-end">
                <c:url var="deptSelectUrl" value="/dept_select"/>
                <a class="btn btn-primary" href="${deptSelectUrl}">전체 목록</a>
            </div>
        </div>
    </div>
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
