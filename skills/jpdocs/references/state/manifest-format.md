# Manifest format

Use [manifest.yml](../../assets/templates/manifest.yml). Write only two keys on new projects. Reject duplicate keys and unsafe paths. Keep unknown existing fields untouched. Ignore obsolete fields. Before retiring nonempty legacy records offer a migration plan. Never discard historical data automatically.

- checkpoints: map from exact Git branch name to quoted full reviewed commit ID. For detached HEAD use detached/COMMIT. Read old structured entries via their commit field. Preserve other branch entries.
- documents: map keyed by managed relative path. Each value has exactly id (stable string), fingerprint (lowercase SHA-256 of UTF-8 content normalized to LF excluding generated updated and version header lines, raw bytes for native files), sources (map of repository path to blob ID), native (null for Markdown, otherwise exactly version and updated as strings with ISO date). Obtain Markdown versions from headers.

## Safe edits

Read current document content and preserve unrelated edits. Check raw content again immediately before replacing it. On concurrent edits or conflicting requirements skip that target and report the conflict. Keep the previous checkpoint for incomplete work. Use stored content fingerprints to avoid duplicate version increases on retry.
