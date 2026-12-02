---
name: writing-hygiene-concrete-context
description: Load before writing a commit message, PR body, GitHub issue, report, message to another project, subagent brief or reply. Opens with the context a reader new to the project needs, before any mechanism, and names each thing instead of pointing at it.
tags: [writing, style]
---

# Concrete context

_The writer knows the project; the reader often doesn't. Open with the context they need, then name everything._

- **Context first.** Before any mechanism, say in a sentence or two what the project does and which part of it the text concerns. A reader who has never seen the repository can say after the first paragraph what the thing is and what changed.
- **Name, don't point.** Replace "later commands", "the steps", "the rule", "the fix above" with the command, file, flag, field or value itself, and define a term the project coined at its first use. Each sentence still makes sense read alone. Give an example only where a sentence alone would be unclear.

Before: "Every later command needs the steps, so they must come from the plan and a snapshot alone."
After: "`bumpwave status` and `bumpwave retry` rebuild the list of pull requests to open, one per repository, from `bumpwave.toml` and `.bumpwave/snapshot.json` alone, since `run` may have stopped before reaching some of them."

`writing-hygiene-refer-by-canonical-label` sets the form of each label.

## Your preferences

!`cat "$(dirname "${CLAUDE_SKILL_DIR}")/writing-hygiene-concrete-context.preferences.md" "${CLAUDE_PROJECT_DIR}/.agents/skills/writing-hygiene-concrete-context.preferences.md" 2>/dev/null || true`

If your agent doesn't run the line above, read these files yourself if they
exist: `writing-hygiene-concrete-context.preferences.md` next to this skill's folder, then
`.agents/skills/writing-hygiene-concrete-context.preferences.md` in the project. A project's
file overrides the user's, and the user's overrides this skill's defaults.

## Related skills

When one of these applies and it's in your skill listing, load it
without asking. If it isn't in your listing, tell the user which skill is
missing and ask whether to install it from the same collection this skill
came from; don't apply it from memory.

- `writing-hygiene-refer-by-canonical-label`: the form of each label once a thing is named.
- `writing-hygiene-progressive-disclosure`: the context goes in the first layer, with the summary.
- `git-hygiene-commit-message-format`: the rest of a commit message's rules.
- `coding-agent-skill-references`: the preferences files this skill reads.
