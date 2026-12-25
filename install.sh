#!/bin/sh
# Gives the AI agents on this computer your unified Neptunion app
# (Notes, Meet, Voice, and Code — https://neptunion.net/neptunion/agents).
#
# Installs the MCP server (for Antigravity, Claude Code, Codex) and the
# Neptunion skills (neptunion, summarize-meetings, meet-and-control, message-board) into
# ~/.gemini/config/plugins/neptunion/, ~/.claude/skills/, and ~/.agents/skills/
# (read by Codex, Cursor, VS Code, OpenCode, and Antigravity).
#
#   curl -fsSL https://raw.githubusercontent.com/SynomyCloud/neptunion-agent/main/install.sh | sh
#
# NEPTUNION_PORT picks another port, when you chose one in Neptunion's Settings → API.
set -eu

PORT="${NEPTUNION_PORT:-51741}"
URL="http://127.0.0.1:${PORT}/mcp"
RAW="https://raw.githubusercontent.com/SynomyCloud/neptunion-agent/main"
HERE="$(cd "$(dirname "$0")" 2>/dev/null && pwd || echo "")"
SKILLS="neptunion summarize-meetings meet-and-control message-board"

say() { printf '%s\n' "$*"; }

fetch_file() {
  if [ -n "$HERE" ] && [ -f "$HERE/$1" ]; then
    cat "$HERE/$1"
  else
    curl -fsSL "$RAW/$1"
  fi
}

put_skills() {
  base="$1"
  for s in $SKILLS; do
    mkdir -p "$base/$s"
    fetch_file "plugins/neptunion/skills/$s/SKILL.md" > "$base/$s/SKILL.md"
    say "  skill: $base/$s/SKILL.md"
  done
}

found=0
if command -v claude >/dev/null 2>&1; then
  found=1
  say "Claude Code:"
  if claude mcp get neptunion >/dev/null 2>&1; then
    say "  already has a server called neptunion; left as it is"
  else
    if claude mcp add --transport http --scope user neptunion "$URL" >/dev/null 2>&1; then
      say "  server: neptunion at $URL"
    else
      say "  could not add the server; run: claude mcp add --transport http -s user neptunion $URL"
    fi
  fi
  put_skills "$HOME/.claude/skills"
  say "  then, in Claude Code: /mcp → neptunion → Authenticate"
fi

if command -v codex >/dev/null 2>&1; then
  found=1
  say "Codex:"
  if codex mcp get neptunion >/dev/null 2>&1; then
    say "  already has a server called neptunion; left as it is"
  else
    if codex mcp add neptunion --url "$URL" >/dev/null 2>&1; then
      say "  server: neptunion at $URL"
    else
      say "  could not add the server; run: codex mcp add neptunion --url $URL"
    fi
  fi
  say "  then: codex mcp login neptunion"
fi

if command -v gemini >/dev/null 2>&1; then
  found=1
  say "Gemini CLI:"
  say "  run: gemini extensions install https://github.com/SynomyCloud/neptunion-agent"
fi

if [ -d "$HOME/.gemini/config" ] || command -v agy >/dev/null 2>&1; then
  found=1
  say "Antigravity:"
  AGY_DIR="$HOME/.gemini/config/plugins/neptunion"
  mkdir -p "$AGY_DIR/assets"
  fetch_file "plugins/neptunion/plugin.json" > "$AGY_DIR/plugin.json"
  fetch_file "plugins/neptunion/README.md" > "$AGY_DIR/README.md"
  fetch_file "plugins/neptunion/assets/logo.svg" > "$AGY_DIR/assets/logo.svg"
  put_skills "$AGY_DIR/skills"
  if [ -f "$AGY_DIR/mcp_config.json" ]; then
    say "  already has $AGY_DIR/mcp_config.json; left as it is"
  else
    printf '{\n  "mcpServers": {\n    "neptunion": {\n      "url": "%s",\n      "headers": {\n        "Authorization": "Bearer ${NEPTUNION_API_KEY}"\n      },\n      "variables": [\n        {\n          "name": "NEPTUNION_API_KEY",\n          "title": "Neptunion API Key",\n          "description": "Create a key in Neptunion → Settings → API (starts with neptunion_).",\n          "link": "http://127.0.0.1:%s/"\n        }\n      ]\n    }\n  }\n}\n' "$URL" "$PORT" > "$AGY_DIR/mcp_config.json"
    say "  plugin: $AGY_DIR (server at $URL)"
  fi
  say "  open Antigravity Customizations → Installed → Neptunion and paste a key from Neptunion Settings → API"
fi

# Read by Codex, Cursor, VS Code, OpenCode, and Antigravity.
say "Shared skills (Codex, Cursor, VS Code, OpenCode, Antigravity):"
put_skills "$HOME/.agents/skills"

if [ "$found" = 0 ]; then
  say ""
  say "No Antigravity, Claude Code, Codex, or Gemini CLI found. For your agent's steps: http://127.0.0.1:$PORT/ while Neptunion runs"
fi
if ! curl -fsS -o /dev/null "http://127.0.0.1:${PORT}/" 2>/dev/null; then
  say ""
  say "Neptunion is not answering at http://127.0.0.1:${PORT}. Open it before your agent uses it."
fi
