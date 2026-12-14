---
name: writing-hygiene
description: Load when structuring reports, plans, or docs (lists, tables, headings, deltas); not for Markdown syntax or git commits.
tags: [writing, style, structure]
---

# Writing hygiene

_State what is true or what changed, pick the shape that matches the data, and label everything unambiguously._

## Core invariants

- **3+ parallel items → list:** convert inline runs of three or more parallel items into a flat or nested list regardless of separator (commas, semicolons, slashes, `·`, or `<br/>`), including in code that emits Markdown or CLI summaries.
- **2+ compared items → table:** use a table when comparing two or more items across shared properties (items as rows, linked canonical name in column 1, differing columns only, uniform properties pulled below, `—` or `N/A` for absent cells).
- **Diagrams and callouts:** use Mermaid for branching flows or state machines in Mermaid-capable media (indented list in terminals), and reserve callouts for genuine hazards or breaking caveats.
- **Snapshots vs. deltas:** write docs, comments, `SKILL.md` files, and plan end states as timeless snapshots (no `currently`, `now`, `new`, `no longer`, `existing`, `latest`, or date markers); write commits, PRs, and replies as deltas without narration (`I`, `we`, `this commit`, `today`).
- **Declarative `before → after`:** write changed values as `key: old → new`, additions as `→ new`, removals as `old →`, and outcomes as checkable present-tense postconditions describing behavior rather than textual edits.
- **Progressive disclosure:** order long documents in four self-contained layers—summary with totals and coverage limits, actions needed, counted groups, and detail—never folding an action, failure, or caveat.
- **Shallow hierarchy and task-based grouping:** cap heading outlines at 2–3 levels with no skipped levels or bold pseudo-headings; group long lists by the reader's task into 2–7 counted groups (`Value (N)`) summing to the total, never `Other` or `Misc`.
- **Concrete context:** qualify ambiguous terms at first mention, reuse one exact term per concept, omit already-established context, and name specific files, commands, flags, and values.
- **Canonical labels and links:** refer to documents, headings, PRs, issues, and people by exact visible title verbatim with machine IDs in parentheses after (except `#N` or short SHA first for GitHub items), link anything with an address, and pin code permalinks to full commit SHAs.

## Topic references

Load only the reference files that apply to the text being written or edited:

| Topic                  | Load when                                                                                      | Reference                                                                          |
| ---------------------- | ---------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------- |
| Information shape      | Picking between prose, lists, tables, Mermaid diagrams, and callouts                           | [`references/information-shape.md`](references/information-shape.md)               |
| Hierarchy and grouping | Building heading outlines, counted groups, or semantic status markers                          | [`references/hierarchy-and-grouping.md`](references/hierarchy-and-grouping.md)     |
| Progressive disclosure | Ordering reports, audits, PRs, plan nodes, or replies longer than a screen                     | [`references/progressive-disclosure.md`](references/progressive-disclosure.md)     |
| Concrete context       | Qualifying ambiguous terms, keeping one term per concept, naming specifics                     | [`references/concrete-context.md`](references/concrete-context.md)                 |
| Declarative statements | Classifying snapshots vs. deltas, writing `before → after`, cutting narration/time-bound words | [`references/declarative-statements.md`](references/declarative-statements.md)     |
| Canonical labels       | Referencing files, docs, people, events, list items, or pinned code permalinks                 | [`references/refer-by-canonical-label.md`](references/refer-by-canonical-label.md) |

## Optional files

- **Claude Code preferences injection:** [`harness/claude-code.md`](harness/claude-code.md) — for other agents, read `writing-hygiene.preferences.md` next to this skill's folder, then `.agents/skills/writing-hygiene.preferences.md` in the project (project overrides user; user overrides defaults).
- **Worked examples:** [`model-tiers/standard.md`](model-tiers/standard.md) — concrete before/after samples for each topic.

## Related skills

When one of these applies and it is in your skill listing, load it without asking.
If it is missing from your listing, tell the user and ask whether to install it rather than applying it from memory.

- `markdown-hygiene`: Markdown syntax (ATX headings, lists, tables, `<details>` folds, Mermaid diagrams, GitHub callouts) and terminal rendering (boxed tables, emoji width checks, terminal fallbacks).
- `github-pull-requests`: exact formats for GitHub issues, pull requests, commits, and branches.
- `git-hygiene-and-workflows`: commit message structure, length limits, cutting diff paraphrases, and keeping tracked files as current state while history lives in commit messages.
- `design-hygiene`: one-item-per-line layout in code and config.
- `coding-agent-workflows`: preferences file loading rules.
