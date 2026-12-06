# Claude Code preferences injection

In Claude Code, load user and project preference overrides with shell command substitution:

!`cat "${CLAUDE_SKILL_DIR}/../writing-hygiene.preferences.md" "${CLAUDE_PROJECT_DIR}/.agents/skills/writing-hygiene.preferences.md" 2>/dev/null || true`

A project's preferences file overrides the user's, and the user's overrides this skill's defaults.
