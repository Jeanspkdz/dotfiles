# Compare committed changes

1. Fix the current commit as the review target. Without commits use only confirmed agreements. Identify the current branch, or use detached/COMMIT outside a branch.
2. Verify that the branch checkpoint is an ancestor of the target. Otherwise find the closest verified ancestor among saved checkpoints.
3. For merges compare both parents with the merged result, including conflict resolutions. Verify affected documentation against the result.
4. After rewritten history look for an identical saved file tree if available. Without a reliable base list committed paths and inspect only relevant files and registered sources. Report uncertain coverage and ask for a bounded scope if necessary.
5. With a verified base identify additions, edits, renames and deletions through the target. Read only relevant committed differences, including manual documentation edits. Exclude state-only updates and uncommitted implementation. Preserve Git references.
