---
name: jpdocs
disable-model-invocation: true
description: Maintain project documentation from confirmed agreements and committed changes.
---

# Project docs

Maintain a single evolving set of documents across increments. Use committed behavior and confirmed agreements from the invoking thread. Keep intended behavior distinct from implementation.

## Workspace

Before reading or writing project state follow the [manifest contract](references/state/manifest-format.md).

The project owns the documents. The skill owns the reusable instructions and templates. Resolve docs/ from the Git root unless configured otherwise. On setup or custom paths consult [storage](references/state/storage.md). The manifest in that directory tracks paths, versions and reviewed commits.

Preserve unrelated edits. Never stage, commit, tag, deploy, publish or change source code or AGENTS.md. Link existing relevant ADRs and glossary entries only. Silently skip absent records.

## Commands

Follow one command. If unspecified, show init, adopt, sync and release VERSION and stop. Follow a link only when its condition applies. Stop when the current task is resolved.


- For a new project open [init](references/commands/init.md).
- For existing code without a manifest open [adopt](references/commands/adopt.md).
- To update documentation open [sync](references/commands/sync.md).
- For a specific delivery open [release VERSION](references/commands/release.md).

## Writing

Before editing Markdown read [conventions](references/writing/doc-conventions.md). For a new file or missing section select [one template](references/writing/templates.md). Resolve skill paths from this directory. Never scan all models to select one.


Only the top-level command runs completion. After its writes or a successful no-op follow [completion](references/state/complete-run.md) once. Stop on failed prerequisites.
