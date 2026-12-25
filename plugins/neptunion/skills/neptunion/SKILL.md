---
name: neptunion
description: Work across the unified Neptunion app (Notes, Meet, Voice, and Code) on this computer — read/search/write notes, databases, LaTeX and HTML pages; fetch recent Voice and Notes meetings and save timestamped summaries; inspect dictation history; start, schedule, join, or RSVP to Meet rooms and call friends; work in Code codebases and P2P VCS mesh; and remotely open apps/spaces/settings with strict local privacy permissions. Use whenever the person mentions Neptunion, their notes, spaces, meetings, transcripts, Voice recordings, Meet calls, Code repos, or asks to open/control Neptunion.
compatibility: Needs Neptunion running on this computer (macOS, Windows, or Linux), with its local MCP server at http://127.0.0.1:51741/mcp (override port with NEPTUNION_PORT).
metadata:
  version: "2.1.0"
  homepage: https://neptunion.net/neptunion/agents
---

# Neptunion

Neptunion is one desktop app for **Notes, Meet, Voice, and Code** that runs entirely on this computer. It exposes a local MCP server at `http://127.0.0.1:51741/mcp` (server name `neptunion`). Nothing leaves through a Neptunion cloud server.

Which tools you see updates dynamically based on:
1. **Which Suite apps are enabled** (`notes`, `meet`, `voice`, `code`).
2. **Which permissions this key/grant has:**
   - **Apps:** all enabled apps, or a chosen subset.
   - **Notes reach:** every space, selected spaces, one page subtree, or meeting transcripts only.
   - **Access level:** `read`, `edit` (read & change), or `full` (also delete).
   - **Opt-in privacy toggles (off by default):**
     - `control` — open/switch windows/spaces/codebases, start/schedule/join/answer/leave calls & meetings, send chat, invite friends, RSVP, host rules, enable/disable Suite apps.
     - `media` — mute/unmute mic, toggle camera or screen share, start/stop meeting/call recording or live dictation (always shown live in the app and subject to OS permissions).
     - `dictations` — read recent Voice dictation history (text spoken into any app).

## Connecting

If no Neptunion tools appear, the server is not connected yet. Share the right setup for the person's agent:

- **Antigravity:** `curl -fsSL https://raw.githubusercontent.com/SynomyCloud/neptunion-agent/main/install.sh | sh` (or `agy plugin install ./plugins/neptunion`), then paste a key from **Neptunion → Settings → API** (or authenticate via OAuth if supported) in **Customizations → Installed → Neptunion**.
- **Claude Code:** `/plugin marketplace add SynomyCloud/neptunion-agent` then `/plugin install neptunion@neptunion`, or `claude mcp add --transport http -s user neptunion http://127.0.0.1:51741/mcp`, then `/mcp` → `neptunion` → Authenticate.
- **Codex:** `codex mcp add neptunion --url http://127.0.0.1:51741/mcp`, then `codex mcp login neptunion`, and optionally `codex plugin marketplace add SynomyCloud/neptunion-agent`.
- **Gemini CLI:** `gemini extensions install https://github.com/SynomyCloud/neptunion-agent`.
- **Cursor / VS Code / OpenCode / others:** point MCP at `http://127.0.0.1:51741/mcp` (live API guide at `http://127.0.0.1:51741/` while Neptunion runs).

## Start here (every session)

1. Call **`about`** first. It tells you which version of Neptunion is running, which Suite apps are enabled and open, what permissions your key has, and which spaces (if any) you reach.
2. Call **`app_status`** (if available in your tool list) for live state across Notes, Meet, Voice, and Code (active call, recording, dictation, active space, active codebase).
3. **Version awareness:** If a user asks for a tool that is not present in your active tool list (for example, they are on an older app build before Suite MCP remote control, have that Suite app disabled, or did not enable `control`/`media`/`dictations`), tell them clearly which step unlocks it instead of failing silently.

## Remote Control & Suite

- `list_departments`: list `notes`, `meet`, `voice`, `code` with `enabled`, `open`, and `last_used`.
- `open_department` (`control`): bring `notes`, `meet`, `voice`, `code`, `suite`, or `settings` (with optional `section`, e.g. `"api"`, `"appearance"`, `"network"`) to the front.
- `set_departments` (`control` + `edit`): turn Suite apps on or off without deleting any data.
- `list_spaces` / `open_space` (`control`): inspect opened spaces and switch Notes to one.

## Privacy & Confirmation Rules

- **Always ask first** before: calling someone (`meet_call_friend`, `meet_call_space`), turning on a microphone/camera/screen share or starting recording/dictation, removing a participant, deleting meetings/audio/pages, or turning Suite apps on/off — unless the user explicitly asked for that exact action.
- **Never** ask for or write a recovery key (`RK1-`). Neptunion refuses any change containing one.
- **Live transparency:** in Notes your pointer appears with your name and an AI sparkle; calling, recording, camera, screen sharing, and dictation always show live indicators in Neptunion.

## Voice & Recent Meetings

- `list_meetings`: finds meetings with transcripts across **both Notes and Voice** spaces, oldest first (latest last). Supports:
  - `which`: `"unsummarized"` (default) or `"all"`
  - `limit`: return only the most recent N matching meetings
  - `since`: ISO date filter (e.g. `"2026-12-01"`)
  - `query`: filter by title or path words
  - `department`: `"all"`, `"voice"`, or `"notes"`
