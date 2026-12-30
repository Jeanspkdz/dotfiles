---
name: generate-anki-vocabulary
description: Extract English vocabulary from the current conversation, review Spanish meanings with the user, then create an Anki Basic (and reversed card) CSV after explicit approval. Use when the user asks to make vocabulary cards from a conversation.
disable-model-invocation: true
---

# Generate Anki vocabulary

## Review vocabulary first

1. Scan the entire accessible current conversation, including earlier turns available in context and any accessible conversation history tools. If any messages are inaccessible, state that limitation plainly; never claim to have scanned them.
2. Collect every English word, phrasal verb, idiom, and expression the user asked about, translated, or practiced. Interpret mixed English and Spanish, and correct spelling mistakes. Preserve the meaning intended in context.
3. Deduplicate equivalent entries. Keep separate entries when the same spelling has distinct meanings that the conversation covered. Do not silently omit uncertain candidates; include them with a brief uncertainty note for review.
4. Show the complete list as a numbered Markdown table with columns `#`, `English term`, and `Spanish meaning`. Invite the user to add, remove, or change entries.
5. Incorporate corrections and show the complete revised list again. Repeat until the user explicitly approves the final list. Approval must refer to the current list; silence or a request for changes is not approval.
6. Stop after presenting the list and await approval. Create no CSV or other output file before approval.

## Card content

For each approved entry, write an accurate Spanish meaning and an American English IPA pronunciation enclosed in slashes. Write at least one memorable, natural English example sentence, preferably about software engineering, studying, work, or everyday life. Use multiple examples when they clarify distinct meanings or common usage. Keep sentences simple and preserve the intended meaning from the conversation. Resolve uncertain IPA or meanings before export; never invent a pronunciation with unwarranted confidence.

## CSV after explicit approval

Create one actual downloadable UTF-8 CSV file, with no header and exactly two fields per approved entry. Use a CSV writer that quotes and escapes commas, quotation marks, and special characters correctly. The target note type is **Basic (and reversed card)**, with field 1 mapped to Front and field 2 mapped to Back. Do not add columns, metadata rows, or other files.

Use HTML in each field so Anki preserves the layout. Escape vocabulary, translations, and examples as HTML text before inserting them into the templates. Avoid line breaks within the HTML source solely for layout; use the elements below.

Front field:

```html
<div style="text-align:center">rub<br>/rʌb/</div>
```

The term is the first line and its IPA is the immediately following line. Include no labels or blank line.

Back field with one example:

```html
<div style="text-align:center"><i>Frotar, restregar</i></div><br><div style="text-align:left">Rub your hands together to warm them up.</div>
```

Back field with multiple examples:

```html
<div style="text-align:center"><i>Frotar, restregar</i></div><br><div style="text-align:left">1. Rub your hands together to warm them up.<br>2. Don't rub your eyes when you're tired.</div>
```

The single `<br>` between the meaning block and examples creates exactly one blank display line. Keep the meaning centered and italic, the examples left aligned, and multiple examples numbered without extra blank lines. Include no headings.

## Validate and deliver

Read the CSV back with a CSV parser. Confirm UTF-8 decoding, no header, exactly two fields per row, one row per approved entry, no duplicates, and matching term order. Check that each Front has term then slash-delimited IPA on consecutive display lines, and each Back has italic centered Spanish meaning, one blank line, and one or more left-aligned English examples. Fix any failure before delivery. Link the actual CSV file and mention the Anki field mapping concisely.
