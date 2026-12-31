# sync

Unless adopting, read manifest.yml. Use documents keys as the sole managed inventory. Verify paths on disk before proposing creation. For legacy files lists reconcile existing paths with documents before selection. Preserve uncertain mappings as pending. Stop if missing and suggest init or adopt. Only when there are commits to inspect, pin HEAD once and use [compare committed changes](../sync/compare-committed-changes.md) for committed changes. Always check confirmed agreements in the invoking thread even without new commits. Ignore speculation, discarded alternatives and uncommitted implementation. Document agreed intent separately from verified behavior. Resolve contradictions with the user.

### Scope
A planning and requirements interview covers only II/1 and II/2. If implementation commits are pending alongside it ask whether to include them. Keep excluded commits pending and retain the previous checkpoint.
Infer active_stages I-IV from evidence. Only stage II contributes active_phases 1-7. Require explicit confirmation separately for delivery (II/6), closure (III) and maintenance (IV) per increment. Save scoped replies. A release invocation confirms delivery only for that version. Never infer confirmation from tags or prior releases.

### Select before reading

Collect candidates before selection. Link external evidence only.

For each active area compare [essential paths](../sync/find-missing-essentials.md) with actual filenames under the selected documentation root, even without new commits. Check aliases before proposing a missing file. Use the manifest for tracking changes only. Ignore legacy manifest.answers and preserve it untouched. Never infer a refusal from absence. For a known target, find its exact relative path in references/catalog/ and read the matching item and nearest preceding level-two heading for priority and timing. For unknown change types follow the [map](../catalog.md) only for matching evidence. Limit lookup to affected entries, then continue. Use source paths and stable IDs to revisit affected earlier sections. Read only relevant sections. Keep existing equivalents and plan edits to affected managed files.

### Select once

Combine caller candidates and discovered files by canonical path. For new or missing targets follow [document selection](../sync/select-documents.md) before creation. For selected files with missing facts consult [missing inputs](../state/missing-inputs.md). During adoption or release return the plan even if empty. The caller owns writes and completion. For standalone sync apply selected creations and affected managed edits. On cancellation stop without writes.
