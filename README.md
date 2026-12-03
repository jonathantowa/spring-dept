<div align="center">

<h1>Spring MVC 부서 관리 시스템</h1>

<p>부서의 조회부터 등록·수정·삭제까지, Spring MVC의 요청 처리 흐름을 구현한 웹 애플리케이션</p>

<p>
  <img src="https://img.shields.io/badge/Java-334155?style=flat-square" alt="Java">
  <img src="https://img.shields.io/badge/Spring_Framework-6DB33F?style=flat-square" alt="Spring Framework">
  <img src="https://img.shields.io/badge/MyBatis-475569?style=flat-square" alt="MyBatis">
  <img src="https://img.shields.io/badge/Oracle_DB-C74634?style=flat-square" alt="Oracle Database">
  <img src="https://img.shields.io/badge/JSP-64748B?style=flat-square" alt="JSP">
  <img src="https://img.shields.io/badge/Bootstrap-7952B3?style=flat-square" alt="Bootstrap">
  <img src="https://img.shields.io/badge/Maven-475569?style=flat-square" alt="Maven">
  <img src="https://img.shields.io/badge/Tomcat-D4A017?style=flat-square" alt="Tomcat">
</p>

<p>
  <a href="#시연-영상">시연 영상</a> ·
  <a href="#프로젝트-소개">프로젝트 소개</a> ·
  <a href="#주요-기능">주요 기능</a> ·
  <a href="#중점적으로-구현한-부분">구현 포인트</a> ·
  <a href="#실행-방법">실행 방법</a>
</p>

</div>

<!-- HERO_SCREENSHOT_PLACEHOLDER
대표 화면을 준비한 뒤 아래 태그를 이 주석 밖으로 꺼내 사용합니다.
별도의 대표 이미지 없이 docs/img/dept-list.png를 재사용할 수 있습니다.
<p align="center">
  <img src="docs/img/dept-list.png" alt="부서 목록과 조회 건수" width="960">
</p>
-->

## 시연 영상

<p align="center">
  <a href="docs/video/spring-dept-demo.mp4"><strong>▶ 부서 관리 프로그램 시연 영상 열기 (MP4)</strong></a>
</p>

약 **54초** 동안 부서 조회, 입력 오류 안내, 등록·수정·삭제 과정을 보여줍니다. 영상 해상도는 1920 × 1040이며 파일 크기는 약 7.2MB입니다.

- **조회**: 전체 부서 목록에서 상세 정보로 이동
- **입력 검증**: 부서번호 미입력과 한글 입력의 바이트 제한 오류 안내
- **등록**: 50번 부서를 `HR / DAEGU`로 등록하고 결과 확인
- **수정**: 같은 부서의 지역을 `NEW YORK`으로 변경
- **삭제**: 삭제할 정보를 확인한 뒤 삭제하고 전체 목록으로 복귀

<!-- VIDEO_EMBED_OPTION
현재 링크는 저장소에 포함한 MP4 파일로 연결됩니다.
GitHub 업로드 자산 URL을 이용한 본문 재생은 추후 실제 업로드 URL을 받은 뒤 적용합니다.
-->

## 프로젝트 소개

Oracle `DEPT` 테이블의 부서 정보를 관리하는 웹 애플리케이션입니다. 사용자의 요청을 받아 SQL을 실행하고, 처리 결과를 JSP 화면에 보여주는 전체 흐름을 구현했습니다.

특히 **DB 컬럼에 맞는 입력 검증**, **Spring XML의 설정 범위 구분**, **배포에 필요한 의존성 정리**에 중점을 두었습니다.

- **주요 개발 기록**: 2026년 10월 20일~29일
- **학습 목표**: HTTP 요청부터 DB 처리, JSP 화면 반환까지 Spring MVC의 동작 흐름 구현
- **개발 과정**: 기능별 DFD 설계 → 계층별 코드 구현 → 화면 연동 → 유효성 검사 → 빌드 및 동작 검토
- **작업 및 AI 활용**: Codex와 협업하여 요구사항을 구체화하고, 생성된 코드를 프로젝트에 맞게 검토·수정하며 화면 연동과 빌드 결과를 확인했습니다.

