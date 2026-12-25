---
name: meet-and-control
description: Start, plan or join a Neptunion Meet meeting, call a friend, answer or leave a call, turn the microphone, camera or recording on or off when the person allowed it, and open Neptunion's windows (Notes, Meet, Voice, Code, settings). Use when the person asks to start a meeting, call someone, see their calls or invitations, or open something in Neptunion.
---

# Calls, meetings and windows

Needs a Neptunion newer than 0.2.43-beta. `about` says which departments you may use and which
switches are on. If a tool named here is not in your list, tell the person what opens it: turn
the department on in **Suite**, tick it for this key, or turn on **Control apps & calls** or
**Microphone, camera & recording** for it in **Settings → API**.

1. **Ask before you ring, invite or write to somebody**, unless the person asked for exactly that
   ("call Ada" is enough). Names come from `list_friends`, which also says who is online.
2. **A meeting:** `meet_start_meeting` makes one, goes into it and answers the link to share.
   `meet_schedule_meeting` plans one (`at` in Unix milliseconds, `minutes`, `invitees`).
   `meet_join_meeting` goes into one by its `code` (from `meet_list_meetings`) or its `link`.
3. **A call:** `meet_call_friend` rings a friend, or rings them into the call going on.
   `meet_answer_call` picks up or declines, `meet_leave_call` hangs up or stops ringing.
4. **Look before you say it worked.** These tools answer what was asked for: `meet_status` a
   moment later says who is in the call.
5. **The microphone is off** in a call you start or answer without the switch for it, and only the
   person can turn it on. Tell them. With the switch: `meet_set_mic`, `meet_set_camera`,
   `meet_set_screen_share` (the person picks the screen), `meet_set_recording`,
   `voice_start_recording`, `voice_stop_recording`, `voice_start_dictation`,
   `voice_stop_dictation`. Say what you turned on or off.
6. **Windows:** `open_department` (`notes`, `meet`, `voice`, `code`, `suite`, or `settings` with a
   `section`), `open_space`, `code_open_codebase`, `code_open_file`, `show_page`.
