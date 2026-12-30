# init

1. If `docs/manifest.yml` exists, stop and suggest `sync`. If the repo already has application code, suggest `adopt`.
2. Ask about the problem, users, scope, constraints and stack. Use the `grilling` skill if installed; otherwise ask in small rounds.
3. After approval, create only:
   - `docs/manifest.yml` (from `assets/templates/manifest.yml`)
   - `docs/01-initiation/vision-and-scope.md`
   - `docs/02-planning/roadmap.md`
   - `docs/03-analysis/open-questions.md`
4. Other folders and essential documents appear on the first `sync`.
5. Set `last_synced_commit` to HEAD, or leave it empty if there are no commits.
