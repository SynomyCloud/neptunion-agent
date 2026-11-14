---
name: neptunion
description: Work in the person's Neptunion notes — read, search, write and organise pages, fill databases, write LaTeX and HTML projects, and summarise meetings — through the Neptunion app running on this computer. Use when the person mentions Neptunion, their notes, a page or space in Neptunion, a meeting or its transcript, asks for meeting summaries, or asks you to write something into their notes.
compatibility: Needs the Neptunion app running on this computer (macOS, Windows or Linux), with its local API at http://127.0.0.1:51741.
metadata:
  version: "1.1.0"
  homepage: https://synomy-cloud.web.app/neptunion
---

# Neptunion

Neptunion is a notes app that keeps the person's notes on their own computer. It runs a server
for programs on this computer only, at `http://127.0.0.1:51741`, and you reach it through its
MCP tools (the server is called `neptunion`). Everything you do there happens in the person's own
notes, and they see it: in their window your pointer moves to what you read and change, with
your name on it and a sparkle that says you are an AI.

## Connecting

If no Neptunion tools are available, the server is not connected yet. Tell the person, and give
them the one line for this agent:

- Claude Code: `claude mcp add --transport http -s user neptunion http://127.0.0.1:51741/mcp`,
  then `/mcp` → neptunion → Authenticate.
- Codex: `codex mcp add neptunion --url http://127.0.0.1:51741/mcp`, then
  `codex mcp login neptunion`.
- Anything else: the app's own guide, http://127.0.0.1:51741/ while Neptunion runs

Signing in opens the browser at a page Neptunion serves. The person chooses how far you reach
(every space, the spaces they tick, one page and what is inside it, or meeting transcripts) and what you
may do (read; read and change; also delete), and presses Allow. `about` says which.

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

Wherever a tool asks for a page you can give its id (a UUID), its path (`Clients/Acme`), or its
title when no other page in reach has the same one.

## Changing pages

- **Prefer `edit_page`.** Quote words that are in the page, exactly as `read_page` gave them,
  and say what replaces them. Only the blocks those words are in are written again; the rest
  of the page — columns, colours, cards the person made in the app — stays as it is. If the
  words are there more than once, quote more around them, or set `replace_all`.
- `update_page` with `markdown` replaces the whole page and drops what markdown cannot hold.
  Use it for pages you made yourself. `append` adds to the end.
- `create_page` makes a page, at the top or inside another (`parent_id`).
- A subpage appears in its parent's text as a link to `synomy-page:<id>`. Leave those links
  where they are; a subpage whose link you leave out keeps its card anyway.
- Pictures: `add_picture` with a file on this computer or base64 bytes. It goes at the end and
  answers the markdown line; move that line with `edit_page`.
- Before you change anything, say what you are about to change. Do several small edits rather
  than one rewrite: the person watches them happen.

## Kinds of page

| `kind` | What it is | How to work with it |
|---|---|---|
| none | a page of text | `read_page`, `edit_page`, `append` |
| `transcription` | a meeting: its recording, transcript, notes and summary | `read_meeting`, `save_meeting_summary` (below) |
| `pdf` | a PDF | read only |
| `database` | a table: its rows are the pages inside it, each with a value per column | `read_database`, `add_database_row`, `update_page` with `values`, `change_columns` |
| `kept:latex/latex` | a LaTeX document | `list_files`, `read_file`, `write_file` (`main.tex` and the rest) |
| `kept:latex/html` | an HTML page or site | `list_files`, `read_file`, `write_file` (`index.html`, CSS, JS) |

### Meetings

Neptunion writes a meeting out on the person's computer and leaves its summary to you. People let
meetings pile up and then ask you once ("summarise my meetings"). Then:

1. `list_meetings` — every meeting with a transcript and no summary yet, oldest first, in every
   space you reach (`which: "all"` lists those that have one too).
2. For each, one after another: `read_meeting` gives its turns numbered, `[12] Ada (4:05): …`.
   A long meeting comes in parts; the answer says which `from` to ask for next. Read all of it.
3. `save_meeting_summary` writes the summary into the meeting, where Neptunion shows it first:
   - `blurb`: one line on what the meeting was about.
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

## Safety nets

- `delete_page` sends a page to the space's trash for thirty days: `list_trash`,
  `restore_from_trash` (it comes back with a new id).
- Every page keeps its history: `page_history`, `read_version`, `restore_version`.
- `recent_changes` with `after` follows what happens, including what the person does.
- If a tool says the key may not do something, say so; the person can connect again with more
  access in Neptunion's Settings → API.

## Without MCP

A script can use the same API over plain HTTP with a key from Settings → API
(`Authorization: Bearer synomy_…`). The full guide, with every route, is served by the app at
http://127.0.0.1:51741/ while it runs.

```
curl http://127.0.0.1:51741/v1/search?q=budget -H "Authorization: Bearer $NEPTUNION_KEY"
curl -X PATCH http://127.0.0.1:51741/v1/pages/<id> -H "Authorization: Bearer $NEPTUNION_KEY" \
  -H "Content-Type: application/json" -d '{"edits":[{"old":"Monday","new":"Tuesday"}]}'
```
