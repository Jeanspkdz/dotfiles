# Software design

Select a subsection below before reading rows. A change to an endpoint alone needs only 3.4. Read a second block only for independent evidence such as a changed permission or schema.

- System boundaries, runtime containers, technology choices or significant decisions. Skip routine reversible edits. Read [3.1 Architecture design](design/architecture.md).
- Only for actual domain boundaries, event ownership or distributed services. Skip for simple CRUD. Read [3.2 Domain-Driven Design and microservices](design/domain.md).
- Schema, relationships, transitions, permissions or interaction changes. A new table affects the physical model and dictionary. Read [3.3 Detailed software and database design](design/data.md).
- Endpoint, payload, response, error code, API version or integration changes. Compare the actual route with the existing contract. Update only changed operations and errors. Read [3.4 API and integration design](design/api.md).
- Authentication, trust boundaries, sensitive data or threat controls. Require evidence before asserting mitigation. Read [3.5 Security design](design/security.md).
