# writing-skills

Agent skills for what to say and how to structure it, for any author, in any format, packaged as a Nix flake.

Most writing that is hard to read is not wrong; it is shaped wrong: an enumeration buried in a run-on sentence, a long document with no outline, a comparison the reader has to line up in their head, or a reference that sends them off to look up `#206`.
Each skill here names one of those concerns, when it applies, and how to structure it cleanly.

These skills cover the reasoning and apply to any format.
The syntax of a given format, such as Markdown list indents, heading levels, table pipes, and escaping, lives in separate format skills such as `markdown-hygiene-syntax`.

Each skill is a self-contained directory under [`skills/`](skills/) with a `SKILL.md` that an agent loads on demand.
Skills are built by [`agent-skills-nix`](https://github.com/nhooey/agent-skills-nix).

## Skills

| Skill                                                | What it does                                                                                                                                                                   |
| ---------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| [`writing-hygiene`](skills/writing-hygiene/SKILL.md) | Router skill covering structure, shape, hierarchy, progressive disclosure, concrete context, declarative state, and canonical labels via topic references under `references/`. |

Topic references under [`skills/writing-hygiene/references/`](skills/writing-hygiene/references/):

| Reference                                                                                      | What it covers                                                                                                                                             |
| ---------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [`information-shape.md`](skills/writing-hygiene/references/information-shape.md)               | Pick the right shape (prose, list, table, Mermaid diagram, or callout) and structure lists and comparison tables for scanning.                             |
| [`hierarchy-and-grouping.md`](skills/writing-hygiene/references/hierarchy-and-grouping.md)     | Build a shallow heading outline, group long runs by reader task with counts summing to a total, and mark statuses consistently.                            |
| [`progressive-disclosure.md`](skills/writing-hygiene/references/progressive-disclosure.md)     | Order long documents into four depth layers (summary with totals and scope, actions, groups, detail) and fold or defer routine detail by medium.           |
| [`concrete-context.md`](skills/writing-hygiene/references/concrete-context.md)                 | Qualify ambiguous terms with only the context the setting leaves out, keep one term per concept, and pair abstract rules with concrete specifics.          |
| [`declarative-statements.md`](skills/writing-hygiene/references/declarative-statements.md)     | Classify each artifact as a snapshot or a delta, state outcomes and before-to-after changes declaratively, and cut narration and filler.                   |
| [`refer-by-canonical-label.md`](skills/writing-hygiene/references/refer-by-canonical-label.md) | Refer to each file, document, person, event, list item, or code spot by one canonical readable label with machine IDs in parentheses and pinned SHA links. |

Optional companion files:

- [`skills/writing-hygiene/harness/claude-code.md`](skills/writing-hygiene/harness/claude-code.md): Claude Code `!cat` preferences injection.
- [`skills/writing-hygiene/model-tiers/standard.md`](skills/writing-hygiene/model-tiers/standard.md): worked before/after examples for each topic.

## Install

```bash
# Preview what installing every skill would change, without writing anything
nix run github:nhooey/writing-skills#preview

# Install all skills into the agent's skill directory
nix run github:nhooey/writing-skills#install
```

Package outputs:

- `agent-skills-nhooey-writing-all` — the aggregate of every skill (also `default`)
- `agent-skill-nhooey-writing-hygiene`

## Development

```bash
nix flake check        # build skill packages, check formatting, and run skill checks
nix fmt                # format *.nix with nixfmt
nix flake update       # update flake.lock inputs
nix develop            # enter the dev shell (nixfmt on PATH)
```

Skill structure (frontmatter, `name`, `description`, and relative links) is held by `agent-skills-nix`'s `skill-layout`, `skill-description`, and `skill-lint` checks alongside the mechanical checks (`skill-shipped-links`, `skill-budget`, `skill-scripts`, `skill-public-leak`), reading repository settings from [`skill-checks.toml`](skill-checks.toml).
To run them from a checkout of `agent-skills-nix` rather than the version `flake.lock` pins:

```bash
nix flake check --override-input agent-skills-nix path:<agent-skills-nix checkout> --no-write-lock-file
```
