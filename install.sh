#!/bin/sh
# Gives the AI agents on this computer your Neptunion notes (https://synomy-cloud.web.app/neptunion).
#
# For each agent it finds — Claude Code, Codex — it adds Neptunion's server, and it puts
# the Neptunion skill where agents read skills (~/.claude/skills, ~/.agents/skills). It
# changes nothing else, and asks for nothing: the first time an agent uses Neptunion, your
# browser opens at a page Neptunion serves, and you choose what it may do there.
#
#   curl -fsSL https://raw.githubusercontent.com/SynomyCloud/neptunion-agent/main/install.sh | sh
#
# NEPTUNION_PORT picks another port, when you chose one in Neptunion's Settings → API.
set -eu

PORT="${NEPTUNION_PORT:-51741}"
URL="http://127.0.0.1:${PORT}/mcp"
RAW="https://raw.githubusercontent.com/SynomyCloud/neptunion-agent/main"
HERE="$(cd "$(dirname "$0")" 2>/dev/null && pwd || echo "")"

say() { printf '%s\n' "$*"; }

skill() {
  if [ -n "$HERE" ] && [ -f "$HERE/plugins/neptunion/skills/neptunion/SKILL.md" ]; then
    cat "$HERE/plugins/neptunion/skills/neptunion/SKILL.md"
  else
    curl -fsSL "$RAW/plugins/neptunion/skills/neptunion/SKILL.md"
  fi
}

put_skill() {
  mkdir -p "$1/neptunion"
  skill > "$1/neptunion/SKILL.md"
  say "  the skill: $1/neptunion/SKILL.md"
}

found=0
if command -v claude >/dev/null 2>&1; then
  found=1
  say "Claude Code:"
  if claude mcp get neptunion >/dev/null 2>&1; then
    say "  already has a server called neptunion; left as it is"
  else
    if claude mcp add --transport http --scope user neptunion "$URL" >/dev/null 2>&1; then
      say "  the server: neptunion at $URL"
    else
      say "  could not add the server; run: claude mcp add --transport http -s user neptunion $URL"
    fi
  fi
  put_skill "$HOME/.claude/skills"
  say "  then, in Claude Code: /mcp → neptunion → Authenticate"
fi
if command -v codex >/dev/null 2>&1; then
  found=1
  say "Codex:"
  if codex mcp get neptunion >/dev/null 2>&1; then
    say "  already has a server called neptunion; left as it is"
  else
    if codex mcp add neptunion --url "$URL" >/dev/null 2>&1; then
      say "  the server: neptunion at $URL"
    else
      say "  could not add the server; run: codex mcp add neptunion --url $URL"
    fi
  fi
  say "  then: codex mcp login neptunion"
fi
# Read by Codex, Cursor, VS Code, OpenCode and Antigravity.
say "Other agents:"
put_skill "$HOME/.agents/skills"

if [ "$found" = 0 ]; then
  say ""
  say "No Claude Code or Codex here. For your agent's own steps: http://127.0.0.1:$PORT/ while Neptunion runs"
fi
if ! curl -fsS -o /dev/null "http://127.0.0.1:${PORT}/" 2>/dev/null; then
  say ""
  say "Neptunion is not answering at http://127.0.0.1:${PORT}. Open it before your agent uses it."
fi
