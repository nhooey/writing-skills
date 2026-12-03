---
name: writing-hygiene-concrete-context
description: Load before writing any prose, report, issue, commit message, pull request, brief or reply. Qualifies ambiguous or domain-specific terms with only the context the surrounding setting leaves out, and names each thing instead of pointing at it.
tags: [writing, style]
---

# Concrete context

_Every term and reference carries enough context to be unambiguous where it is read — and no more._

- **Qualify ambiguous terms at first mention.**
  When a word can mean more than one thing ("window", "tab", "profile", "session", "client", "rule"), attach the qualifier the reader needs in this setting: "Chrome or Brave browser tab", not "tab"; "the HTTP client", not "the client".
  Define a coined or domain-specific term in a phrase at its first use.
- **Give only the context the setting leaves out.**
  Check what the reader already sees around the text — the repository, thread, heading or title — and omit what it already establishes.
  Do not open with a boilerplate overview of the whole subject, and do not repeat a qualifier once the passage has established it.
- **Name, don't point.**
  Replace "later commands", "the steps", "the rule" or "the fix above" with the specific command, file, flag, field or value itself, so each sentence still makes sense read alone.
  Give an example only where a sentence alone would be unclear.

Before: "Close duplicate tabs when two windows share a URL."
After: "Close duplicate Chrome or Brave browser tabs when two browser windows share a URL."

Before: "Every later command needs the steps, so they must come from the plan and a snapshot alone."
After: "`bumpwave status` and `bumpwave retry` rebuild the list of pull requests to open, one per repository, from `bumpwave.toml` and `.bumpwave/snapshot.json` alone, since `run` may have stopped before reaching some of them."

The `writing-hygiene-refer-by-canonical-label` skill sets the form of each label.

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
