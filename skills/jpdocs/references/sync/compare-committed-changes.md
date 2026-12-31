# Find changes since the last sync

Use this when sync needs committed evidence. The checkpoint identifies the last reviewed commit on this branch. Compare it with the current commit to locate affected documents.

## Normal sync

1. Pin HEAD as H. Without commits use only confirmed thread agreements. Resolve the branch with git branch --show-current or use the detached commit key.
2. Use its saved checkpoint as BASE. For a new branch use the nearest verified ancestor checkpoint or legacy last_synced_commit. Verify with git merge-base --is-ancestor BASE H.
3. Without any checkpoint or legacy base, inventory committed paths with git ls-tree -r --name-only H. Inspect only relevant paths via git show H:PATH. Return the baseline and skip range commands. If prior checkpoints exist but none is a verified ancestor, use history recovery below.
4. List changes with git log BASE..H and git diff --name-status -M BASE H. Ignore state-only updates.
5. Inspect only relevant paths using git diff BASE H -- PATH and git show H:PATH. Include committed document edits. Use local status solely to avoid overwriting work. Exclude staged, unstaged and untracked changes from implementation evidence.

## When history changes

- Merge: reconcile both parents and their document hashes.
- Rebase or squash: search for the stored tree with git log --format="%H %T" H. Otherwise compare saved blob IDs against git ls-tree -r H, including additions and removals. Open only differing relevant blobs.
- Missing evidence: show gaps and ask for a known commit or bounded scope before resetting the checkpoint. Keep unresolved work pending. Never read the whole codebase as fallback or change refs.
