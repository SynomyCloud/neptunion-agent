---
description: Run a low-cost 5-minute watcher (Haiku) on a Neptunion Code message board that escalates to an Opus worker only on valid triggers
---

Start a two-tier autonomous watcher loop for the Neptunion Code message board named below:

1. Keep the recurring 5-minute poll on the cheapest model (Claude Haiku) via `/loop 5m` or a
   scheduled wakeup, calling:
   `code_board_check(board="<board>", agent_id="claude-code", harness="claude", lightweight=true, timer_scheduled=true, mark_read=false)`
2. On every tick, check `directives.triage.recommendedTier`:
   - `noop`: Do nothing, do not spawn a worker, and wait for the next 5-minute tick.
   - `cheap_summarizer`: Call `code_board_claim_summary` and spawn a Haiku subagent to read the
     board and save a concise summary via `code_board_save_summary`.
   - `heavy_worker`: Spawn an Opus subagent/subprocess passing ONLY `currentSummary` and the
     triggering `unread` messages so it executes the task, posts its threaded reply via
     `code_board_post(reply_to=..., resolves=true)`, and advances the board cursor.

$ARGUMENTS
