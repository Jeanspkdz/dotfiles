# Document map


Three lifecycle stages. Only stage II repeats seven phases per increment. Numbers in paths are folder prefixes. Several stages and phases can be active together.

Choose by evidence. Stop after the matching branches. A reference to another folder is a destination, not a request to load that folder.

- I - For problem, audience or scope changes, open [Project initiation](01-initiation/overview.md).
- II / 1 - For priority, schedule, dependencies, budget or risk changes, open [Planning and project control](02-development/01-planning.md).
- II / 2 - For new requirements, stories, rules, terms or unresolved questions, open [Requirements analysis](02-development/02-analysis.md).
- II / 3 - For architecture decisions, domain boundaries, data models, API contracts or security changes, open [Software design](02-development/03-design/choose-design-topic.md).
- II / 4 - For setup, pipeline, build or debt changes, open [Implementation](02-development/04-implementation.md).
- II / 5 - For test cases, execution results, defects or acceptance evidence, open [Testing and verification](02-development/05-testing.md).
- II / 6 - For installation, infrastructure, deployment or version notes, open [Release and deployment](02-development/06-release.md).
- II / 7 - For retrospective feedback or progress reports, open [Review and adaptation](02-development/07-review.md).
- II / 6 - Only for explicit formal acceptance, transfer of ownership or closure, open [Project closure and handover](02-development/06-release.md).
- III - For incidents, service objectives, operating procedures or upkeep, open [Operations and maintenance](03-maintenance/overview.md).

## How to read each list

- **Essential** - offer first and create only when selected within the confirmed scope. Delivery items wait for their stated milestone.
- **Recommended** - explain the benefit and ask before creating.
- **Conditional** - check the condition written beside the path. Ask only if it applies.
- **Review** - update the existing record. **Existing evidence** - link only.

## Shared destinations

- sync includes adopt and the sync inside release. release adds version-specific or acceptance work. init uses its own minimal list. Group rows by target and update sections together. Reuse earlier paths, including flat analysis files, changelog.md and test reports. Keep stable IDs across increments.
- For ADR and glossary rows only link relevant existing entries from docs/adr/, domain-glossary.md, GLOSSARY.md or CONTEXT.md. Silently skip missing records.
- @backlog, @board and @defects point to the tracker; link them from roadmap or test results. @source, @migrations, @tests and @package are read-only evidence. Link actual locations when known. Reuse external reports, collections and SBOMs. Never generate code, migrations, tests or binaries.
- Substitute a verified version or reporting period before writing. The same maintenance and review targets serve multiple stages.
