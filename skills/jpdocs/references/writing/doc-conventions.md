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

## 2. Identify the document

Start managed Markdown with YAML and one H1. Example only:

```markdown
---
id: "SRS"
title: "Software Requirements Specification"
version: "0.1"
updated: 2026-01-15
---

# Software Requirements Specification
```

Use the actual edit date in YYYY-MM-DD format. Preserve the document ID on rename. Quote versions. Keep native file formats intact.

## 3. Organize the body

Keep the following order. Translate consistently, skip empty or irrelevant sections and number the visible sections consecutively.

| Section | Include when | Write |
|---|---|---|
| Purpose | The reader needs the objective | Decision or task supported |
| Scope | Boundaries matter | Included work and agreed exclusions |
| Content | Always | Specialized headings from the selected template |
| Traceability | Evidence or dependencies exist | Stable IDs and verified paths |
| Open questions | An input is unresolved | Exact question or missing evidence |
| References | A model or external source was used | Brief template citation and relevant sources |

For a due essential with insufficient evidence, write **Needs** followed by the exact missing inputs under Content. Preserve existing facts. Avoid empty headings, filler and invented outcomes.

## 4. Maintain traceability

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
