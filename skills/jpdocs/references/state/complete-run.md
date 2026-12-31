# Complete the run

Protect pre-existing local edits and concurrent writes by checking fingerprints before replacing targets. Skip conflicts, report and retain pending work. Verify links, unique ID definitions, template references, versions and native schemas.
Maintain documents by relative path per [manifest format](manifest-format.md). Preserve unknown fields. Keep processed fingerprints for idempotent retries. Save manifest.yml last only on change.
After successful reconciliation set only checkpoints[current branch] to the full pinned commit ID. Preserve other branches. On incomplete work report gaps in chat and retain the previous commit so the next sync can retry. Skip advancement for thread-only runs. Do not record skipped document choices.
Return created, changed, pending and unchanged counts, reviewed commit and complete linked inventory grouped by stage and phase from metadata, including versions and missing inputs. Show additional options only on request. Never stage or commit.
