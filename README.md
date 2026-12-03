# writing-skills

Agent skills for what to say and how to structure it, for any author, in any format, packaged as a Nix flake.

Most writing that is hard to read is not wrong; it is shaped wrong: an enumeration buried in a run-on sentence, a long document with no outline, a comparison the reader has to line up in their head, or a reference that sends them off to look up `#206`.
Each skill here names one of those concerns, when it applies, and how to structure it cleanly.

These skills cover the reasoning and apply to any format.
The syntax of a given format, such as Markdown list indents, heading levels, table pipes, and escaping, lives in separate format skills such as `markdown-hygiene-syntax`.

Each skill is a self-contained directory under [`skills/`](skills/) with a `SKILL.md` that an agent loads on demand.
Skills are built by [`agent-skill-flake`](https://github.com/nhooey/agent-skill-flake).

## Skills

| Skill                                                                                                  | What it does                                                                                                                                               |
| ------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [`writing-hygiene-information-shape`](skills/writing-hygiene-information-shape/SKILL.md)               | Pick the right shape (prose, list, table, Mermaid diagram, or callout) and structure lists and comparison tables for scanning.                             |
| [`writing-hygiene-hierarchy-and-grouping`](skills/writing-hygiene-hierarchy-and-grouping/SKILL.md)     | Build a shallow heading outline, group long runs by reader task with counts summing to a total, and mark statuses consistently.                            |
| [`writing-hygiene-progressive-disclosure`](skills/writing-hygiene-progressive-disclosure/SKILL.md)     | Order long documents into four depth layers (summary with totals and scope, actions, groups, detail) and fold or defer routine detail by medium.           |
| [`writing-hygiene-concrete-context`](skills/writing-hygiene-concrete-context/SKILL.md)                 | Qualify ambiguous terms with only the context the setting leaves out, keep one term per concept, and pair abstract rules with concrete specifics.          |
| [`writing-hygiene-declarative-statements`](skills/writing-hygiene-declarative-statements/SKILL.md)     | Classify each artifact as a snapshot or a delta, state outcomes and before-to-after changes declaratively, and cut narration and filler.                   |
| [`writing-hygiene-refer-by-canonical-label`](skills/writing-hygiene-refer-by-canonical-label/SKILL.md) | Refer to each file, document, person, event, list item, or code spot by one canonical readable label with machine IDs in parentheses and pinned SHA links. |

## Install

```bash
# Preview what installing every skill would change, without writing anything
nix run github:nhooey/writing-skills#preview

# Install all skills into the agent's skill directory
nix run github:nhooey/writing-skills#install
```

Package outputs:

- `agent-skills-nhooey-writing-all` — the aggregate of every skill (also `default`)
- `agent-skill-nhooey-writing-hygiene-concrete-context`
- `agent-skill-nhooey-writing-hygiene-declarative-statements`
- `agent-skill-nhooey-writing-hygiene-hierarchy-and-grouping`
- `agent-skill-nhooey-writing-hygiene-information-shape`
- `agent-skill-nhooey-writing-hygiene-progressive-disclosure`
- `agent-skill-nhooey-writing-hygiene-refer-by-canonical-label`

## Development

```bash
nix develop            # enter the dev shell; run `menu` to list commands
fmt                    # nixfmt over *.nix, prettier over *.md / *.yaml
check                  # nix flake check: formatting and agent-skill-flake's skill checks
```

Skill structure (frontmatter, `name`, `description`, `skillName`, and relative links) is held by agent-skill-flake's `skill-layout` and `skill-description` checks, which read their settings from [`skill-checks.toml`](skill-checks.toml).
To run them from a checkout of agent-skill-flake rather than the version `flake.lock` pins:

```bash
nix flake check --override-input agent-skill-flake path:<agent-skill-flake checkout> --no-write-lock-file
```
