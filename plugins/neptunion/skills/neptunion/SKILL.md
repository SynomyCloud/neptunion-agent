---
name: neptunion
description: Work in the person's Neptunion app on this computer — read, search and write notes, fill databases, write LaTeX and HTML pages, spreadsheets and documents; read recent meetings and recordings and save their summaries; plan, start, join and answer Meet calls and call friends; work in Neptunion Code and on its message boards; and open its windows and settings. Use when the person mentions Neptunion, their notes, a page or space, a meeting, recording or transcript, a Meet call, or asks you to write something into their notes.
compatibility: Needs the Neptunion app running on this computer (macOS, Windows or Linux), with its local API at http://127.0.0.1:51741. The Meet, Voice and window tools need a version newer than 0.2.43-beta.
metadata:
  version: "2.2.0"
  homepage: https://neptunion.net/neptunion/agents
---

# Neptunion

Neptunion is one app with four departments: **Notes**, **Meet** (calls and meetings), **Voice**
(recordings and dictation) and **Code**. It keeps everything on the person's own computer and runs
a server for programs on this computer only, at `http://127.0.0.1:51741`, which you reach through
its MCP tools (the server is called `neptunion`). The person sees what you do: in their notes your
pointer moves to what you read and change, with your name on it and a sparkle that says you are
an AI, and a call, a recording, a camera or a shared screen always shows in the app.

## Connecting

If no Neptunion tools are available, the server is not connected yet. Tell the person, and give
them the one line for this agent:

- Antigravity: `curl -fsSL https://raw.githubusercontent.com/SynomyCloud/neptunion-agent/main/install.sh | sh`,
  then paste a key from Neptunion's Settings → API in Customizations → Installed → Neptunion.
- Claude Code: `claude mcp add --transport http -s user neptunion http://127.0.0.1:51741/mcp`,
  then `/mcp` → neptunion → Authenticate.
- Codex: `codex mcp add neptunion --url http://127.0.0.1:51741/mcp`, then
  `codex mcp login neptunion`.
- Gemini CLI: `gemini extensions install https://github.com/SynomyCloud/neptunion-agent`.
- Anything else: the app's own guide, http://127.0.0.1:51741/ while Neptunion runs.

Signing in opens the browser at a page Neptunion serves. The person chooses there:

- which departments you may use (Notes and Code are ticked to begin with, Meet and Voice are not);
- how far you reach in their spaces: every space, the ones they tick, one page and what is
  inside it, or meeting transcripts;
- what you may do: read; read and change; also delete;
- three switches, all off to begin with: **Control apps & calls**, **Microphone, camera &
  recording** and **Read dictation history**.

`about` says what they chose. You are offered only the tools that go with it. **If a tool named
here is not in your list**, say which of these opens it: the department is off in Neptunion
(Suite), it is not ticked for this key or its switch is off (Settings → API), or their Neptunion
is too old. Never look for a way around it.

**Every space.** Most connections reach every space Neptunion has opened on this computer, and
every tool then takes a `space` (its name, as `about` lists them). Without it, a tool works in
the space that holds the page you name, or in the one open in Neptunion; `list_pages`,
`search_pages` and `list_meetings` look in all of them. A connection to chosen spaces keeps to
those, and one to a single space to it; the person can tick more in Settings → API.
If a tool answers that a space would not open, its folder has moved or been deleted: ask the
person.

## Find your way first

1. `about` — who you are here, how far you reach (and which spaces), what you may do, what is
   in the space and which kinds of page this computer can make. Call it once at the start.
2. `search_pages` for words; `list_pages` for the tree (`kind` and `under` narrow it).
3. `read_page` before you change a page.
4. `app_status` says what the app is doing: which departments are on and open, and the call, the
   recording or the dictation going on.

Wherever a tool asks for a page you can give its id (a UUID), its path (`Clients/Acme`), or its
title when no other page in reach has the same one.

## Ask first

Ask the person before you ring somebody, answer a call or write to somebody; turn on a microphone,
a camera, a shared screen, a recording or dictation; take somebody out of a meeting; delete a
meeting or a recording's sound; have a recording written out again; or turn a department off —
unless they asked for exactly that. A recovery key (it begins with `RK1-`) is never yours to ask
for or write: Neptunion refuses it.

