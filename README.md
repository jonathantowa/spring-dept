<div align="center">

# SpringDept | Spring MVC 기반 부서 관리 시스템

**Oracle DEPT 테이블을 활용한 부서 조회·등록·수정·삭제 웹 애플리케이션**

![Java 21](https://img.shields.io/badge/Java-21-007396?style=flat-square&logo=openjdk&logoColor=white)
![Spring Framework](https://img.shields.io/badge/Spring_Framework-7.0.9-6DB33F?style=flat-square&logo=spring&logoColor=white)
![MyBatis](https://img.shields.io/badge/MyBatis-SQL-475569?style=flat-square)
![Oracle](https://img.shields.io/badge/Oracle-Database-C74634?style=flat-square)
![JSP](https://img.shields.io/badge/JSP-JSTL-64748B?style=flat-square)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3.8-7952B3?style=flat-square&logo=bootstrap&logoColor=white)
![Maven](https://img.shields.io/badge/Apache_Maven-Build-C71A36?style=flat-square&logo=apachemaven&logoColor=white)
![Tomcat](https://img.shields.io/badge/Tomcat-11-F8DC75?style=flat-square&logo=apachetomcat&logoColor=black)

[프로젝트 개요](#1-프로젝트-개요) · [주요 기능 및 실행 화면](#3-주요-기능-및-실행-화면) · [핵심 구현](#5-핵심-구현) · [실행 방법](#7-실행-방법)

<img src="docs/img/dept-list.png" alt="SpringDept 부서 목록 화면" width="960">

*부서 목록 및 조회 건수 확인 화면*

</div>

### 시연 영상

**[▶ SpringDept 시연 영상 보기 (MP4 · 약 54초)](docs/video/spring-dept-demo.mp4)**

<!-- VIDEO_EMBED: GitHub에서 업로드하여 발급받은 user-attachments/assets 영상 URL을 이 주석 바로 아래에 한 줄로 추가하세요. -->

부서 목록 조회, 입력 오류 안내, 50번 부서 등록, 지역 수정, 삭제 후 목록 복귀 과정을 시연합니다.

## 1. 프로젝트 개요

SpringDept는 Oracle `DEPT` 테이블의 부서 정보를 관리하는 웹 애플리케이션입니다. Spring MVC에서 사용자의 요청을 받아 데이터베이스를 조회하거나 변경하고, 처리 결과를 JSP 화면으로 반환하는 과정을 구현했습니다.

- **개발 기록:** 2026년 10월 20일~29일
- **개발 목표:** Spring MVC의 계층별 역할과 HTTP 요청부터 DB 처리, 화면 반환까지의 흐름 이해
- **개발 과정:** 기능별 DFD 설계 → 계층별 구현 → JSP 화면 연동 → 입력값 검증 → 빌드 및 동작 확인
- **중점 구현:** Oracle 컬럼 기준 입력값 검증, Spring XML 설정 분리, Maven 의존성 정리
- **AI 활용:** Codex를 활용해 요구사항 정리와 코드 초안을 작성하고, 프로젝트에 맞게 검토·수정하며 화면 연동과 빌드 결과를 확인했습니다.

## 2. 기술 스택

| 구분 | 기술 |
| --- | --- |
| Language | Java 21 |
| Backend | Spring Framework 7.0.9, Spring MVC |
| DB Access | MyBatis, MyBatis-Spring, SqlSessionTemplate, Oracle JDBC, HikariCP |
| Database | Oracle Database |
| Frontend | JSP, JSTL, JavaScript, Bootstrap 5.3.8 |
| Configuration | Spring XML, Jakarta Servlet |
| Build / Server | Maven, WAR, Apache Tomcat 11 |
| Other | Lombok, SLF4J, Log4j2 |

Spring Boot 및 Gradle로의 전환도 검토했으나, 기존 Spring Framework·Maven 구조를 유지하고 JSP에서 화면을 구성했습니다.

## 3. 주요 기능 및 실행 화면

| 기능 | 구현 내용 |
| --- | --- |
| 전체 조회 | 부서 목록 및 조회 건수 표시, 빈 목록 안내 |
| 상세 조회 | 부서번호로 상세 정보 조회, 조회 대상이 없는 경우 안내 |
| 신규 등록 | 부서번호·부서명·지역 입력 및 저장 |
| 정보 수정 | 기존 정보 조회 후 부서명·지역 수정, 부서번호 읽기 전용 처리 |
| 부서 삭제 | 삭제 대상 확인, 삭제 결과 안내 및 DB 제약으로 삭제할 수 없는 경우 처리 |
| 입력값 검증 | 브라우저와 서버에서 입력 형식 및 바이트 길이 확인, 오류 위치 표시 |
| 공통 화면 | 헤더·푸터, 반응형 메뉴 및 Bootstrap 기반 화면 구성 |

### 주요 실행 화면

<table>
  <tr>
    <td width="50%" valign="top">
      <strong>상세 조회</strong><br>
      <img src="docs/img/dept-detail.png" alt="부서 상세 조회" width="100%"><br>
      선택한 부서의 정보를 확인합니다.
    </td>
    <td width="50%" valign="top">
      <strong>신규 등록</strong><br>
      <img src="docs/img/dept-insert.png" alt="부서 등록 화면" width="100%"><br>
      부서번호, 부서명, 지역을 입력합니다.
    </td>
  </tr>
  <tr>
    <td colspan="2" align="center" valign="top">
      <strong>정보 수정</strong><br>
      <img src="docs/img/dept-update.png" alt="부서 수정 화면" width="480"><br>
      부서번호를 유지하고 부서명과 지역을 수정합니다.
    </td>
  </tr>
</table>

### 입력값 검증 화면

<p align="center">
  <img src="docs/img/dept-validation.png" alt="입력값 검증 오류 안내" width="960">
</p>

입력 조건에 맞지 않는 경우 해당 입력창에 오류를 표시합니다. Oracle 컬럼의 바이트 길이 제한에 따른 검증 방식은 [5.1 Oracle 컬럼 기준 입력값 검증](#51-oracle-컬럼-기준-입력값-검증)에서 설명합니다.

<details>
<summary><strong>추가 실행 및 처리 결과 화면 보기 (4장)</strong></summary>

<table>
  <tr>
    <td width="50%" valign="top">
      <strong>신규 등록 결과</strong><br>
      <img src="docs/img/dept-insert-result.png" alt="신규 등록 결과" width="100%">
    </td>
    <td width="50%" valign="top">
      <strong>정보 수정 결과</strong><br>
      <img src="docs/img/dept-update-result.png" alt="정보 수정 결과" width="100%">
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <strong>삭제 확인</strong><br>
      <img src="docs/img/dept-delete.png" alt="부서 삭제 확인" width="100%">
    </td>
    <td width="50%" valign="top">
      <strong>부서 삭제 결과</strong><br>
      <img src="docs/img/dept-delete-result.png" alt="부서 삭제 결과" width="100%">
    </td>
  </tr>
</table>

</details>

## 4. 시스템 아키텍처

```mermaid
flowchart TD
    U[사용자 / 브라우저] -->|HTTP 요청| C[DeptController]
    C --> S[DeptService / DeptServiceImp]
    S --> D[DeptDAO / DeptDAOImp]
    D --> T[SqlSessionTemplate]
    T --> M[MyBatis Mapper XML]
    M --> O[(Oracle DEPT)]
    C -->|Model 데이터 전달| V[JSP / JSTL]
    V -->|HTML 응답| U
```

| 계층 | 역할 |
| --- | --- |
| Controller | 요청을 받아 입력값을 확인하고 Service를 호출한 뒤 화면에 필요한 데이터를 전달 |
| Service | 부서 관리 기능별 처리 및 DAO 호출 |
| DAO | SqlSessionTemplate을 이용한 데이터베이스 접근 |
| Mapper | 실행할 SQL 및 조회 결과 매핑 |
| DTO | 부서 데이터를 계층 간 전달 |
| View | Model로 전달받은 데이터를 JSP 화면에 표시 |

DB 처리 결과는 DAO와 Service를 거쳐 Controller로 반환됩니다. Controller는 화면에 필요한 정보를 Model에 담아 JSP로 전달합니다.

## 5. 핵심 구현

### 5.1 Oracle 컬럼 기준 입력값 검증

Oracle의 `DEPT` 테이블을 사용했습니다. 개발 당시 확인한 `AL32UTF8` 문자셋과 컬럼 정의를 기준으로 입력 제한을 구성했습니다.

| 컬럼 | 데이터 타입 | 애플리케이션 입력 기준 |
| --- | --- | --- |
| DEPTNO | NUMBER(2,0) | 1~99 사이의 정수 |
| DNAME | VARCHAR2(14 BYTE) | 공백만 입력 불가, 최대 14바이트 |
| LOC | VARCHAR2(13 BYTE) | 공백만 입력 불가, 최대 13바이트 |

관련 코드: [DeptDTO.java](src/main/java/jake/spring/dept/dto/DeptDTO.java) · [MyBatis Mapper XML](src/main/resources/mapper/mapper.xml)

한글과 영문은 글자 수가 같아도 UTF-8에서 차지하는 바이트 수가 다릅니다. 따라서 글자 수만 제한하지 않고 실제 DB 컬럼에 저장할 수 있는 바이트 수를 기준으로 검사했습니다.

예를 들어 `가나다라`는 12바이트, `가나다라마`는 15바이트입니다. 한글 5글자는 부서명(14바이트)과 지역(13바이트) 모두 입력 제한을 초과합니다.

- 브라우저에서는 JavaScript의 `TextEncoder`를 사용하여 입력값의 바이트 길이를 계산합니다.
- 서버에서는 Java의 `getBytes(StandardCharsets.UTF_8)`로 다시 검사합니다.
- Bootstrap의 입력 상태 및 오류 안내 기능을 활용하여 잘못된 값을 해당 입력창 아래에 표시합니다.
- 서버에서 검증에 실패하더라도 기존 입력값을 유지하도록 구성했습니다.

관련 코드: [JavaScript 입력 검증](src/main/webapp/resources/js/dept-validation.js) · [DeptController.java](src/main/java/jake/spring/dept/controller/DeptController.java)

### 5.2 Spring XML 설정 분리

Controller와 Service·DAO를 등록하는 설정 파일을 구분했습니다.

- `root-context.xml`: Service, DAO, DB 연결 등 공통 객체 설정
- `servlet-context.xml`: Controller, Spring MVC 요청 처리, 정적 파일 및 JSP 경로 설정
- `web.xml`: 루트 설정을 ContextLoaderListener에, 웹 설정을 DispatcherServlet에 연결

계층 간 필요한 객체는 생성자를 통해 전달하도록 구성했습니다.

관련 설정: [root-context.xml](src/main/webapp/WEB-INF/spring/root-context.xml) · [servlet-context.xml](src/main/webapp/WEB-INF/spring/appServlet/servlet-context.xml) · [web.xml](src/main/webapp/WEB-INF/web.xml)

### 5.3 Maven 의존성 및 WAR 구성

실행에 필요한 라이브러리와 테스트 또는 Tomcat에서 제공하는 라이브러리를 구분했습니다.

| 구분 | 적용 내용 |
| --- | --- |
| test | JUnit, spring-test 등 테스트용 라이브러리 |
| provided | Lombok, Servlet·JSP API 등 WAR에 포함할 필요가 없는 라이브러리 |
| 실행 의존성 | Spring, MyBatis, Oracle JDBC, JSTL 등 애플리케이션 실행에 필요한 라이브러리 |

Spring 모듈의 버전을 통일하고 중복 등록 및 의존성 범위를 확인했습니다.

관련 설정: [pom.xml](pom.xml)

## 6. 프로젝트 구조

<details>
<summary><strong>핵심 디렉터리 및 파일 구조 보기</strong></summary>

```text
spring-dept/
├── README.md
├── pom.xml
├── docs/
│   ├── img/                    # 실행 화면 캡처
│   └── video/                  # 시연 영상
└── src/main/
    ├── java/jake/spring/dept/
    │   ├── controller/DeptController.java
    │   ├── dto/DeptDTO.java
    │   ├── service/
    │   │   ├── DeptService.java
    │   │   └── DeptServiceImp.java
    │   └── dao/
    │       ├── DeptDAO.java
    │       └── DeptDAOImp.java
    ├── resources/
    │   ├── configuration/config.xml
    │   └── mapper/mapper.xml
    └── webapp/
        ├── index.jsp
        ├── WEB-INF/
        │   ├── web.xml
        │   ├── spring/
        │   │   ├── root-context.xml
        │   │   └── appServlet/servlet-context.xml
        │   └── views/dept/      # 조회·등록·수정·삭제 JSP
        └── resources/
            ├── css/global.css
            └── js/
                ├── header.js
                ├── footer.js
                └── dept-validation.js
```

</details>

## 7. 실행 방법

### 준비 환경

JDK 21, Maven, Apache Tomcat 11, Oracle Database 및 `DEPT` 테이블 접근 권한이 필요합니다.

1. [root-context.xml](src/main/webapp/WEB-INF/spring/root-context.xml)의 `jdbcUrl`, `username`, `password`를 자신의 Oracle 환경에 맞게 설정합니다. 공개용 예시 값으로는 DB에 연결되지 않습니다.
2. `pom.xml`이 있는 프로젝트 최상위 경로에서 다음 명령어를 실행합니다.

```powershell
mvn clean verify
```

3. 생성된 `target/spring.war`를 Tomcat 11에 배포합니다.
4. 브라우저에서 배포 경로로 접속합니다.

```text
http://localhost:8080/spring/
```

실제 접속 주소는 IntelliJ 또는 Tomcat에서 설정한 포트 및 컨텍스트 경로에 따라 달라질 수 있습니다. 개인 DB 접속 정보는 GitHub에 업로드하지 않습니다.

## 8. 검증 결과 및 개선 방향

### 8.1 검증 결과

| 검증 항목 | 개발 당시 확인 결과 |
| --- | --- |
| Maven 테스트 | `mvn clean test` 성공 기록 |
| Maven 빌드 | `mvn clean verify` 성공 기록 |
| WAR 생성 | `target/spring.war` 생성 |
| 의존성 범위 | 테스트·Lombok·컨테이너 제공 API 제외 확인 |
| JavaScript | 문법 검사 통과 기록 |
| 화면 검토 | 목록·상세·등록·수정·삭제 및 입력 검증 UI 확인 |
| 수동 시연 | 영상에서 등록·수정·삭제 처리 결과 및 목록 복귀 확인 |

위 결과는 개발 당시의 빌드·화면 검증 및 수동 시연 기록입니다. 전체 DB 변경 케이스에 대한 자동화 테스트나 성능 측정 결과는 아닙니다.

### 8.2 배운 점

- Controller, Service, DAO, Mapper, JSP가 연결되어 하나의 기능을 처리하는 흐름을 학습했습니다.
- 입력값을 검증할 때 화면의 요구사항뿐 아니라 DB의 컬럼 타입과 문자셋도 고려해야 한다는 점을 알게 되었습니다.
- Spring XML 설정과 Maven 의존성 설정이 애플리케이션 실행 및 배포에 어떻게 연결되는지 확인했습니다.

### 8.3 개선 방향

- Controller·Service 단위 테스트와 Oracle 연동 테스트 확대
- 중복 부서번호 등록 등 실패 상황에 대한 사용자 안내 개선
- 예외 처리 및 트랜잭션 처리 보완
- 업무별 로그 추가 및 DB 접속 정보 외부화
