# Manifest format

## Initial project state

For init or adopt, start with this YAML in memory. Save it as manifest.yml in the selected documentation folder only when the command authorizes writing. Read existing project state on subsequent runs.

```yaml
checkpoints: {} # branch -> last fully reviewed commit
documents: {}   # managed path -> document metadata
```

## Validation

 Write only two keys on new projects. Reject duplicate keys and unsafe paths. Keep unknown existing fields untouched. Ignore obsolete fields. Before retiring nonempty legacy records offer a migration plan. Never discard historical data automatically.

- checkpoints: map from exact Git branch name to quoted full reviewed commit ID. For detached HEAD use detached/COMMIT. Read old structured entries via their commit field. Preserve other branch entries.
- documents: map keyed by managed relative path. Each value has exactly id (stable string), fingerprint (lowercase SHA-256 of UTF-8 content normalized to LF excluding generated updated and version header lines) and sources (map of repository path to blob ID). Read version and updated directly from Markdown headers.

## Safe edits

Read current document content and preserve unrelated edits. Check raw content again immediately before replacing it. On concurrent edits or conflicting requirements skip that target and report the conflict. Keep the previous checkpoint for incomplete work. Use stored content fingerprints to avoid duplicate version increases on retry.
