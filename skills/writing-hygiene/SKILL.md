---
name: writing-hygiene
description: Load before writing or editing docs, reports, issues, PRs, plan nodes, commits, comments, or replies.
tags: [writing, style, structure]
---

# Writing hygiene

_State what is true or what changed, pick the shape that matches the data, and label everything unambiguously._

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