### 사용 기술

- **언어·백엔드**: Java 21, Spring Framework 7.0.9, Spring MVC
- **DB 접근**: MyBatis, MyBatis-Spring, `SqlSessionTemplate`, Oracle JDBC, HikariCP
- **데이터베이스**: Oracle Database
- **화면**: JSP, JSTL, Bootstrap 5.3.8, JavaScript
- **설정·배포**: Spring XML, Jakarta Servlet, Maven, WAR, Apache Tomcat 11
- **기타**: Lombok, SLF4J / Log4j2 기본 설정

Spring Boot·Gradle 전환도 검토했으나 기존 Spring Framework·Maven·MyBatis·JSP 구조를 유지했습니다. 화면은 JSP 서버 렌더링 방식으로 구성했습니다.

## 주요 기능

- **전체 조회** — 부서 목록과 조회 건수를 표시하고, 등록된 부서가 없는 경우 안내합니다.
- **상세 조회** — 부서번호로 정보를 조회하고, 조회 대상이 없는 경우 화면에서 안내합니다.
- **신규 등록** — 부서번호·부서명·지역을 입력받고, 형식과 바이트 길이를 검사합니다.
- **수정** — 기존 정보를 불러와 부서명과 지역을 변경합니다. 부서번호는 읽기 전용으로 표시합니다.
- **삭제** — 삭제 확인 화면과 처리 결과를 제공하고, DB 제약조건으로 삭제할 수 없는 경우 안내합니다.
- **입력 피드백** — 오류를 해당 입력창 아래에 표시하며, 서버 검증 오류 시 입력값을 유지합니다.
- **공통 화면** — 헤더·푸터와 반응형 메뉴·카드·테이블·폼을 구성했습니다.

로그인은 초기 DFD에서 검토했으나 최종 구현 범위에는 포함하지 않았습니다. 중복 부서번호에 대한 별도의 사전 조회 검사는 현재 등록 로직에 포함되어 있지 않습니다.

<!-- SCREENSHOT_GALLERY_PLACEHOLDER
현재 docs/img/에 저장된 파일의 경로와 확장자를 반영했습니다.
모든 캡처에서 오른쪽 ChatGPT 사이드바와 도구막대를 잘라낸 뒤 같은 파일명으로 저장합니다.
준비가 끝나면 아래 '## 화면 구성 및 시연'부터 table 종료까지를 이 주석 밖으로 꺼냅니다.
아래 table은 화면을 배치하기 위한 HTML 레이아웃입니다.

## 화면 구성 및 시연

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>부서 목록</h3>
      <img src="docs/img/dept-list.png" alt="전체 부서 목록과 조회 건수">
      <p>등록된 부서와 조회 건수를 확인하고 상세 화면으로 이동합니다.</p>
    </td>
    <td width="50%" valign="top">
      <h3>상세 조회</h3>
      <img src="docs/img/dept-detail.png" alt="선택한 부서의 상세 정보">
      <p>선택한 부서의 정보를 확인하고 수정·삭제 화면으로 이동합니다.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>신규 등록</h3>
      <img src="docs/img/dept-insert.png" alt="부서번호와 부서명 및 지역을 입력한 등록 화면">
      <p>부서번호·부서명·지역을 입력해 새로운 부서를 등록합니다.</p>
    </td>
    <td width="50%" valign="top">
      <h3>정보 수정</h3>
      <img src="docs/img/dept-update.png" alt="읽기 전용 부서번호와 수정 가능한 부서명 및 지역">
      <p>부서번호를 유지한 채 부서명과 지역을 변경합니다.</p>
    </td>
  </tr>
  <tr>
    <td colspan="2" valign="top">
      <h3>삭제 전 확인</h3>
      <img src="docs/img/dept-delete.png" alt="삭제할 부서 정보와 삭제 확인 버튼" width="960">
      <p>삭제할 부서의 정보를 확인하고, 삭제 또는 취소를 선택합니다.</p>
    </td>
  </tr>
  <tr>
    <td colspan="2" valign="top">
      <h3>한글 입력과 바이트 제한 안내</h3>
      <img src="docs/img/dept-validation.png" alt="부서명 14바이트와 지역 13바이트 제한 초과 시 입력창별 오류 안내" width="960">
      <p>부서명은 최대 14바이트, 지역은 최대 13바이트까지 입력할 수 있습니다. 제한을 넘으면 해당 입력창 아래에 오류를 표시합니다.</p>
    </td>
  </tr>
