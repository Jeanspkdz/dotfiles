# Manifest contract

For every read and write use the exact keys and types in [manifest.yml](../../assets/templates/manifest.yml). Require all eight top-level fields. Empty collections are valid. No extra keys at any level except explicitly keyed maps. Preserve unknown legacy data in place and request migration before rewriting incompatible state. Never silently discard data or guess mappings.

## Types

Use quoted strings for IDs, versions and Git hashes. Paths use forward slashes relative to the documentation root for documents and Git root for sources. Reject duplicate YAML keys and unsafe paths. Use full Git hashes for the repository's object format.

- last_synced_commit: string, empty before first successful reconciliation.
- active_stages: unique list of I, II, III, IV. active_phases: unique integers 1 through 7 requiring stage II.
- confirmed_scopes: map keyed by increment or version. Each value has exactly delivery, closure and maintenance, all booleans. Default false means unconfirmed. Only explicit confirmation sets true for that scope.
- documents: map keyed by managed relative path. Each value has exactly id (stable string), fingerprint (lowercase SHA-256 of UTF-8 content normalized to LF excluding generated updated and version header lines, raw bytes for native files), sources (map of repository path to blob ID), native (null for Markdown, otherwise exactly version and updated as strings with ISO date). Obtain Markdown versions from headers.
- checkpoints: map keyed by branch or detached commit. Each value has exactly commit, tree and blobs (repository path to blob ID map).
- pending: list of records with exactly path (relative string or null for branch work), reason (local-edits, concurrent-write, missing-evidence, unresolved-mapping, deferred-scope or validation-failed), task (specific string), commit (pinned hash or null), branch (branch or detached key, null before first commit). Remove resolved entries. Never record document selection preferences.
- releases: list of records with exactly version (unique product SemVer), commit (pinned hash) and documents (document path to quoted version map).

## Example of one entry

confirmed_scopes:
  "1.0.0":
    delivery: true
    closure: false
    maintenance: false

## Protect local work

Before editing an existing target inspect git status --porcelain -- PATH in its owning repository. If staged, unstaged or untracked edits exist, preserve them and defer with local-edits unless the bytes match the last verified skill output. A difference identifies changed content only. Never attribute authorship. For external unmanaged storage compare the recorded fingerprint and ask when uncertain. Capture the raw byte hash before reading and compare immediately before replacement. If changed skip with concurrent-write. Protect the manifest itself too. On conflict report pending work in chat if state cannot safely be saved.
