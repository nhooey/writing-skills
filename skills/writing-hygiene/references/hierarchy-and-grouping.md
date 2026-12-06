# Hierarchy and grouping

_Give multi-topic documents a shallow heading outline, and group long runs of like items by the attribute that decides what the reader does with each._

## Heading outlines

Give any document longer than a screen and covering more than one topic a heading tree that reads as its table of contents.
Keep short single-topic notes, commit bodies, linear arguments, and one-sentence sections flat.

- **Containment levels, cap at 2–3:** one `#` title, no skipped levels (`##` → `###`, never `##` → `####`), and flatten or split past three levels.
- **Real headings only:** promote standalone bold pseudo-headings to real headings so they join the outline and get anchors, and cut empty template headings (`Overview`, `Details`, `Notes`).
- **Scannable labels:** front-load the keyword (`Authentication`, not `How we handle authentication`), keep sibling headings parallel, and omit trailing periods.

## Grouping key precedence

When a list runs past a screen, group by the reader's task:

| Reader task      | Primary grouping key                            | Secondary order inside group |
| ---------------- | ----------------------------------------------- | ---------------------------- |
| Triage or action | Outcome, risk, or next action                   | Severity, then name          |
| Delegation       | Owner                                           | Status or urgency, then name |
| Execution        | Keep flat in sequence (phase or step)           | —                            |
| Lookup           | Keep flat, sorted alphabetically or by category | —                            |

Reject keys the reader does nothing different across (run order, alphabet outside lookup, source tool/file, or one value per item).
Aim for 2–7 groups, ordered by importance (needs action first, needs nothing last); name leftover groups specifically (`Not checked (2)`), never `Other` or `Misc`.

- **2D cross-cutting groups:** pivot to a table (one axis as rows, the other as columns) or group by the primary key and mark the secondary attribute with a leading status marker on each item.
- **Leave flat when:** the list is a handful of items (order by importance), a sequence, a multi-property comparison (use a table), or a lookup list.

## Group headings, counts, and markers

- **Value plus count:** head each group with the reader's term and its count in parentheses (`Failed (3)`), adding the action when the value alone is unclear (`Needs a decision: major version (2)`).
- **Counts sum to the total:** state the total above the groups, and report empty expected groups in the total line (`none failed`) rather than as an empty heading.
- **Semantic margin markers:** assign one emoji per value of one attribute (status, risk, or group), lead the line so markers form a margin column, keep the text label beside every marker, add a legend when markers exceed four kinds or appear away from their names, and cut decorative emoji.