</table>

<details>
<summary>등록·수정·삭제 처리 결과 보기</summary>

### 등록 결과

![신규 부서 등록 결과](docs/img/dept-insert-result.png)

부서번호 50, 부서명 HR, 지역 DAEGU의 등록 결과를 안내합니다.

### 수정 결과

![부서 수정 결과](docs/img/dept-update-result.png)

같은 부서번호를 유지한 채 지역을 BUSAN으로 변경한 결과를 안내합니다.

### 삭제 결과

![부서 삭제 결과](docs/img/dept-delete-result.png)

50번 부서의 삭제 완료를 안내하고 전체 목록으로 이동할 수 있습니다.

</details>
-->

## 중점적으로 구현한 부분

### 1. DB 저장 기준에 맞춘 입력 검증

한글과 영문은 같은 글자 수라도 저장에 필요한 바이트 수가 다릅니다. 개발 당시 확인한 Oracle `AL32UTF8` 환경과 `DEPT` 컬럼 정의를 기준으로, 문자 개수 대신 UTF-8 바이트 길이를 검사하도록 구현했습니다.

> [!IMPORTANT]
> 부서명은 최대 **14바이트**, 지역은 최대 **13바이트**입니다.
> 브라우저에서 입력을 안내하고, 서버에서도 같은 기준으로 다시 검사합니다.

- **부서번호**: `NUMBER(2,0)`에 맞춰 1~99 정수를 입력받습니다.
- **부서명**: `VARCHAR2(14 BYTE)`에 맞춰 공백만 입력하는 경우와 14바이트 초과를 검사합니다.
- **지역**: `VARCHAR2(13 BYTE)`에 맞춰 공백만 입력하는 경우와 13바이트 초과를 검사합니다.

예를 들어 `가나다라`는 UTF-8에서 12바이트이고, `가나다라마`는 15바이트입니다. 따라서 한글 5글자를 입력하면 부서명과 지역 모두 제한을 초과합니다. 한글·영문·공백이 섞인 입력도 전체 바이트 수로 판단합니다.

브라우저는 JavaScript의 `TextEncoder`로 길이를 계산합니다. 입력하거나 포커스를 옮길 때 Bootstrap의 `is-valid`, `is-invalid`, `invalid-feedback`을 적용하고, 제출 시 첫 번째 오류 입력창으로 초점을 이동합니다. jQuery나 경고창·모달 없이 브라우저 기본 JavaScript로 구현했습니다.

서버는 `DeptController`에서 `getBytes(StandardCharsets.UTF_8)`로 다시 확인합니다. 브라우저의 검사만으로 저장 여부를 판단하지 않도록 했으며, 검증에 실패하면 입력값과 필드별 오류를 화면에 돌려줍니다.

관련 코드: [브라우저 검증](src/main/webapp/resources/js/dept-validation.js) · [서버 검증](src/main/java/jake/spring/dept/controller/DeptController.java)

### 2. Spring XML에서 객체 등록 범위 구분

요청을 처리하는 Controller와 Service·DAO의 등록 범위를 나누어, 각 설정 파일이 담당하는 역할을 구분했습니다.

