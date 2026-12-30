# sync

## 1. Gather evidence
- Read the manifest. If missing, suggest `init` or `adopt` and stop.
- Changes: `git log` and `git diff <last_synced_commit>` (includes uncommitted work), plus `git status` for new files. If the commit is empty or unknown, inspect the whole repo.
- Spec and tickets: see `docs/agents/issue-tracker.md` (GitHub, `.scratch/` or other).
- Decisions in the current conversation, `GLOSSARY.md`, `docs/adr/`.
- This thread may not have seen the implementation. Trust the repository for what was built. If work seems to be on another branch or worktree, say so.

## 2. Detect the phase (more than one is possible)
| Indicator | Phase |
|---|---|
| New spec or decisions, no code changes | Analysis / design |
| Code changes | Implementation |
| New or changed tests | Testing |
| Deployment or CI/CD files | Deployment |
| New version tag | Release |

Ask only if the signs are unclear.

## 3. Plan
- Create missing essential documents (except those marked `release` in the catalog).
- Update only documents affected by the changes. A change such as a button colour updates nothing.
- Deployment documents: if there is no answer in the manifest, ask once: now / later / not applicable.
  - now: ask for details and write them.
  - later: create the stub and do not ask again until `release` or deployment files appear.
  - not-applicable: do not create them or ask again.
  Apply the same to any document waiting for user information, and to documents that cannot apply (for example OpenAPI without an API).
- Propose optional documents that the changes justify, each with a one-line description. Accept numbers or "none".
- Ask only for what cannot be found in the code, spec or conversation.

## 4. Report before writing
```
Detected: <phases>
Create: ...
Update: ...
Pending: <file> (needs ...)
Optional: 1) <name>: <short description>
```

## 5. After approval
Write, then check: headers present, no duplicate IDs, no broken links.
Update the manifest. Set `last_synced_commit` to HEAD only if the working tree is clean apart from documentation; otherwise keep the old value and say why.
