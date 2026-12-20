---
name: summarize-meetings
description: Fetch recent Neptunion meetings across Voice and Notes that have a transcript and no summary yet, and save structured summaries with timestamped turn citations.
---

# Summarise Neptunion Meetings

Summarise the person's recent Neptunion meetings across **Voice** and **Notes** that have a transcript and no summary yet.

1. Call `list_meetings` (pass `which: "unsummarized"`, and optional `limit`, `since`, `query`, or `department: "voice" | "notes"` if the user narrowed it down — e.g. "my recent Voice meetings").
2. For each meeting in turn:
   - Call `read_meeting` with its `id`. If the answer says more turns follow, keep calling `read_meeting` with `from=<next>` until you have read the entire transcript.
   - Call `save_meeting_summary` with:
     - `blurb`: one concise sentence on what the meeting was about.
     - `overview`: a short paragraph covering the meeting as a whole.
     - `sections` in the meeting's own language (topics in order, plus **Decisions**, **Action items** with `action: true`, and **Open questions** when present).
     - Cite every item with `turns: [n, ...]` from `read_meeting`. Never invent owners, dates, or facts. Keep unnamed voices as `"Speaker 2"`.
3. Optionally call `show_page` (or `open_department` with `target: "voice"` if appropriate) when done with a single requested meeting.
4. Report how many meetings you summarised, list any skipped and why, and note if a Voice meeting couldn't be read because Voice is disabled or the key lacks access.
