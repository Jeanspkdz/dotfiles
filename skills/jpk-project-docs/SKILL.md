---
name: jpk-project-docs
description: Keep living project documentation in docs/, following the code and the decisions made. Use to init, adopt, sync or release project documentation.
argument-hint: init | adopt | sync | release <version>
disable-model-invocation: true
---

# Project docs

Command: `$ARGUMENTS`

Run the matching procedure. Read only that file, plus the catalog and conventions.

| Command | Procedure | Use |
|---|---|---|
| `init` | `references/init.md` | New project |
| `adopt` | `references/adopt.md` | Project that already has code |
| `sync` | `references/sync.md` | After a feature or a grilling session |
| `release <version>` | `references/release.md` | A version is ready for users |

Always read `references/catalog.md` and `references/doc-conventions.md` before writing.
If the command is empty or unknown, show the table and stop.

## Rules for every command
1. Show the plan (files to create or change) and wait for approval before writing.
2. Write only under `docs/`, plus `GLOSSARY.md`. Never change source code. Never deploy or publish.
3. Never invent facts. Mark guesses `(Inferred)` and put questions in `docs/03-analysis/open-questions.md`.
4. Every essential document exists. Without information, it is a stub with `status: not-started` and a `Needs:` line.
5. If the code and a documented decision disagree, ask which one is right.
6. `docs/manifest.yml` holds sync state, the file list and the user's answers. Status and version live only in document headers.
7. Read existing files first. Update them; never overwrite or duplicate them.
8. Reuse `GLOSSARY.md` (or an existing `CONTEXT.md`) and `docs/adr/` from grill-with-docs.
