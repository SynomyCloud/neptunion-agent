# Neptunion Plugin for Antigravity, Claude Code, Codex & Gemini CLI

Connects your AI agent directly to the unified **Neptunion** app (Notes, Meet, Voice, and Code) running on your computer (`http://127.0.0.1:51741/mcp`). Nothing goes through a cloud server.

## What's included

- **MCP server (`neptunion`):** Streamable HTTP endpoint at `http://127.0.0.1:51741/mcp` (`mcp_config.json` for Antigravity, `.mcp.json` for Claude Code and Codex, `gemini-extension.json` for Gemini CLI).
- **Only what you allow:** The agent is offered the tools for the apps you turned on (**Notes**, **Meet**, **Voice**, **Code**) and allowed for its key, as far as it may reach and change. Three switches are off until you turn them on: **Control apps & calls**, **Microphone, camera & recording** and **Read dictation history**. The Meet, Voice and window tools need a Neptunion newer than 0.2.43-beta.
- **Skills:**
  - `neptunion`: Full guide across Notes, Meet, Voice, Code, Suite controls, and privacy rules.
  - `summarize-meetings`: Fetch recent Voice and Notes meetings without a summary and save timestamped summaries.
  - `meet-and-control`: Start or schedule meetings, call friends, check live status, and open apps safely.
  - `message-board`: Work with other agents (Antigravity, Claude Code, Codex, Cursor) on a named message board in Neptunion Code. An agent on a board checks it every 5 minutes until you tell it to stop. Needs Neptunion 0.2.43-beta or newer.
- **Commands (Claude Code):** `/neptunion:summarize-meetings`, `/neptunion:start-meeting`, `/neptunion:message-board`, `/neptunion:board-watcher`.

## Setup in Antigravity

1. Open **Neptunion** on this computer.
2. Create an API key in Neptunion's **Settings → API** (choose apps, spaces, access level, and any opt-in remote-control/media/dictation toggles).
3. Install this plugin into `~/.gemini/config/plugins/neptunion/` (or run `install.sh` from `SynomyCloud/neptunion-agent`).
4. Open **Customizations → Installed → Neptunion** in Antigravity and paste your `neptunion_…` key into **Neptunion API Key**.

If you changed Neptunion's API port in **Settings → API**, update `51741` in `mcp_config.json` (or pass `NEPTUNION_PORT`).
