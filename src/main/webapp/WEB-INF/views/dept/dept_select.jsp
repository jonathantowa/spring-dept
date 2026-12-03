<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!doctype html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>부서 전체 조회</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <c:url var="globalCssUrl" value="/resources/css/global.css"/>
    <link href="${globalCssUrl}" rel="stylesheet">
</head>
<body class="bg-body-tertiary">
<div class="app-shell">
<div id="app-header"></div>
<main class="container py-4 py-lg-5 app-main">
    <div class="page-hero d-flex flex-wrap justify-content-between align-items-center gap-4 p-4 p-lg-5 mb-4">
        <div>
            <div class="app-kicker mb-2">Department directory</div>
            <h1 class="h3 mb-1">부서 전체 조회</h1>
            <div class="d-flex align-items-center gap-2">
                <p class="text-body-secondary mb-0">Oracle DEPT 테이블의 부서 목록입니다.</p>
                <span class="badge rounded-pill text-bg-primary">총 ${fn:length(deptList)}개</span>
            </div>
        </div>
        <div class="d-flex gap-2">
            <c:url var="deptInsertUrl" value="/dept_insert"/>
            <c:url var="deptSelectUrl" value="/dept_select"/>
            <a class="btn btn-primary" href="${deptInsertUrl}">신규 부서 입력</a>
            <a class="btn btn-outline-primary" href="${deptSelectUrl}">새로고침</a>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-striped table-hover align-middle mb-0">
                    <thead class="app-table-head">
                    <tr>
                        <th scope="col" class="text-center">부서번호</th>
                        <th scope="col">부서명</th>
                        <th scope="col">지역</th>
                        <th scope="col" class="text-center">상세조회</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty deptList}">
                            <c:forEach var="dept" items="${deptList}">
                                <tr>
                                    <td class="text-center">
                                        <span class="dept-code"><c:out value="${dept.deptno}"/></span>
                                    </td>
                                    <td><c:out value="${dept.dname}"/></td>
                                    <td><c:out value="${dept.loc}"/></td>
                                    <td class="text-center">
                                        <c:url var="detailUrl" value="/dept_select_detail">
                                            <c:param name="deptno" value="${dept.deptno}"/>
                                        </c:url>
                                        <a class="btn btn-sm btn-light border" href="${detailUrl}">상세 보기</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="4" class="text-center text-body-secondary py-5">
                                    조회된 부서가 없습니다.
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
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
