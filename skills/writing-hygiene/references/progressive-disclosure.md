# Progressive disclosure

_Order long documents in four layers so a reader can stop after any layer and hold a true, complete picture at that depth._

## The four layers

1. **Summary, totals, and scope:** the result in a sentence or two, with counts accounting for every item and explicit coverage limits, skipped items, or unverified assumptions (`"Verified 12/15 repositories; 3 skipped (offline)."`).
2. **What needs action:** every item the reader must act on or decide, by name and in full; omit when nothing needs action and say so in layer 1.
3. **Groups:** each group's heading and count, keeping short or important groups open.
4. **Detail:** supporting evidence, uneventful items behind a count, and raw output.

Cutting the document below any layer must leave a self-contained, accurate picture.
Nothing in a lower layer may contradict a higher one; any fact that changes what the summary means is a caveat and belongs in layer 1.

## Folding and medium adaptation

Fold whole groups or whole blocks from the bottom (uneventful majorities and raw logs first), never mid-sentence or mid-list.

- **Never fold:** an action, a failure, or a caveat.
- **Descriptive fold labels:** name what the fold holds and how much (`Already current (4)`, `Full run log, 212 lines`), reusing the summary's status markers.

| Medium                                                 | Handling for layer 4 (detail)                                                                   |
| ------------------------------------------------------ | ----------------------------------------------------------------------------------------------- |
| Folding medium (GitHub issues, PRs, comments)          | Collapse inside `<details><summary>…</summary>` blocks.                                         |
| Interactive terminal reply (no folds)                  | Show layers 1–3, then name what was omitted, its count, and the file or command that prints it. |
| Static non-folding document (raw files, commit bodies) | Place detail in a closing section or a linked file.                                             |

Skip layering and folds when the text fits on one screen, is a lookup reference, is a sequential procedure, or when every item requires action.
