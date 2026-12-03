# Spring MVC 기반 부서 관리 시스템

> Java · Spring Framework · MyBatis · Oracle · JSP 기반 부서 CRUD 웹 애플리케이션

Oracle `DEPT` 테이블을 기반으로 부서 정보를 조회하고 등록·수정·삭제하는 서버 렌더링 웹 애플리케이션입니다. Spring MVC의 계층 분리, XML 기반 설정, MyBatis를 통한 SQL 실행, 데이터베이스 제약조건을 고려한 입력 검증을 구현했습니다.

## 1. 프로젝트 개요

- 개발 형태: 부서 관리 웹 애플리케이션
- 주요 개발 기록: 2026년 10월 20일~29일
- 목표: HTTP 요청부터 데이터베이스 처리 및 JSP 화면 반환까지의 전체 MVC 흐름 구현
- 개발 방식: 기능별 DFD 설계 → 계층별 코드 구현 → 화면 연동 → 유효성 검사 → 빌드 및 동작 검토
- AI 활용: Codex와의 협업으로 요구사항을 구체화하고 생성된 코드와 빌드 결과를 검토·개선

## 2. 기술 스택

| 구분 | 기술 |
| --- | --- |
| Language | Java 21 |
| Backend | Spring Framework 7.0.9, Spring MVC |
| Persistence | MyBatis, MyBatis-Spring, `SqlSessionTemplate`, Oracle JDBC |
| Database | Oracle Database |
| View | JSP, JSTL, Bootstrap 5.3.8, JavaScript |
| Configuration | Spring XML, Jakarta Servlet |
| Build / Deploy | Maven, WAR, Apache Tomcat 11 |
| Utility | Lombok, SLF4J / Log4j2 기본 설정 |

Spring Boot·Gradle 전환도 검토했으나, 본 프로젝트는 기존 Spring Framework·Maven·MyBatis·JSP 구조를 유지하는 것으로 결정했습니다. React나 REST API 기반 SPA가 아닌 JSP 서버 렌더링 방식입니다.

## 3. 주요 기능

| 기능 | 구현 내용 |
| --- | --- |
| 전체 조회 | 부서 목록 및 조회 건수 표시, 빈 목록 안내 |
| 개별 조회 | 부서번호 기준 상세 조회, 존재하지 않는 부서 처리 |
| 신규 등록 | 부서번호·부서명·지역 입력, 중복 및 유효성 확인 |
| 수정 | 기존 정보 조회, 부서번호 읽기 전용, 부서명·지역 변경 |
| 삭제 | 상세 화면에서 삭제 확인, 존재 여부 확인 후 처리 |
| 입력 검증 | 입력창별 Bootstrap 인라인 피드백 및 서버 검증 |
| 화면 구성 | 공통 헤더·푸터, 반응형 메뉴·카드·테이블·폼 |

로그인 기능은 초기 DFD에서 검토했으나 최종 구현 범위에 포함하지 않았습니다.

## 4. 시스템 아키텍처

```mermaid
flowchart LR
    U[사용자] --> C[DeptController]
    C --> S[DeptService / DeptServiceImp]
    S --> D[DeptDAO / DeptDAOImp]
    D --> T[SqlSessionTemplate]
    T --> M[MyBatis Mapper XML]
    M --> O[(Oracle DEPT)]
    C --> V[JSP / JSTL]
    V --> U
```

- **Controller**: HTTP 요청 매핑, 파라미터 처리, 서버 검증, Model 데이터 전달
- **DTO**: `DeptDTO`를 통해 부서 데이터를 계층 간 전달
- **Service**: 부서 관리 처리 흐름과 DAO 호출
- **DAO**: `SqlSessionTemplate`으로 MyBatis Mapper 실행
- **Mapper**: SQL과 DTO 필드 매핑, 바인딩 파라미터 사용
- **View**: Model의 데이터 및 오류 메시지를 JSP/JSTL로 렌더링

등록과 수정은 입력 화면에서 요청 데이터를 받아 `DeptDTO`로 전달합니다. 조회 결과는 반대 방향으로 Controller에 전달되며, Model을 통해 JSP에 표시됩니다.

## 5. 프로젝트 구조

핵심 소스 중심의 축약 구조입니다.

```text
dept/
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
    │   └── mapper/mapper.xml
    └── webapp/
        ├── index.jsp
        ├── WEB-INF/views/dept/
        │   └── ... (조회·등록·수정·삭제 JSP)
        └── resources/
            ├── css/global.css
            └── js/
                ├── header.js
                ├── footer.js
                └── dept-validation.js
```

## 6. 데이터베이스 설계 및 입력 검증