- **루트 컨텍스트**: Controller를 스캔 대상에서 제외하고, Service·DAO와 DB 연결 등 공통 객체를 구성합니다.
- **웹 컨텍스트**: Controller를 스캔하고, Spring MVC 요청 처리·정적 자원·JSP 뷰 경로를 설정합니다.

`web.xml`에서 루트 컨텍스트는 `ContextLoaderListener`, 웹 컨텍스트는 `DispatcherServlet`에 연결합니다. 계층 간 의존성은 생성자로 전달하도록 구성했습니다.

관련 설정: [루트 컨텍스트](src/main/webapp/WEB-INF/spring/root-context.xml) · [웹 컨텍스트](src/main/webapp/WEB-INF/spring/appServlet/servlet-context.xml) · [web.xml](src/main/webapp/WEB-INF/web.xml)

### 3. 실행 환경에 맞춘 Maven 의존성 정리

테스트에서 사용하는 라이브러리와 Tomcat이 제공하는 API를 구분해 WAR에 포함될 범위를 정리했습니다.

- **test**: JUnit, `spring-test` 등 테스트용 의존성
- **provided**: Lombok과 Tomcat이 제공하는 Servlet·JSP API
- **실행 의존성**: Spring, MyBatis, Oracle JDBC, JSTL 등 애플리케이션 실행에 필요한 라이브러리

Spring 모듈 버전을 통일하고 전이 의존성과 중복 등록도 검토했습니다. 이 작업은 실행에 필요한 의존성 구성을 정리한 것으로, 성능 향상이나 변경 전후 용량 감소를 측정한 결과는 아닙니다.

관련 설정: [pom.xml](pom.xml)

## 요청 처리 흐름과 아키텍처

등록·수정 요청은 Controller에서 입력값을 확인한 뒤 Service와 DAO를 거쳐 SQL을 실행합니다. 조회 결과나 처리 결과는 Controller가 Model에 담아 JSP에 전달합니다.

```mermaid
flowchart TD
    U["사용자 / 브라우저"] -->|"HTTP 요청"| C["DeptController"]
    C --> S["DeptService / DeptServiceImp"]
    S --> D["DeptDAO / DeptDAOImp"]
    D --> T["SqlSessionTemplate"]
    T --> M["MyBatis Mapper XML"]
    M --> O[("Oracle DEPT")]
    C -->|"Model 데이터 전달"| V["JSP / JSTL"]
    V -->|"HTML 응답"| U

    classDef view fill:#e8f1fb,stroke:#6383a8,color:#172b4d
    classDef logic fill:#edf5eb,stroke:#6f9166,color:#20351c
    classDef data fill:#fff4e5,stroke:#b18b58,color:#48351c
    class U,V view
    class C,S logic
    class D,T,M,O data
```

- **Controller**: 요청 매핑, 입력 검증, 처리 결과와 Model 데이터 전달
- **Service**: 부서 관리 메서드와 DAO 호출
- **DAO·Mapper**: `SqlSessionTemplate`을 통한 SQL 실행과 결과 매핑
- **DTO**: `DeptDTO`로 부서 데이터를 계층 간 전달
- **View**: Model 데이터와 오류 안내를 JSP/JSTL로 표시

Mapper에서는 `#{...}` 바인딩 파라미터를 사용합니다. 조회 결과는 호출 경로를 따라 Controller로 반환됩니다.

## 실행 방법

### 준비 환경

JDK 21, Maven, Apache Tomcat 11, Oracle Database와 `DEPT` 테이블 접근 권한이 필요합니다. 테이블의 컬럼 정의는 위 입력 검증 기준을 참고합니다.

