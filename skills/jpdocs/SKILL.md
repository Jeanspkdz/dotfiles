---
name: jpdocs
disable-model-invocation: true
description: Maintain project documentation from confirmed agreements and committed changes.
---

# Project docs

Maintain a single evolving set of documents across increments. Use committed behavior and confirmed agreements from the invoking thread. Keep intended behavior distinct from implementation.

## Workspace

Store project documentation in **`docs/` at the Git repository root**, even when invoked from a subdirectory. During setup or when a custom location is configured, follow [storage](references/state/storage.md).

Resolve skill references and templates relative to the skill folder. Keep project documents in the selected documentation folder.

Preserve unrelated edits. Never stage, commit, tag, deploy, publish or change source code or AGENTS.md. Link relevant existing ADRs and glossary entries. Skip absent records.

## Commands

Choose one command. If none is specified, show the choices below and wait.

- For a new project open [init](references/commands/init.md).
- For existing code without a manifest open [adopt](references/commands/adopt.md).
- To update documentation open [sync](references/commands/sync.md).
- For a specific delivery open [release VERSION](references/commands/release.md).

## Every run

1. **Prepare.** Read [writing conventions](references/writing/doc-conventions.md) and the [manifest format](references/state/manifest-format.md) before starting the selected command.
2. **Write.** Update existing sections in place. When creating a document or adding a missing section, use the [template lookup guide](references/writing/templates.md) to open only the matching template.
3. **Finish.** After successful writes or a successful run with no changes, the command invoked by the user runs [completion](references/state/complete-run.md) exactly once. If a prerequisite fails, stop and report what is missing.