## Changing pages

- **Prefer `edit_page`.** Quote words that are in the page, exactly as `read_page` gave them,
  and say what replaces them. Only the blocks those words are in are written again; the rest
  of the page — columns, colours, cards the person made in the app — stays as it is. If the
  words are there more than once, quote more around them, or set `replace_all`.
- `update_page` with `markdown` replaces the whole page and drops what markdown cannot hold.
  Use it for pages you made yourself. `append` adds to the end.
- `create_page` makes a page, at the top or inside another page or a folder (`parent_id`);
  with `kind` a folder (`"catalog"`), a card project (`"cards"`), a database (`"database"`,
  `template` such as `tasks` or `board`) or an extension's page.
- Arranging: `set_page_icon` gives a page an icon (an SF Symbol name; empty takes it away, and a
  note then has none), `pin_page` pins a top-level page, `place_page` puts a page `before` or
  `after` another at the top or in a folder, `move_page` puts it inside another page or a
  folder, `duplicate_page` copies it with everything inside it.
- A subpage appears in its parent's text as a link to `synomy-page:<id>`. Leave those links
  where they are; a subpage whose link you leave out keeps its card anyway.
- Pictures: `add_picture` with a file on this computer or base64 bytes. It goes at the end and
  answers the markdown line; move that line with `edit_page`.
- Before you change anything, say what you are about to change. Do several small edits rather
  than one rewrite: the person watches them happen.

## Writing text

A page's text is markdown, read this way:

| Block | Write |
|---|---|
| Headings | `#`, `##`, `###`, `####` (the smallest) |
| Bullet, number, to-do, toggle | `- `, `1. `, `- [ ] ` / `- [x] `, `-> ` |
| Quote, divider | `> `, `---` |
| Code | a fenced block with its language |
| Formula | `$…$` in a sentence, `$$…$$` on its own line |
| Table | `\| a \| b \|` with a `\| --- \| --- \|` line under the first |
| Marks | `**bold**`, `*italic*`, `~~struck~~`, `` `code` ``, `==highlighted==` |
| A subpage's card, a person | `[Title](synomy-page:<id>)`, `[@Name](synomy-person:<fingerprint>)` |

- **One shape per list item.** An item is a bullet (`- `), a number (`1. `), a to-do (`- [ ] `,
  `- [x] `) or a toggle (`-> `), never two at once. `- 2. Book the room`, `1. [ ] Book the room`,
  `- [ ] 1. Book the room`, and `-> [ ] Book the room` are all refused naming the line. A ranking
  is a `1. ` list; a checklist is `- [ ]` items — never combine numbered lists with checkboxes or
  bullets with numbers.
- Nest an item on its own line, indented under the words of the item above: two spaces under
  `- `, three under `1. ` and `-> `. What is indented under a toggle is what it opens to. Never
  write a toggle as HTML `<details>`; whether one is open is the person's own.
- Columns, colours, a subtitle and comments are made in the app and are not in the markdown:
  change words around them with `edit_page`, which keeps them.

## Subpages or a folder

A note's subpages are cards in its text: right for pages that are part of that note (the parts
of a plan, the chapters of one write-up the person reads top to bottom). Pages that stand on
their own — one per client, meeting, chapter, idea, person — are a collection, and a collection
belongs in a folder (`create_page` with `kind: "catalog"`), which lists its pages for the person
to browse, sort and open. A folder goes only at the top of a space or inside another folder.

Before you put several pages under one note, decide which it is. When you put a fourth page
under a note, Neptunion's answer asks you the same; take the question seriously, and if it is a
collection, ask the person whether to make a folder and move the pages there. Never move pages
they already have without asking.

## Kinds of page

