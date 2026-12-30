# Catalog
Edit this file to change what is essential. Paths are relative to `docs/`.
`release` = created or completed by the `release` command.

## Essential
| File | Contains | When |
|---|---|---|
| 01-initiation/vision-and-scope.md | Problem, users, goals, limits | sync |
| 02-planning/roadmap.md | Product roadmap, link to the backlog | sync |
| 02-planning/release-plan.md | What goes in each release | sync |
| 02-planning/changelog.md | Approved changes | sync |
| 03-analysis/requirements.md | PRD, SRS, functional and non-functional requirements | sync |
| 03-analysis/user-stories.md | User stories and acceptance criteria | sync |
| 03-analysis/business-rules.md | Business rules | sync |
| 03-analysis/state-transitions.md | State specification and state diagrams | sync |
| 03-analysis/open-questions.md | Unresolved questions | sync |
| ../GLOSSARY.md | Domain glossary | sync |
| 04-design/architecture/architecture.md | SAD, context and container diagrams, technology stack | sync |
| adr/ | Architecture decisions (only real decisions, no stubs) | sync |
| 04-design/design.md | Software design description | sync |
| 04-design/database/erd.md | Physical data model | sync |
| 04-design/database/data-dictionary.md | Tables and fields | sync |
| 04-design/api-contracts/openapi.yaml | API specification (no Markdown header) | sync |
| 04-design/api-contracts/api-errors.md | Error codes | sync |
| 04-design/security/security.md | Security architecture and permission matrix | sync |
| 05-implementation/environment-configuration.md | Setup, variables (names only, never secrets) | sync |
| 05-implementation/ci-cd.md | Pipelines | sync |
| 06-testing/test-strategy.md | How the project is tested | sync |
| 06-testing/test-cases/test-cases.md | Test cases | sync |
| 06-testing/test-reports/test-report.md | Real test results and known defects | sync |
| 06-testing/definition-of-done.md | Completion criteria | sync |
| 06-testing/acceptance-testing/uat.md | User acceptance testing | release |
| 07-deployment/infrastructure/infrastructure.md | Infrastructure | sync |
| 07-deployment/deployment-guide.md | Installation and deployment | sync |
| 07-deployment/release-notes/<version>.md | What changed | release |
| 09-handover/acceptance-checklist.md | Deliverables acceptance | release |
| 10-maintenance/runbook.md | Operations | release |

## Optional (offer only when justified)
- Initiation: business case, project charter, statement of work, feasibility study, stakeholder register, RACI, project management plan, deliverables register
- Planning: project schedule, WBS, master board, risk register and matrix, issue log, decision log, dependency register, status report, budget, communication plan
- Analysis: BRD, use cases, BPMN, decision tables, traceability matrix, assumptions and constraints
- Architecture: RFC, component diagram, deployment diagram, quality attribute scenarios
- DDD and microservices: domain map, bounded context catalog, context map, domain model, service catalog, service dependency map, event catalog, data ownership, distributed transactions, resilience
- Design: class, sequence and activity diagrams, conceptual and logical data models, data flow diagram, data migration plan, wireframes
- Integration and security: AsyncAPI, interface control document, API versioning, external integrations, developer guide, threat model, data protection
- Implementation: API collection, fitness functions, technical debt register, SBOM
- Testing: quality plan, test plan, test data, performance report, code quality report, vulnerability assessment
- Deployment: rollback plan, backup and recovery, observability, SLI/SLO, user manual, administrator manual
- Review and closure: lessons learned (08-review/), handover, closure report, acceptance certificate, maintenance plan, SLA, incident response

Put each optional file in the folder of its phase (01 to 10).

## Never generated
Source code, database migrations, automated tests and release packages: read them only.
The backlog and defects stay in the issue tracker; link to them.
