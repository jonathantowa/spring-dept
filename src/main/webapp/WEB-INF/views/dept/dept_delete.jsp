<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>부서 삭제 확인</title>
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
                    <h1 class="h3 mb-1">부서 삭제 확인</h1>
                    <p class="text-body-secondary mb-0">삭제할 부서정보를 확인하세요.</p>
                </div>
                <c:url var="deptSelectUrl" value="/dept_select"/>
                <a class="btn btn-outline-secondary" href="${deptSelectUrl}">전체 목록</a>
            </div>

            <c:choose>
                <c:when test="${not empty dept}">
                    <div class="alert alert-warning" role="alert">
                        삭제한 부서정보는 복구할 수 없습니다.
                    </div>

                    <div class="card shadow-sm mb-4">
                        <div class="card-body p-0">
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

                    <c:url var="deptDeleteUrl" value="/dept_delete"/>
                    <c:url var="deptDetailUrl" value="/dept_select_detail">
                        <c:param name="deptno" value="${dept.deptno}"/>
                    </c:url>
                    <form method="post" action="${deptDeleteUrl}" class="d-flex justify-content-end gap-2">
                        <input type="hidden" name="deptno" value="${dept.deptno}">
                        <a class="btn btn-outline-secondary" href="${deptDetailUrl}">취소</a>
                        <button type="submit" class="btn btn-danger">부서 삭제</button>
                    </form>
                </c:when>
                <c:otherwise>
                    <div class="alert alert-warning" role="alert">
                        삭제할 부서정보를 찾을 수 없습니다.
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
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script src="${headerJsUrl}" data-context-path="${pageContext.request.contextPath}"></script>
<script src="${footerJsUrl}"></script>
</body>
</html>