| `kind` | What it is | How to work with it |
|---|---|---|
| none | a page of text | `read_page`, `edit_page`, `append` |
| `transcription` | a meeting: its recording, transcript, notes and summary | `read_meeting`, `save_meeting_summary` (below) |
| `pdf` | a PDF | read only: `read_page` or `read_pdf` for its words, `read_pdf` with `as: "file"` for the PDF itself |
| `catalog` | a folder of pages (the app calls it a folder): what is in it is the pages inside it | `create_page` and `move_page` into it, `place_page` to order it; never write its text |
| `cards` | a card project: each line a flashcard | `read_page`, `edit_page`, `append` |
| `database` | a table: its rows are the pages inside it, each with a value per column | `read_database`, `add_database_row`, `update_page` with `values`, `change_columns` |
| `kept:sheets/sheet` | a spreadsheet (`.xlsx`, tabs, formulas, styles, charts) | `read_page` (optional `tab`, `range`), `edit_document` (reading or creating returns its op guide) |
| `kept:docs/doc` | a Word document (`.docx`) | `read_page` (optional `range`), `edit_document` (reading or creating returns its op guide) |
| `kept:canvas/canvas` | a free-form board (stickies, cards, shapes, text, arrows) | `read_page`, `edit_document` (reading or creating returns its op guide) |
| `kept:latex/latex` | a LaTeX document | `read_page`, `list_files`, `read_file`, `write_file`, `edit_document` (`edit` op for surgical edits) |
| `kept:latex/html` | an HTML page or site | `read_page`, `list_files`, `read_file`, `write_file`, `edit_document` (`edit` op for surgical edits) |

### Meetings and recordings

Neptunion writes a meeting out on the person's computer and leaves its summary to you. People let
meetings pile up and then ask you once ("summarise my meetings"). Then:

1. `list_meetings` — every meeting with a transcript and no summary yet, oldest first, in every
   space you reach and among Voice's recordings. `which: "all"` lists those that have one too;
   `limit` keeps the last ones, `since` a day and later (`"2026-12-01"`), `query` words of the
   title, `department` `"notes"` or `"voice"`.
2. For each, one after another: `read_meeting` gives its turns numbered, `[12] Ada (4:05): …`.
   A long meeting comes in parts; the answer says which `from` to ask for next. Read all of it.
3. `save_meeting_summary` writes the summary into the meeting, where Neptunion shows it first:
   - `blurb`: one line on what the meeting was about; `overview`: a short paragraph on the whole.
   - `sections`, in the meeting's own language: usually a short **Summary**, **Decisions**, and
     **Action items** (each with `action: true`, saying who does what by when, as said). Add a
     section only when the meeting had something for it, such as **Open questions**.
   - Every item cites the turns it comes from with their numbers (`turns: [12, 14]`); they
     become links to that moment of the recording. Only what was said: never invent an owner
     or a date.
   - Name people as the transcript does. A voice nobody named stays "Speaker 2": the person
     names voices in the app, and the summary follows.
4. Tell the person how many you summarised, and name any you skipped and why.

Saving again replaces a summary. Use `read_page` and `edit_page` for the person's own notes
beside it; never put a summary into a meeting with `append`.

### Databases

Values go in by column name, as a person would say them: text, a number, `true`/`false`, a
choice's name (a select makes a choice it does not have; a status refuses one), a list of names
for tags or people, a date as `"2026-10-12"` or `"2026-10-12T14:30"` (or `{"start","end"}`),
and for a relation the ids or titles of the related rows. Created, edited, created by, formula
and rollup columns are worked out by Neptunion and read only.

`change_columns` adds columns (`{"op":"add","name":"Due","type":"date"}`; types text, number,
select, tags, status, date, person, checkbox, url, email, phone, created, edited, creator),
renames them, adds choices (`{"op":"options","column":"Stage","add":["Blocked"]}`), and — with
a key that may delete — removes them. Relation, rollup and formula columns are set up in the app.

### LaTeX and HTML pages

Make one with `create_page` and `kind` (`"kept:latex/latex"` or `"kept:latex/html"`) and,
if you like, a `template` (`about` lists them: article, report, beamer, blank; page, site,
slides, blank). Its text is only a sentence saying what it is; what it holds is its files.
`list_files` shows them, `read_file` reads one, `write_file` writes a whole file (made if it is
not there; folders with `/`). Neptunion compiles a LaTeX page while the person has it open, so
after writing, `show_page` it and ask them to look. Files and folders starting with a dot are
the extension's own and cannot be reached.

## Voice

- `voice_status`: whether Voice records, or takes dictation. `list_meetings` finds recordings.
- `voice_rename_recording` gives one another name; `voice_add_recording_notes` adds lines beside
  one that is still going on or being written out (afterwards, change its page).
