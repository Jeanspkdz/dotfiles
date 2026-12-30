# Documentation conventions
These cover documents only, never code style.

## Files
- English, kebab-case names.
- ADRs: `docs/adr/0001-short-title.md`.
- Use the template in `assets/templates/` for that type, else `document.md`.

## Header (every Markdown document except ADRs written by grill-with-docs, and GLOSSARY.md)
```
---
title: Business Rules
status: draft        # not-started | draft | approved
version: 0.1
updated: YYYY-MM-DD
---
```

## IDs
`US-001` user story, `FR-001` functional, `NFR-001` non-functional, `BR-001` business rule, `TC-001` test case.
Never reuse or renumber. Mark old items `Deprecated`. Trace them: US-003 → BR-007 → TC-012.

## Writing
- One name per concept, as in `GLOSSARY.md`.
- One fact in one place; elsewhere link to it or cite its ID.
- Mark unconfirmed statements `(Inferred)`.
- Diagrams in Mermaid.

## Versioning
- Drafts: no version change while editing.
- First approval at a release: `1.0`. Later releases: +0.1 only if content changed.
- An edited approved document returns to `draft` and keeps its version until the next release.
- ADRs: no versions; a new ADR supersedes the old one.
- Logs (changelog, decision, risk, issue): append entries, no version field.
