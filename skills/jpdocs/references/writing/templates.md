# Choose one template

## When to open a model

- Existing complete section: edit in place and stop here.
- New document or missing section: resolve the target below.
- Generated API contract: leave it to the project tooling and stop.

## Resolve the path

Use the canonical catalog target even when the project uses a different filename. Under the skill root, open only assets/templates/AREA/KEY.md. AREA is the first folder under the documentation root. KEY is the filename without its extension.

| Catalog target | Model |
|---|---|
| 03-analysis/requirements/srs.md | [srs.md](../../assets/templates/03-analysis/srs.md) |
| Version-specific release notes | [release-notes.md](../../assets/templates/07-deployment/release-notes.md) |
| Periodic status report | [status-report.md](../../assets/templates/08-review/status-report.md) |

Use shared/ only when explicitly requested. If a specific model is missing, report the target and expected template path. Do not silently substitute a generic file.

## Render and check

1. Read the selected model's authoring comments. For a missing section use only that section.
2. Follow [conventions](doc-conventions.md) for evidence, headings and versions. Remove comments, sample data and placeholders.
3. Preserve the template citation. Consult [sources](sources.md) only for provenance audits or template changes.

Give a hypothetical example only on request, separately in chat. Never transfer hypothetical facts to the project.
