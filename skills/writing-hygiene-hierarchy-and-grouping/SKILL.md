---
name: writing-hygiene-hierarchy-and-grouping
description: Load before writing or editing plan nodes, reports, pull request bodies, READMEs, design docs, or replies that span multiple topics or list more items than fit on a screen. Builds a shallow heading outline, groups long runs by what the reader acts on with counts summing to a total, and marks statuses consistently without decoration.
tags: [writing, structure]
---

# Hierarchy and grouping

_Give multi-topic documents a shallow heading outline, and group long runs of like items by the attribute that decides what the reader does with each._

## Heading outlines

Give any document longer than a screen and covering more than one topic a heading tree that reads as its table of contents.
Keep short single-topic notes, commit bodies, linear arguments, and one-sentence sections flat.

- **One title, containment levels:** use one top-level heading for the document's title and assign lower levels by topic containment, not section length.
- **No skipped levels:** move from `##` to `###`, never `##` to `####`.
- **Cap depth at 2–3 levels:** past three heading levels (`#` → `##` → `###`), flatten the hierarchy or split the document.
- **Promote bold pseudo-headings:** turn a standalone bold label introducing a block into a real heading so it joins the outline and gets an anchor.
- **No empty template headings:** cut headings like `Overview`, `Details`, or `Notes` when the content does not naturally divide that way.
- **Scannable labels:** front-load the keyword (`Authentication`, not `How we handle authentication`), keep sibling headings grammatically parallel, and omit trailing periods.

## Grouping key precedence

When a list runs past a screen, group by the attribute that decides what the reader does next, chosen by the reader's task:

| Reader task      | Primary grouping key                            | Secondary order inside group |
| ---------------- | ----------------------------------------------- | ---------------------------- |
| Triage or action | Outcome, risk, or next action                   | Severity, then name          |
| Delegation       | Owner                                           | Status or urgency, then name |
| Execution        | Keep flat in sequence (phase or step)           | —                            |
| Lookup           | Keep flat, sorted alphabetically or by category | —                            |

Reject keys the reader does nothing different across: run order, the alphabet (except for lookup), the tool or file that produced each item, or an attribute with one value per item.
Aim for 2 to 7 groups; merge groups the reader treats alike.

- **Two-dimensional cross-cutting groups:** when two attributes both matter, pivot to a table (one axis as rows, the other as columns) or group by the primary key and mark the secondary attribute with a leading status marker on each item.
- **Order by importance:** put what needs action first and what needs nothing last.
- **Name leftover groups specifically:** label them for what their items share (`Not checked (2)`), never `Other` or `Misc`.
- **Leave flat when:** the list is a handful of items (just order by importance), a sequence, a multi-property comparison (use a table), or a lookup list.

## Group headings, counts, and markers

- **Value plus count:** head each group with the reader's term and its count in parentheses (`Failed (3)`), adding the action when the value alone is unclear (`Needs a decision: major version (2)`).
- **Counts sum to the total:** state the total above the groups so the reader sees the proportions at once.
  State empty expected groups in the total line (`none failed`) rather than as an empty heading.
- **Consistent semantic markers:** assign one emoji per value of one attribute (status, risk, or group) and use it identically everywhere, leading the line so markers form a margin column.
- **Keep the word and cut decoration:** keep the text label beside every marker for search and accessibility, add a legend when markers appear away from their names or exceed four kinds, and remove any emoji that distinguishes no kind.

```text
Open pull requests (7):
- 🔴 checks failing (2)
- 🟡 waiting on review (3)
- 🟢 ready to merge (2)

Yours (4)
- 🔴 Bump the parser to 4.0
- 🟡 Cache the index between runs
- 🟢 Drop the legacy flag

Platform team (3)
- 🔴 Pin the base image
- 🟡 Retry flaky uploads
- 🟢 Rename the config key
```

## Your preferences

!`cat "${CLAUDE_SKILL_DIR}/../writing-hygiene-hierarchy-and-grouping.preferences.md" "${CLAUDE_PROJECT_DIR}/.agents/skills/writing-hygiene-hierarchy-and-grouping.preferences.md" 2>/dev/null || true`

If your agent doesn't run the line above, read `writing-hygiene-hierarchy-and-grouping.preferences.md` next to this skill's folder, then `.agents/skills/writing-hygiene-hierarchy-and-grouping.preferences.md` in the project.
A project's file overrides the user's, and the user's overrides this skill's defaults.

## Related skills

When one of these applies and it's in your skill listing, load it without asking.
If it isn't in your listing, tell the user which skill is missing and ask whether to install it from the same collection this skill came from; don't apply it from memory.

- `markdown-hygiene-syntax`: Markdown syntax for ATX headings, levels, and anchors.
- `markdown-hygiene-terminal-rendering`: checking emoji width before placing markers in terminal output.
- `writing-hygiene-information-shape`: turning inline runs into lists, and pivoting 2D groups into tables.
- `writing-hygiene-progressive-disclosure`: deciding which groups stay open and which fold away or move to the end.
- `coding-agent-skill-references`: the preferences files this skill reads.
