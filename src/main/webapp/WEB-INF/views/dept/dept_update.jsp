<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!doctype html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>부서 수정 입력</title>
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
            <div class="d-flex justify-content-between align-items-center gap-3 mb-4">
                <div>
                    <h1 class="h3 mb-1">부서 수정 입력</h1>
                    <p class="text-body-secondary mb-0">변경할 부서정보를 입력하세요.</p>
                </div>
                <c:url var="deptSelectUrl" value="/dept_select"/>
                <a class="btn btn-outline-secondary" href="${deptSelectUrl}">전체 목록</a>
            </div>

            <c:choose>
                <c:when test="${not empty dept}">
                    <div class="card shadow-sm">
                        <div class="card-body p-4">
                            <c:url var="deptUpdateUrl" value="/dept_update"/>
                            <form method="post" action="${deptUpdateUrl}" novalidate data-dept-validation>
                                <div class="mb-3">
                                    <label for="deptno" class="form-label">부서번호</label>
                                    <input type="number" class="form-control" id="deptno" name="deptno"
                                           value="${dept.deptno}" readonly>
                                </div>

                                <div class="mb-3">
                                    <label for="dname" class="form-label">부서명</label>
                                    <input type="text"
                                           class="form-control${not empty fieldErrors.dname ? ' is-invalid' : ''}"
                                           id="dname" name="dname" value="${fn:escapeXml(dept.dname)}"
                                           maxlength="14" aria-describedby="dname-feedback"
                                           data-validate autofocus>
                                    <div id="dname-feedback" class="invalid-feedback">
                                        <c:out value="${fieldErrors.dname}" default="부서명을 입력하세요."/>
                                    </div>
                                </div>

                                <div class="mb-4">
                                    <label for="loc" class="form-label">지역</label>
                                    <input type="text"
                                           class="form-control${not empty fieldErrors.loc ? ' is-invalid' : ''}"
                                           id="loc" name="loc" value="${fn:escapeXml(dept.loc)}"
                                           maxlength="13" aria-describedby="loc-feedback" data-validate>
                                    <div id="loc-feedback" class="invalid-feedback">
                                        <c:out value="${fieldErrors.loc}" default="지역을 입력하세요."/>
                                    </div>
                                </div>

                                <div class="d-flex justify-content-end gap-2">
                                    <c:url var="deptDetailUrl" value="/dept_select_detail">
                                        <c:param name="deptno" value="${dept.deptno}"/>
                                    </c:url>
                                    <a class="btn btn-outline-secondary" href="${deptDetailUrl}">취소</a>
                                    <button type="submit" class="btn btn-primary">부서 수정</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="alert alert-warning" role="alert">
                        수정할 부서정보를 찾을 수 없습니다.
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</main>
<div id="app-footer"></div>
</div>
<c:url var="headerJsUrl" value="/resources/js/header.js"/>
<c:url var="footerJsUrl" value="/resources/js/footer.js"/>
<c:url var="deptValidationJsUrl" value="/resources/js/dept-validation.js"/>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script src="${headerJsUrl}" data-context-path="${pageContext.request.contextPath}"></script>
<script src="${footerJsUrl}"></script>
<script src="${deptValidationJsUrl}"></script>
</body>
</html>
