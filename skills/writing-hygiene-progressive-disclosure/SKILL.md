---
name: writing-hygiene-progressive-disclosure
description: Load before writing or editing reports, audits, pull request bodies, plan nodes, or replies that run past a screen. Orders content into four depth layers — summary with totals and scope, actions, groups, then detail — keeping actions, failures, and caveats visible while folding or deferring routine detail by medium.
tags: [writing, structure]
---

# Progressive disclosure

_Order a long document in four layers — summary with totals and scope, actions, groups, then detail — so a reader can stop after any layer and hold a true, complete picture at that depth._

## The four layers

1. **Summary, totals, and scope:** the result in a sentence or two, with counts that account for every item and an explicit statement of what was checked or skipped.
2. **What needs action:** every item the reader must act on or decide, by name and in full.
   Omit this layer when nothing needs action and say so in the summary.
3. **Groups:** each group's heading and count, keeping short or important groups open.
4. **Detail:** supporting evidence, uneventful items behind a count, and raw output.

Cutting the document below any layer must leave a true, self-contained picture.
`"2 fail to build"` stands alone; `"some problems came up"` forces the reader down a layer.
Nothing in a lower layer may contradict a higher one; any fact that changes what the summary means is a caveat and belongs in layer 1.

## Explicit scope and uncertainty

State coverage limits, skipped items, and unverified assumptions in the summary layer so a partial check is never read as exhaustive:

- `"Verified 12/15 repositories; 3 skipped (offline)."`
- `"Dry run over 12 services; nothing was changed."`
- `"Evaluated on macOS arm64 only; Linux build untested."`

## Folding and medium adaptation

Fold whole groups or whole blocks from the bottom — uneventful majorities and raw logs first — never mid-sentence or mid-list.

- **Never fold:** an action, a failure, or a caveat.
  A reader who opens nothing must still see all three.
- **Descriptive labels:** name what the fold holds and how much (`Already current (4)`, `Full run log, 212 lines`), reusing the same status markers as the summary.

Adapt layer 4 to the medium:

| Medium                                                 | Handling for layer 4 (detail)                                                                   |
| ------------------------------------------------------ | ----------------------------------------------------------------------------------------------- |
| Folding medium (GitHub issues, PRs, comments)          | Collapse inside `<details><summary>…</summary>` blocks.                                         |
| Interactive terminal reply (no folds)                  | Show layers 1–3, then name what was omitted, its count, and the file or command that prints it. |
| Static non-folding document (raw files, commit bodies) | Place detail in a closing section or a linked file.                                             |

```text
Dependency update (dry run, 12/12 services checked, nothing changed): 2 fail to build, 2 need a decision, 8 need nothing.

Fails to build (2)
- catalog: parser 4.0 removes `parse_legacy` (3 files)
- reports: parser 4.0 removes `parse_legacy` (1 file)

Needs a decision: major version (2)
- gateway: router 6
- payments: router 6

▸ Patch updates, safe to apply (4)
▸ Already current (4)
▸ Full run log, 212 lines
```

## When to leave it flat

Skip layering and folds when the text fits on one screen, is a lookup reference (such as an option table), is a sequential procedure, or when every item requires action.

## Related skills

When one of these applies and it's in your skill listing, load it without asking.
If it isn't in your listing, tell the user which skill is missing and ask whether to install it from the same collection this skill came from; don't apply it from memory.

- `writing-hygiene-hierarchy-and-grouping`: sorting items into the counted groups that populate layer 3.
- `markdown-hygiene-syntax`: Markdown syntax for `<details>` and `<summary>` folds.
- `markdown-hygiene-terminal-rendering`: terminal presentation where nothing folds.
