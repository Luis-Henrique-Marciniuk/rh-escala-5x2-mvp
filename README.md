# rh-escala-mvp (Java 21 + Spring Boot)

Estrutura inicial do MVP multiempresa de RH, escala 5x2, dossie juridico e conciliacao Pix.

## Como rodar localmente

1. Suba o banco MySQL 8 com Docker:
   ```bash
   docker compose up -d
   ```
2. Rode a aplicacao pela IDE (Antigravity IDE -> `RhEscalaApplication.java` -> Run) ou via Maven:
   ```bash
   mvn spring-boot:run
   ```
3. Teste o health check:
   `GET http://localhost:8080/api/health`
