<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>부서 수정 결과</title>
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
            <h1 class="h3 mb-4">부서 수정 결과</h1>

            <c:choose>
                <c:when test="${updateResult > 0}">
                    <div class="alert alert-success" role="alert">
                        부서정보가 수정되었습니다.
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
                </c:when>
                <c:otherwise>
                    <div class="alert alert-danger" role="alert">
                        부서정보를 수정하지 못했습니다.
                    </div>
                </c:otherwise>
            </c:choose>

            <div class="d-flex justify-content-end gap-2">
                <c:url var="deptDetailUrl" value="/dept_select_detail">
                    <c:param name="deptno" value="${dept.deptno}"/>
                </c:url>
                <c:url var="deptSelectUrl" value="/dept_select"/>
                <a class="btn btn-outline-secondary" href="${deptDetailUrl}">상세 조회</a>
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