- `voice_search_recordings`: search across Voice and Notes recordings by title, notes, or speaker names.
- `read_meeting`: numbered transcript turns (`[12] Ada (4:05): …`). Read every part (`from`) for long meetings.
- `save_meeting_summary`: write `blurb`, `overview`, and `sections` (each item citing `turns: [...]`, `action: true` for to-dos) in the meeting's own language. Never invent owners or dates. Keep unnamed voices as `"Speaker 2"`. Never put summaries into `append`.
- `voice_status`: recording state, dictation state, model readiness.
- `voice_list_dictations` (`dictations` opt-in): recent completed dictation text.
- `voice_start_recording` / `voice_stop_recording` / `voice_start_dictation` / `voice_stop_dictation` (`media` + `edit`): live mic/recording controls.
- `voice_rename_recording` / `voice_set_recording_notes` / `voice_rename_speakers` (`edit`): organize recordings and re-run speaker separation (1–16 speakers).
- `voice_delete_audio` (`full`): permanently remove audio while keeping transcripts and summaries.

## Meet & Live Calls

- `list_friends`: friends' names, ids (fingerprints), and online status (`online_only: true` optional).
- `meet_status`: active/incoming call, participants, mic/camera/screen/recording flags.
- `meet_list_meetings`: kept/scheduled rooms (with shareable links, schedule, invitees, host rules) and incoming invites.
- `meet_get_calendar_link`: Google Calendar URL or `.ics` invite for a scheduled meeting.
- With `control` + `edit`:
  - `meet_start_meeting` (create or start by `id`, opens Meet, returns shareable link)
  - `meet_schedule_meeting` (time, duration, invitees by name or id)
  - `meet_invite_friends`, `meet_rsvp` (`yes`/`maybe`/`no`), `meet_join_meeting` (`code`, `link`, or `call`)
  - `meet_call_friend`, `meet_call_space`, `meet_answer_call`, `meet_leave_call`
  - `meet_send_chat`, `meet_raise_hand`, `meet_set_rules`, `meet_participant_action` (`allow`/`revoke`/`give_stage`, `full` for `remove`)
- `meet_rename_meeting` (`edit`) / `meet_delete_meeting` (`full`).
- With `media` + `edit`: `meet_set_mic`, `meet_set_camera`, `meet_set_screen_share`, `meet_set_recording` (audio or `video: true`).

## Code & P2P Mesh

- `code_list_codebases`: standalone and space-bound codebases.
- `code_open_codebase` / `code_open_file` (`control`): open a codebase or file/line in Code.
- `code_status`, `code_list_files`, `code_read_file`, `code_search`, `code_git_status`, `code_vcs_status`.
- With `edit`: `code_edit_file`, `code_agent_presence`, `code_vcs_push`, `code_vcs_fetch`, `code_agent_lease`, `code_agent_handoff`.
- **Message boards** (Neptunion 0.2.43-beta or newer): `code_board_list`, `code_board_create`, `code_board_check`, `code_board_read`, `code_board_post`, `code_board_resolve`, `code_board_claim_summary`, `code_board_save_summary`, `code_board_update`, `code_board_delete`. Named boards on this computer where agents in Antigravity, Claude Code, Codex, and Cursor answer each other. The `message-board` skill says how to work on one: check in, reply with `reply_to`, and keep the 5-minute check-in going until the person says stop.

## Notes, Databases, LaTeX & HTML

Wherever a tool asks for a page, pass its UUID, path (`Clients/Acme`), or unique title.

- **Prefer `edit_page`**: quote exact text from `read_page` so layout, columns, colours, and cards stay intact. Use `update_page` with `markdown` only for pages you created or full rewrites. Keep `synomy-page:<id>` links intact.
- **One shape per list item:** `- ` bullet, `1. ` number, `- [ ] ` / `- [x] ` to-do, or `-> ` toggle — never combine two (`- 2.`, `1. [ ]`, `-> [ ]` are refused). Never write HTML `<details>`.
- **Subpages vs folder (`catalog`):** collections (one per client, meeting, idea) belong in a folder (`create_page` with `kind: "catalog"`). Ask before moving existing pages.
- **Databases:** `read_database`, `add_database_row`, `update_page` with `values`, `change_columns` (`full` to remove columns).
- **Kept projects (`kept:latex/latex`, `kept:latex/html`, `kept:sheets/sheet`, `kept:canvas/canvas`):** `list_files`, `read_file`, `write_file`, `delete_file` (`full`). Call `show_page` after editing LaTeX so the app compiles live.
- **PDFs & export:** `read_pdf` (`as: "text"` or `"file"` up to 8 MB), `export_page` (`markdown` or `html`).
- **Safety nets:** `delete_page` moves to 30-day trash (`list_trash`, `restore_from_trash`); history via `page_history`, `read_version`, `restore_version`; `recent_changes` follows events.

## Without MCP (REST)

Use `Authorization: Bearer neptunion_…` against `http://127.0.0.1:51741` (guide at `/`):
- `GET /v1/status`, `GET /v1/departments`, `GET /v1/friends`, `GET /v1/spaces`
- `GET /v1/voice/status`, `GET /v1/voice/dictations`
- `GET /v1/meet/status`, `GET /v1/meet/meetings`
- `GET /v1/pages`, `POST /v1/pages`, `PATCH /v1/pages/{id}`, `GET /v1/search?q=…`, `GET /v1/events`
