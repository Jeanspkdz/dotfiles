# adopt

1. If `docs/manifest.yml` exists, stop and suggest `sync`.
2. List existing documentation. Link to it or propose moving it; do not duplicate it.
3. Read code, database schema, API, configuration, tests and Git log.
4. Use the same folder structure as `init` (see catalog). Include the three `init` files.
5. Create every essential document: filled from evidence, or a `not-started` stub.
6. Mark business rules and reasons deduced from code `(Inferred)`. Ask the user to confirm them.
7. Do not recreate past iterations or releases. This is the baseline.
8. Offer optional documents as in `sync`, then save the manifest with HEAD as `last_synced_commit`.
