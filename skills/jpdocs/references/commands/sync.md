# sync

Unless adopting, read manifest.yml. Use documents keys as the sole managed inventory. Verify paths on disk before proposing creation. For legacy files lists reconcile existing paths with documents before selection. Report uncertain mappings. Stop if missing and suggest init or adopt. Only when there are commits to inspect, pin HEAD once and use [find changes since the last sync](../git-changes.md) for committed changes. Always check confirmed agreements in the invoking thread even without new commits. Ignore speculation, discarded alternatives and uncommitted implementation. Document agreed intent separately from verified behavior. Resolve contradictions with the user.

### Scope
A planning and requirements interview covers only II/1 and II/2. If implementation commits are pending alongside it ask whether to include them. Report excluded commits and retain the previous checkpoint.
Infer stages and phases for this run only. Require explicit confirmation separately for delivery (II/6), optional handover or formal closure within II/6 and maintenance (III) per increment. Use confirmation only during this invocation. A release invocation confirms delivery only for that version. Never infer confirmation from tags or prior releases.

### Select before reading

Collect candidates before selection. Link external evidence only.

### Find missing essentials

1. Select only confirmed areas using the [document map](../document-map/document-map.md). For design use only matching subtopics.
2. In each selected file, read only the list under **Essential - create or update during sync**. Stop at the next heading. Take the path in backticks from each item. If the heading is absent, skip that list.
3. During release also include **Essential - create at confirmed delivery** and **Essential - create at confirmed delivery or handover** only for confirmed areas. Skip external evidence, existing equivalents and current scope exclusions. Inspect details only for missing or affected targets.

**Example:** If an API error changes, check the API error catalog in the API design list. Skip recommended and conditional entries during this essential inventory.

For each active area compare these paths with actual filenames under the selected documentation root, even without new commits. Check aliases before proposing a missing file. Use the manifest for tracking changes only. Handle legacy fields under the manifest contract. Never infer a refusal from absence. For a known target, find its exact relative path in references/document-map/ and read the matching item and nearest preceding level-two heading for priority and timing. For unknown change types follow the [document map](../document-map/document-map.md) only for matching evidence. Limit lookup to affected entries, then continue. Use source paths and stable IDs to revisit affected earlier sections. Read only relevant sections. Keep existing equivalents and plan edits to affected managed files.

### Select once

Combine caller candidates and discovered files by canonical path. For new or missing targets follow [ask which documents to create](../document-selection.md) before creation. For selected files with missing facts consult [missing inputs](../writing-guide.md#missing-inputs). During adoption or release return the plan even if empty. The caller owns writes and completion. For standalone sync apply selected creations and affected managed edits. On cancellation stop without writes.
