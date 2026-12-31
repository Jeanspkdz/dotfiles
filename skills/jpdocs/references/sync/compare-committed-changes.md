# Compare committed changes

1. Pin HEAD as H once. With no commits use only confirmed agreements. Identify the branch via git branch --show-current or detached/H.
2. Try its saved commit first. Verify ancestry with git merge-base --is-ancestor BASE H. If absent or invalid, find the nearest verified ancestor among saved commits using Git history. A commit can belong to multiple branches.
3. For a merge inspect changes from both parents to the merged result, including conflict resolutions and affected document sections. Reconcile against actual content at H. Never infer full coverage from one parent alone.
4. If rebase or squash invalidated a base still available locally, look for an equivalent tree in H history. Otherwise use a verified ancestor. Without a usable base inventory committed path names with git ls-tree -r --name-only H and inspect only relevant paths and registered document sources. Report uncertain coverage and request a bounded scope if needed. Skip range commands without a base.
5. With a verified base use git log BASE..H and git diff --name-status -M BASE H. Read affected paths only via git diff BASE H -- PATH and git show H:PATH. Include committed manual document edits. Ignore state-only changes. Never use uncommitted implementation as evidence or modify refs.
