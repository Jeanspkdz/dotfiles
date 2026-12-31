---
name: jpdocs
disable-model-invocation: true
description: Maintain project documentation from confirmed agreements and committed changes.
---

# Project docs

Maintain a single evolving set of documents across increments. Use committed behavior and confirmed agreements from the invoking thread. Keep intended behavior distinct from implementation.

## Workspace

Identify the Git repository root even when invoked from a subdirectory. Default to **`docs/` at the Git root**. Resolve any `docs_root` in the root's `.project-docs.yml` before checking for the manifest.

During init or adopt ask once where to store documentation. Save only a custom location in that config, preferably relative to the Git root. Check access and path safety including symlinks. If unavailable, ask before proceeding. Keep managed documents and the manifest together. Link external equivalents in place.

Resolve skill references and templates relative to the skill folder. Keep project documents in the selected documentation folder.

Preserve unrelated edits. Never stage, commit, tag, deploy, publish or change source code or AGENTS.md. Link relevant existing ADRs and glossary entries. Skip absent records.

## Commands

Choose one command. If none is specified, show the choices below and wait.

- For a new project open [init](references/commands/init.md).
- For existing code without a manifest open [adopt](references/commands/adopt.md).
- To update documentation open [sync](references/commands/sync.md).
- For a specific delivery open [release VERSION](references/commands/release.md).

## Every run

1. **Prepare.** Read only the conventions through Versioning in [the writing guide](references/writing-guide.md) and the [manifest format](references/manifest-format.md) before starting the selected command.
2. **Write.** Protect pre-existing local edits and concurrent writes by checking fingerprints before replacing targets. Skip conflicts, report and retain pending work. Update existing sections in place. When creating a document or adding a missing section, use the [template lookup guide](references/writing-guide.md#choose-one-template) to open only the matching template.
3. **Finish.** Only the user-invoked command follows [Finish](#finish) once after writing or a successful no-op. If a prerequisite fails, stop and report what is missing.

## Finish

1. Verify links, unique ID definitions, template references, versions and native schemas.
2. Maintain documents by relative path per [manifest format](references/manifest-format.md). Preserve unknown fields. Keep processed fingerprints for idempotent retries. Save manifest.yml last only on change.
3. After successful reconciliation set only checkpoints[current branch] to the full pinned commit ID. Preserve other branches. On incomplete work report gaps in chat and retain the previous commit so the next sync can retry. Skip advancement for thread-only runs. Do not record skipped document choices.
4. Return created, changed, pending and unchanged counts, reviewed commit and complete linked inventory grouped by stage and phase from metadata, including versions and missing inputs. Show additional options only on request. Never stage or commit.
