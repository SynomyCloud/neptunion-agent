# Neptunion for your agent

Your Neptunion notes, for the AI agent you already use: it can read, search and write your pages,
fill your databases, write LaTeX and HTML pages, and summarise your meetings, in the
Neptunion app on your own computer. Nothing goes to a server: the agent talks to the app at
`http://127.0.0.1:51741`, and only while it runs.

The first time the agent uses Neptunion, your browser opens at a page the app serves. You choose
how far it reaches (every space, the spaces you tick, one page and what is inside it, or meeting
transcripts) and what it may do (read; read and change; also delete), and press Allow. You can take it back
in Neptunion's **Settings → API** at any time. While it works, you see it: its pointer moves in
your window to what it reads and changes, with its name and a sparkle that says it is an AI.

**Meetings.** Neptunion writes a meeting out and leaves its summary to your agent. Let them pile
up, then ask once: "summarise my meetings" (in Claude Code, `/neptunion:summarize-meetings`). It
finds every meeting without a summary, in every space, and writes one into each.

The step-by-step guide for every agent is the app's own page: **http://127.0.0.1:51741/** while
Neptunion runs, or Settings → API → Steps for every agent.

## The quickest way

**Claude Code**

```
/plugin marketplace add SynomyCloud/neptunion-agent
/plugin install neptunion@neptunion
```

or, without the skill: `claude mcp add --transport http -s user neptunion http://127.0.0.1:51741/mcp`.
Then `/mcp` → neptunion → Authenticate.

**Codex**

```
codex mcp add neptunion --url http://127.0.0.1:51741/mcp
codex mcp login neptunion
```

and, for the skill, `codex plugin marketplace add SynomyCloud/neptunion-agent`.

**Everything on this computer at once** (Claude Code, Codex, and the skill for the agents that
read `~/.agents/skills`):

```
curl -fsSL https://raw.githubusercontent.com/SynomyCloud/neptunion-agent/main/install.sh | sh
```

## What is here

| Path | What it is |
|---|---|
| `plugins/neptunion/` | The plugin: the server (`.mcp.json`) and the skill, for Claude Code (`.claude-plugin/`) and Codex (`.codex-plugin/`) |
| `plugins/neptunion/commands/summarize-meetings.md` | Claude Code's `/neptunion:summarize-meetings` |
| `plugins/neptunion/skills/neptunion/SKILL.md` | The skill: how Neptunion's pages work and how to change them well. An [Agent Skills](https://agentskills.io) folder: copy it to `~/.agents/skills/` for Codex, Cursor, VS Code, OpenCode and Antigravity |
| `.claude-plugin/marketplace.json` | This repository as a Claude Code marketplace |
| `.agents/plugins/marketplace.json` | This repository as a Codex marketplace |
| `gemini-extension.json` | A Gemini CLI extension: `gemini extensions install https://github.com/SynomyCloud/neptunion-agent` |
| `install.sh` | Adds the server to the agents it finds and puts the skill in place |

If you chose another port in Neptunion's settings, set `NEPTUNION_PORT` before starting your agent
(the plugin's server address reads it) or before running `install.sh`.
