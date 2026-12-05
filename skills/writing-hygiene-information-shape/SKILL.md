---
name: writing-hygiene-information-shape
description: Load before writing or editing plan nodes, reports, pull request bodies, READMEs, issues, replies, or code that prints them. Picks the right shape for the content — prose, list, table, Mermaid diagram, or callout — converts inline runs of three or more parallel items into lists with scannable bold lead-ins, and structures comparisons as row-per-item tables with only differing columns.
tags: [writing, structure]
---

# Information shape

_Match the shape of the writing to the structure of the data: prose for connected thought, lists for parallel items, tables for shared-property comparisons, diagrams for topologies, and callouts for risks._

## Choosing a shape

| Content structure                                                      | Default shape                            | Plain-text or terminal fallback             |
| ---------------------------------------------------------------------- | ---------------------------------------- | ------------------------------------------- |
| Cause, argument, or narrative                                          | Prose                                    | Prose                                       |
| Three or more parallel items or steps                                  | Bulleted or numbered list                | Bulleted or numbered list                   |
| Two or more items across shared properties, or many label → value rows | Table                                    | Boxed table or aligned list                 |
| Graphs, flows, state machines, or sequences                            | Mermaid diagram                          | Indented list or short prose                |
| Risks, warnings, or load-bearing caveats                               | Callout (`> [!WARNING]`, `> [!CAUTION]`) | Bold lead-in (`**Warning:**`) or blockquote |

Do not mirror the prose-heavy shape of a source or reference document when a structured shape fits the data better.
Reshape copied or adapted material on the first pass: convert three-plus inline runs into lists, multi-item comparisons and option matrices into tables, branching graphs into Mermaid diagrams, and hazards into callouts.

## Lists

Convert an inline run of three or more parallel items into a flat or nested list, whatever separates them (commas, semicolons, slashes, `·`, or `<br/>`).
This applies equally to code that prints Markdown reports, CLI summaries, or pull request bodies.

- **Scannable bold lead-ins:** open each multi-part item with a bold label (`- **Label:** detail`) so the reader scans the margin before reading the body.
- **Sub-detail as children:** move parentheticals, qualifiers, or "such as" tails onto a child item rather than burying them mid-line.
- **Parallel grammar:** start every sibling the same way (all noun phrases, all imperative verbs, or all `X: does Y`).
- **Ordered vs. unordered:** use a numbered list when order is sequence or priority, and bullets otherwise.

Leave prose as prose when:

- **Genuine narrative:** clauses carry cause, contrast, or a shared grammatical spine.
- **Only two items:** `"Covers install and uninstall"` reads cleaner inline than as a two-bullet list.
- **Short inline sequence:** `"clone, build, run"` works in one phrase.
- **Single dense line or table cell:** commit subjects, titles, one-row status bars, and Markdown table cells (which use `<br/>`).

## Tables

Use a table when comparing two or more items across shared properties, or for long reference sets of parallel label → value rows (shortcuts, flags, environment variables, glossaries).
Leave a short set (two or three rows), a single item, a sequence, or paragraph-length cells as prose or a list.

- **Items in rows, named first:** put each item in a row with its name in the first column, linked when it has a canonical URL.
  Transpose to items-as-columns only for two or three items compared across six or more properties.
- **Notable, shared, differing columns only:** keep 4–8 load-bearing columns that at least half the items share and whose values actually separate them.
- **Pull uniform properties below the table:** move properties every item shares or lacks into a `"Shared by all: …"` or `"None of these: …"` line under the table.
- **One main table:** avoid splitting one comparison into several small tables unless the dimensions are orthogonal (such as pricing beside features).
- **Explicit cells and clipped values:** fill every cell (`—` or `N/A` when absent), normalize units down each column, and put caveats in notes beneath the table.
- **Reshape existing tables:** transpose column-per-item tables, pull uniform rows out, and merge fragmented tables.

```markdown
| Manager                             | License     | Self-hostable                | Family plan         |
| ----------------------------------- | ----------- | ---------------------------- | ------------------- |
| [Bitwarden](https://bitwarden.com/) | GPL-3.0     | ✅<br/>Official Docker image | ✅<br/>$40/yr for 6 |
| [1Password](https://1password.com/) | Proprietary | ❌                           | ✅<br/>$60/yr for 5 |
| [KeePassXC](https://keepassxc.org/) | GPL-2.0+    | ✅<br/>Local-file database   | ❌<br/>Single-user  |

Shared by all three: Linux, macOS, and Windows desktop apps; TOTP code generation.
```

## Diagrams and callouts

- **Mermaid diagrams:** use a flowchart, sequence, state, or entity diagram where relationships branch, loop, or cross boundaries, in media that render Mermaid (GitHub, docs, plan nodes).
  In plain text or a terminal reply, replace the diagram with an indented list or a short sequence.
- **Callouts:** isolate risks, breaking changes, and caveats in a callout block rather than burying them in a paragraph.
  Reserve callouts for genuine hazards; stacking several on one screen flattens their signal.

## Your preferences

!`cat "${CLAUDE_SKILL_DIR}/../writing-hygiene-information-shape.preferences.md" "${CLAUDE_PROJECT_DIR}/.agents/skills/writing-hygiene-information-shape.preferences.md" 2>/dev/null || true`

If your agent doesn't run the line above, read `writing-hygiene-information-shape.preferences.md` next to this skill's folder, then `.agents/skills/writing-hygiene-information-shape.preferences.md` in the project.
A project's file overrides the user's, and the user's overrides this skill's defaults.

## Related skills

When one of these applies and it's in your skill listing, load it without asking.
If it isn't in your listing, tell the user which skill is missing and ask whether to install it from the same collection this skill came from; don't apply it from memory.

- `markdown-hygiene-syntax`: Markdown syntax for lists, tables, Mermaid diagrams, and GitHub callouts.
- `markdown-hygiene-terminal-rendering`: boxed tables and terminal fallbacks where Mermaid and callouts do not render.
- `writing-hygiene-hierarchy-and-grouping`: grouping long lists or tables by what the reader acts on.
- `writing-hygiene-refer-by-canonical-label`: canonical labels and links for items in lists and first columns.
- `code-hygiene-line-breaks-for-reading`: one-item-per-line layout in code and config.
- `coding-agent-skill-references`: the preferences files this skill reads.
