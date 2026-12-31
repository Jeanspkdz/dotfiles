# init

1. If `docs/manifest.yml` exists, stop and suggest `sync`. If the repo already has application code, suggest `adopt` and stop.
2. Ask about the problem, users, scope, constraints and stack. Skip the catalog and Git history. Use existing evidence first. Ask remaining questions in small rounds.
3. After location selection create only:
   - `docs/manifest.yml` (from [initial project state](../manifest-format.md#initial-project-state))
   - `docs/01-initiation/vision-and-scope.md`
   - `docs/02-development/01-planning/roadmap.md`
   - `docs/02-development/02-analysis/open-questions.md`
4. Register each created document under documents by its relative path. Leave the full inventory for the first sync. Validate headers and links before saving the manifest.
5. Leave the checkpoint empty until first baseline.
