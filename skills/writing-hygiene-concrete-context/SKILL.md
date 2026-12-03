---
name: writing-hygiene-concrete-context
description: Load before writing or editing plan nodes, reports, pull request bodies, READMEs, commit messages, issues, or replies. Qualifies ambiguous terms with only the context the setting leaves out, keeps one term per concept, and pairs abstract rules with concrete specifics.
tags: [writing, style]
---

# Concrete context

_Every term and rule carries enough context to be unambiguous where it is read — and no more._

- **Qualify ambiguous terms at first mention:** attach the qualifier a reader needs when a word has multiple meanings (`"Chrome or Brave browser tab"`, not `"tab"`; `"the HTTP client"`, not `"the client"`).
  Define a coined or domain-specific term in a phrase at its first use.
- **Give only the context the setting leaves out:** check what the surrounding repository, thread, heading, or title already establishes and omit it.
  Skip boilerplate overviews of the whole subject, and do not repeat a qualifier once the passage has established it.
- **One term per concept:** pick one word for each concept and reuse it identically throughout.
  Rotating synonyms (`"task"`, `"job"`, `"work item"`) makes one concept read as three.
- **Concrete before abstract:** name the specific command, file, flag, field, or value instead of generic placeholders (`"later commands"`, `"the steps"`).
  Pair any abstract rule or constraint with one minimal concrete example whenever the rule alone could be read two ways.

```text
Before: Every later command needs the steps, so they must come from the plan and a snapshot alone.
After: `bumpwave status` and `bumpwave retry` rebuild the pull-request queue from `bumpwave.toml` and `.bumpwave/snapshot.json` alone, since `bumpwave run` may stop before opening every pull request.
```

## Your preferences

!`cat "$(dirname "${CLAUDE_SKILL_DIR}")/writing-hygiene-concrete-context.preferences.md" "${CLAUDE_PROJECT_DIR}/.agents/skills/writing-hygiene-concrete-context.preferences.md" 2>/dev/null || true`

If your agent doesn't run the line above, read `writing-hygiene-concrete-context.preferences.md` next to this skill's folder, then `.agents/skills/writing-hygiene-concrete-context.preferences.md` in the project.
A project's file overrides the user's, and the user's overrides this skill's defaults.

## Related skills

When one of these applies and it's in your skill listing, load it without asking.
If it isn't in your listing, tell the user which skill is missing and ask whether to install it from the same collection this skill came from; don't apply it from memory.

- `writing-hygiene-refer-by-canonical-label`: the canonical label and link form once a thing is named.
- `writing-hygiene-progressive-disclosure`: placing context and scope in the first layer alongside the summary.
- `git-hygiene-commit-message-format`: the remaining rules for commit messages.
- `coding-agent-skill-references`: the preferences files this skill reads.