Oracle `DEPT`의 실제 컬럼 정의를 확인하여 검증 기준을 결정했습니다.

| 컬럼 | 데이터 타입 | 애플리케이션 검증 |
| --- | --- | --- |
| `DEPTNO` | `NUMBER(2,0)` | 1~99 정수, 등록 시 중복 방지 |
| `DNAME` | `VARCHAR2(14 BYTE)` | 공백만 입력 금지, UTF-8 최대 14바이트 |
| `LOC` | `VARCHAR2(13 BYTE)` | 공백만 입력 금지, UTF-8 최대 13바이트 |

Oracle의 문자셋 `AL32UTF8`을 고려해 단순 문자열 길이 제한이 아닌 바이트 단위 검증을 적용했습니다. 한글과 영문의 바이트 길이가 다르기 때문에 데이터베이스의 저장 한계를 프론트와 서버 양쪽에서 확인합니다.

### 클라이언트 및 서버 이중 검증

- Bootstrap `is-valid`, `is-invalid`, `invalid-feedback`을 사용해 개별 필드 아래에 안내 표시
- 입력 및 포커스 해제 시 해당 필드만 검사
- 제출 시 첫 번째 오류 필드에 초점을 이동하고 이후 입력 진행
- jQuery, 경고창, 모달 없이 브라우저 기본 JavaScript 사용
- 서버에서도 동일한 데이터 제약을 검사하고 오류 시 입력값을 보존
- 조회·삭제 대상이 존재하지 않을 경우 오류 화면을 통해 안내

## 7. 주요 기술적 문제 해결

### Spring XML과 계층 분리

Controller와 Service·DAO의 컴포넌트 스캔 범위를 점검하여 웹 계층과 루트 컨텍스트의 책임을 구분했습니다. 생성자 기반 의존성 주입을 사용하여 계층 간 연결 구조를 명확하게 유지했습니다.

### Oracle BYTE 컬럼과 한글 입력

문자 개수만 검사하는 방식은 `VARCHAR2(... BYTE)`에 한글을 입력할 때 DB 제약조건 위반을 일으킬 수 있습니다. 실제 컬럼 타입과 문자셋을 기준으로 클라이언트·서버 검증을 일치시켰습니다.

### Maven 의존성과 WAR 패키징

Spring 모듈 버전을 통일하고 전이 의존성과 중복 등록을 검토했습니다. `spring-test`는 `test`, Lombok 및 컨테이너 제공 API는 `provided` 범위로 정리하여 운영 WAR에 불필요한 라이브러리가 포함되지 않도록 했습니다.

## 8. 검증 결과

개발 당시 확인한 결과입니다.

| 검증 항목 | 결과 |
| --- | --- |
| `mvn clean test` | 성공 |
| `mvn clean verify` | 성공 |
| WAR 생성 | `target/spring.war` (약 23.4 MB) |
| WAR 의존성 범위 검토 | 테스트·Lombok·컨테이너 제공 API 제외 확인 |
| JavaScript 문법 검사 | 통과 |
| 실행 화면 검토 | 목록·상세·등록·수정·삭제 화면 및 검증 UI 확인 |

최종 화면 캡처 과정에서는 기존 Oracle 데이터를 보존하기 위해 실제 등록·수정·삭제를 재실행하지 않았습니다. 위 결과가 모든 DB 변경 케이스에 대한 자동화 테스트를 의미하지는 않습니다.

## 9. 실행 방법

### 사전 준비

- JDK 21
- Maven
- Apache Tomcat 11
- Oracle Database 및 `DEPT` 테이블 접근 권한

Oracle 연결 설정을 자신의 개발 환경에 맞게 변경합니다. 실제 DB 사용자명과 비밀번호는 공개 저장소에 포함하지 않습니다.

```bash
mvn clean verify
```

생성된 `target/spring.war`를 Tomcat에 배포한 뒤 애플리케이션 컨텍스트 경로로 접근합니다. 기본 WAR 이름을 사용하면 일반적인 접속 예시는 `http://localhost:8080/spring/`이며, 실제 컨텍스트 경로는 Tomcat 배포 설정에 따릅니다.

## 10. 개선 방향

- Controller 및 Service 단위 테스트와 Oracle 연동 테스트 확대
- 예외 응답 및 트랜잭션 처리 정책 강화
- 업무 이벤트에 대한 `INFO`, `WARN`, `ERROR` 로깅 추가
- DB 접속 설정 외부화 및 배포 환경 분리

현재 Log4j2와 SLF4J 기본 설정은 구성되어 있으나 업무별 로그 구현은 프로젝트 범위에서 제외했습니다.