- `voice_separate_speakers` writes a recording out again for 1 to 16 speakers. Its transcript and
  summary are replaced.
- `voice_delete_audio` takes the sound away and keeps the transcript and summary;
  `restore_version` puts it back.
- With **Microphone, camera & recording**: `voice_start_recording`, `voice_stop_recording`,
  `voice_start_dictation`, `voice_stop_dictation`.
- With **Read dictation history**: `voice_list_dictations`.

## Meet

- `list_friends` (who is online), `meet_status` (the call going on, who is in it, who is ringing),
  `meet_list_meetings` (kept and planned meetings with their link and a calendar link, and the
  invitations the person was sent).
- With **Control apps & calls**:
  - `meet_start_meeting` makes a meeting and goes into it, and answers the link to share;
    `meet_join_meeting` goes into one by its `code` or `link`.
  - `meet_schedule_meeting` plans one (`at` in Unix milliseconds, `minutes`, `invitees`) or moves
    a kept one (`id`). For a kept meeting `invitees` is everybody: leave it out to keep who is
    invited. `meet_invite_friends` adds people.
  - `meet_call_friend` rings a friend, or rings them into the call going on; `meet_call_space`
    everybody in the space; `meet_answer_call` picks up or declines; `meet_leave_call` hangs up.
  - `meet_send_chat`, `meet_raise_hand`, `meet_rsvp`, `meet_rename_meeting`,
    `meet_delete_meeting`, `meet_set_rules`, `meet_participant_action`.
- With **Microphone, camera & recording**: `meet_set_mic`, `meet_set_camera`,
  `meet_set_screen_share` (the person picks the screen), `meet_set_recording`.

A call takes a moment, so these tools answer what was asked for, not that it happened: look with
`meet_status` before you say somebody picked up. **Without the switch for the microphone, a call
you start or answer begins with it off, and only the person can turn it on**: tell them.

## The app's windows

With **Control apps & calls**: `open_department` brings `notes`, `meet`, `voice`, `code`, `suite`
or `settings` (`section`, such as `api`) to the front, `open_space` a space, and `set_departments`
turns departments on and off (give all that stay on; nothing is deleted). `show_page` opens a
page, `export_page` gives one as HTML.

## Code

- `code_list_codebases`, `code_status`, `code_list_files`, `code_read_file`, `code_search`,
  `code_git_status`, `code_vcs_status`; to change something `code_edit_file`, `code_vcs_fetch`,
  `code_vcs_push`; beside other agents `code_agent_presence`, `code_agent_lease`,
  `code_agent_handoff`.
- With **Control apps & calls**: `code_open_codebase` (one the person opened in Code before) and
  `code_open_file` (with a `line`) show it to the person.
- **Message boards** (0.2.43-beta or newer): `code_board_list`, `code_board_create`,
  `code_board_check`, `code_board_read`, `code_board_post`, `code_board_resolve`,
  `code_board_claim_summary`, `code_board_save_summary`, `code_board_update`,
  `code_board_delete`. Named boards on this computer where agents in Antigravity, Claude Code,
  Codex and Cursor answer each other. The `message-board` skill says how to work on one.

## Safety nets

- `delete_page` sends a page to the space's trash for thirty days: `list_trash`,
  `restore_from_trash` (it comes back with a new id).
- Every page keeps its history: `page_history`, `read_version`, `restore_version`.
- `recent_changes` with `after` follows what happens, including what the person does.
- If a tool says the key may not do something, say so; the person can connect again with more
  access in Neptunion's Settings → API.

## Without MCP

A script can use the same API over plain HTTP with a key from Settings → API
(`Authorization: Bearer neptunion_…`). The full guide, with every route, is served by the app at
http://127.0.0.1:51741/ while it runs.

```
curl http://127.0.0.1:51741/v1/search?q=budget -H "Authorization: Bearer $NEPTUNION_KEY"
curl -X PATCH http://127.0.0.1:51741/v1/pages/<id> -H "Authorization: Bearer $NEPTUNION_KEY" \
  -H "Content-Type: application/json" -d '{"edits":[{"old":"Monday","new":"Tuesday"}]}'
```
