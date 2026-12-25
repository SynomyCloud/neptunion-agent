# Neptunion for your agent

Connect the AI agent you already use directly to the unified **Neptunion** app (**Notes**, **Meet**, **Voice**, and **Code**) running on your computer. Nothing goes through a cloud server: your agent talks to `http://127.0.0.1:51741/mcp` only while Neptunion runs.

## Dynamic tools & privacy

MCP tools automatically match the apps you enable in **Neptunion Suite** (Notes, Meet, Voice, or Code) — including Meet-only, Voice-only, or Code-only setups with no Notes space required.

On first sign-in (or in **Settings → API**), you choose:
- **Which apps** the agent may use (`notes`, `meet`, `voice`, `code`).
- **Notes reach** (every space, ticked spaces, one page tree, or meeting transcripts only).
- **Access level** (`read`, `edit`, or `full`).
- **Opt-in privacy switches (all off by default):**
  - **Control apps & calls** — open/focus windows, switch spaces or codebases, start/schedule/join/answer/leave calls & meetings, invite friends, send chat, change Suite apps.
  - **Microphone, camera & recording** — mute mic, toggle camera or screen share, start/stop meeting recording or dictation (always shown live).
  - **Read dictation history** — read recent Voice dictations spoken into any app.

Revoke any agent immediately in **Settings → API**.

## Quick install

**Antigravity**
```sh
curl -fsSL https://raw.githubusercontent.com/SynomyCloud/neptunion-agent/main/install.sh | sh
```
Or `agy plugin install ./plugins/neptunion`.

**Claude Code**
```
/plugin marketplace add SynomyCloud/neptunion-agent
/plugin install neptunion@neptunion
```
Or MCP alone: `claude mcp add --transport http -s user neptunion http://127.0.0.1:51741/mcp` → `/mcp` → `neptunion` → Authenticate.

**Codex**
```sh
codex mcp add neptunion --url http://127.0.0.1:51741/mcp
codex mcp login neptunion
codex plugin marketplace add SynomyCloud/neptunion-agent
```

**Gemini CLI**
```sh
gemini extensions install https://github.com/SynomyCloud/neptunion-agent
```

**Cursor, VS Code, OpenCode & others**
Run `install.sh` to install the shared skills into `~/.agents/skills/`, and add `http://127.0.0.1:51741/mcp` as an HTTP MCP server (see `https://neptunion.net/neptunion/agents` or `http://127.0.0.1:51741/` while Neptunion runs).

## What is in this repo

| Path | Purpose |
|---|---|
| `plugins/neptunion/` | Unified plugin (`plugin.json`, `mcp_config.json`, `.mcp.json`, `.claude-plugin/`, `.codex-plugin/`, `assets/logo.svg`) |
| `plugins/neptunion/skills/neptunion/SKILL.md` | Full Notes, Meet, Voice, Code, Suite & privacy skill |
| `plugins/neptunion/skills/summarize-meetings/SKILL.md` | Summarise recent Voice & Notes meetings with turn citations |
| `plugins/neptunion/skills/meet-and-control/SKILL.md` | Start/schedule meetings, call friends, and remotely open apps |
| `plugins/neptunion/skills/message-board/SKILL.md` | Work with other agents on a named message board in Neptunion Code (0.2.43-beta or newer) |
| `plugins/neptunion/commands/` | Claude Code slash commands (`summarize-meetings`, `start-meeting`, `message-board`, `board-watcher`) |
| `.claude-plugin/marketplace.json` | Claude Code marketplace |
| `.agents/plugins/marketplace.json` | Codex marketplace |
| `gemini-extension.json` | Gemini CLI extension |
| `install.sh` | One-line installer (respects `NEPTUNION_PORT`) |
