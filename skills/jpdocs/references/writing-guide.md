# Writing project documents

Use the project language. Preserve established terminology, equivalent headings and stable identifiers. Apply these rules only to managed documents.

## 1. Check the evidence

| Claim | Required evidence |
|---|---|
| Intended behavior | Confirmed agreement in the invoking thread or an existing agreed requirement |
| Implemented behavior | Relevant code at the pinned commit |
| Passing test | Recorded execution result for the stated revision |
| Acceptance | Explicit acceptance record |

Keep intent and observed behavior separate. When they conflict, show both and ask before changing the disputed claim. Never infer a decision from a dependency or a passing result from a test file.

**Illustration only.** If a response time goal was agreed but no measurement exists, record the goal under requirements. In the test report write "Needs: measured latency, test environment and tested commit." Never invent a result. Do not copy example facts into project files.

## 2. Edit managed documents

Follow the selected template for structure. Keep one H1 in Markdown. Use the actual edit date in YYYY-MM-DD format. Preserve the document ID on rename. Quote versions. Keep native file formats intact.

Translate headings consistently, omit irrelevant or empty sections and number visible sections consecutively. Keep specialized headings under Content. Preserve the brief template citation in References.

For a due essential with insufficient evidence, write **Needs** followed by the exact missing inputs under Content. Preserve existing facts. Avoid empty headings, filler and invented outcomes.

## 3. Maintain traceability

Keep existing IDs. Use US-001 for stories, FR-001 for functional requirements, NFR-001 for nonfunctional requirements, BR-001 for rules and TC-001 for tests. Check existing definitions before allocating the next ID. Never reuse retired IDs.

Link records only when evidence supports the relationship. Use Mermaid when a diagram clarifies verified relationships.

## Versioning

Apply the first relevant rule for each document once per invocation.

| Situation | Result |
|---|---|
| Explicitly confirmed major change after first delivery | Increment major and reset minor, e.g. 1.7 to 2.0 |
| First inclusion in release | Promote 0.x to 1.0 |
| New document outside release | Start at 0.1 |
| Substantive change, including committed manual edits | Increment minor once, e.g. 0.9 to 0.10 |
| Retry, unchanged release or metadata-only edit | Keep the current version and avoid date churn |

Compare fingerprints excluding generated date and version. If the baseline is unknown, recover the last verified content before assigning a bump. Product versions are independent.

**Merge example.** Combining distinct 0.4 revisions into new content yields 0.5. Matching one parent exactly keeps its version. Ask about conflicting facts before merging.

## Choose one template

### Edit or create

- Editing an existing section? Apply the change in place and continue the command without opening a template.
- Creating a document or adding a section? Look up just that document below. For a section, use only its corresponding headings and prompts.
- Existing ADRs and glossary entries are links only. Skip absent records.

### Find the template

Use the catalog path to choose the template. Keep the project's existing document location when it has an alias. Paths in the left column are relative to the project documentation folder. Template links point inside this skill.

Use the first two folders under 02-development or the first folder under 01-initiation and 03-maintenance. Append the final filename, skipping intermediate folders. Keep existing project paths as aliases.

 The last two rows are exceptions: use the fixed template name while substituting the actual version or reporting period in the output path.

| Document path (illustrative version and period) | Skill template |
|---|---|
| `02-development/02-analysis/requirements/srs.md` | [srs.md](../assets/templates/02-development/02-analysis/srs.md) |
| `02-development/06-release/release-notes/1.0.0.md` | [release-notes.md](../assets/templates/02-development/06-release/release-notes.md) |
| `02-development/07-review/status-reports/2026-01.md` | [status-report.md](../assets/templates/02-development/07-review/status-report.md) |

If the expected template is unavailable, flag a broken skill installation or catalog mapping. Report both paths and leave that document untouched.

### Render and check

1. Read the selected template's authoring comments. For a missing section use only that section.
2. Remove comments, sample data and placeholders.
3. Preserve the template citation. Use the selected template citation for structure only. Verify project facts separately. When adapting external material verify its license and notices before copying. Flag uncertain authorship. For external evidence link the original artifact.

Give a hypothetical example only on request, separately in chat. Never transfer hypothetical facts to the project.

## Missing inputs

Ask only for facts unavailable from sources. Group infrastructure, deployment and installation under deployment. Use the reply only for this run.

- now: gather details and fill the file.
- later: for due essentials use status not-started and a Needs line. Revisit the Needs line when relevant evidence arrives.
- not-applicable: skip creation this run. Preserve any existing file.

Do not stub decisions, unconfirmed glossary entries, external evidence or optional items. For missing native specifications record Needs in open questions and defer the contract until real content exists. Never invent a schema, endpoint, test result or signature.