1. [root-context.xml](src/main/webapp/WEB-INF/spring/root-context.xml)의 `jdbcUrl`, `username`, `password`를 자신의 Oracle 환경에 맞게 설정합니다. 공개용 예시 값으로는 DB에 연결할 수 없습니다.
2. 프로젝트 최상단(`pom.xml`이 있는 폴더)에서 아래 명령으로 빌드합니다.
3. 생성된 `target/spring.war`를 Tomcat 11에 배포합니다.
4. 브라우저에서 배포한 컨텍스트 경로로 접속합니다.

```bash
mvn clean verify
```

기본 WAR 이름을 사용한 일반적인 접속 예시는 `http://localhost:8080/spring/`입니다. IntelliJ 또는 Tomcat에서 지정한 컨텍스트 경로에 따라 실제 주소는 달라집니다.

실제 DB 사용자명과 비밀번호는 공개 저장소에 포함하지 않습니다. 접속 정보의 별도 파일 분리와 환경별 설정은 향후 보완할 항목입니다.

## 검증 결과와 프로젝트 구조

아래 빌드 결과와 용량은 **개발 당시 확인한 기록**이며, 현재 환경에서 새로 실행한 결과는 아닙니다.

기존 검증 기록의 최종 화면 캡처 과정에서는 Oracle 데이터를 보존하기 위해 실제 등록·수정·삭제를 재실행하지 않았습니다.

이후 추가한 시연 영상에는 입력 오류 안내, 50번 부서의 등록·수정·삭제 결과와 목록 복귀가 담겨 있습니다. 이는 화면을 통한 수동 시연이며, 위 빌드 기록이나 모든 DB 변경 케이스에 대한 자동화 테스트와는 구분합니다.

<details>
<summary>개발 당시 확인한 검증 결과</summary>

```text
│ 검증 항목	│ 개발 당시 결과	│
│--------------------------------	│----------------------------------------------------------	│
│ mvn clean test	│ 성공	│
│ mvn clean verify	│ 성공	│
│ WAR 생성	│ target/spring.war — 약 23.4 MB	│
│ WAR 의존성 범위 검토	│ 테스트·Lombok·컨테이너 제공 API 제외 확인	│
│ JavaScript 문법 검사	│ 통과	│
│ 실행 화면 검토	│ 목록·상세·등록·수정·삭제 화면 및 검증 UI 확인	│
```

</details>

<details>
<summary>핵심 소스 디렉터리 구조</summary>

```text
dept/
├── README.md
├── pom.xml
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
        │   └── views/dept/
        │       └── ... (조회·등록·수정·삭제 JSP)
        └── resources/
            ├── css/global.css
            └── js/
                ├── header.js
                ├── footer.js
                └── dept-validation.js
```

화면 캡처는 `docs/img/`, 시연 영상은 `docs/video/spring-dept-demo.mp4`에 보관합니다.

</details>

## 배운 점과 개선 방향

### 이번 프로젝트에서 다룬 내용

- **요청부터 화면까지의 연결**: Controller, Service, DAO, Mapper, JSP가 연결되는 과정을 구현하며 각 계층의 역할을 정리했습니다.
- **DB와 입력 검증의 관계**: 화면의 입력 제한을 정할 때 문자 개수뿐 아니라 실제 컬럼 타입과 문자셋을 확인해야 한다는 점을 배웠습니다.
- **설정과 배포의 관계**: Spring XML의 객체 등록 범위와 Maven 의존성 범위가 실행 환경 구성에 어떻게 연결되는지 확인했습니다.

### 앞으로 보완할 부분

- Controller·Service 단위 테스트 및 Oracle 연동 테스트 확대
- 중복 부서번호 등 등록 실패 상황에 대한 일관된 사용자 안내
- 예외 처리 및 트랜잭션 처리 정책 강화
- 업무 이벤트에 대한 `INFO`, `WARN`, `ERROR` 로그 추가
- DB 접속 정보 외부화 및 개발·배포 환경별 설정 분리

Log4j2와 SLF4J의 기본 설정은 구성되어 있으나, 업무별 로그 구현은 현재 범위에 포함하지 않았습니다.
