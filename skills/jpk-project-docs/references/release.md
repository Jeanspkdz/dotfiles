# release <version>

1. Require a SemVer version (`1.2.0`). Ask if missing. Stop if it was already released.
2. Run the `sync` procedure.
3. Check the Definition of Done, tests and acceptance criteria. Report only results you have evidence for. List failures and open questions, and ask whether to continue.
4. Create or update the documents marked `release` in the catalog, plus `docs/07-deployment/release-notes/<version>.md`.
5. Ask again about anything answered "later".
6. Ask which documents the user approves. Approved ones get `status: approved`; apply the versioning rules.
7. Add lessons learned if the user has any.
8. Record the release, commit and document versions in the manifest.

Do not tag, deploy or publish.
