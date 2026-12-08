# DSA Loan Portal (Bank Loan - Direct Selling Agent)

Spring Boot 3 + JSP + MySQL, Java 17. Works in VS Code and STS.

## What it does
- Agent registers / logs in (session based, plain text passwords: demo only)
- Browse 5 loan products (rate, max amount, commission %)
- Agent submits a loan application for a customer, EMI is calculated automatically
- Agent dashboard: counts + commission earned
- Admin approves / rejects applications; commission is added on approval
- Public EMI calculator

## Run
1. Install Java 17, Maven and MySQL. Start MySQL.
2. Edit `src/main/resources/application.properties` and set your MySQL password.
3. In the project folder run: `mvn spring-boot:run`
   (VS Code: install "Extension Pack for Java" + "Spring Boot Extension Pack", then run `DsaLoanApplication`.)
4. Open http://localhost:8080

The database `dsa_loan_db` and its tables are created automatically, and sample records are loaded
from `src/main/resources/data.sql`. To import manually instead, use `database/dsa_loan_db.sql`.

## Demo logins
| Role  | Username | Password |
|-------|----------|----------|
| Agent | agent1   | agent123 |
| Admin | admin    | admin123 |

## Structure
- `model` entities: Agent, LoanProduct, LoanApplication
- `repo` Spring Data JPA repositories
- `service` AgentService, LoanService (EMI + commission logic)
- `controller` AuthController, LoanController
- `src/main/webapp/WEB-INF/views` JSP pages, `src/main/resources/static/style.css`
