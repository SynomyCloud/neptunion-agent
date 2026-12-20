---
name: meet-and-control
description: Start or schedule Neptunion Meet rooms, call friends, join/RSVP to meetings, toggle call media/recording when permitted, and open/switch Neptunion apps (Notes, Meet, Voice, Code). Use when the user asks to start a meeting, call someone, check recent calls or invites, or open/control a Neptunion app.
---

# Neptunion Meet & Remote Control

1. Start with `about` and `app_status` to check which Suite apps (`notes`, `meet`, `voice`, `code`) are enabled and whether this key has `control` and/or `media` permission.
2. If the requested app is disabled or a permission toggle is off, tell the user exactly which app to enable in **Suite** or which switch to turn on in **Settings → API** (`Control apps & calls` or `Microphone, camera & recording`).
3. **Starting/scheduling a meeting:**
   - Look up invitees with `list_friends` first when names are given.
   - Confirm before sending external invites or calling a person unless the user explicitly asked for that exact action.
   - Call `meet_start_meeting` (returns the room `id` and shareable guest link) or `meet_schedule_meeting` (`at` in unix ms, `minutes`, `invitees`).
4. **Calling someone:**
   - Call `list_friends` to resolve the friend's name/id and online status.
   - Confirm first unless the user directly said "call <name>".
   - Call `meet_call_friend` (opens Meet by default). Use `meet_leave_call` to hang up or cancel ringing.
5. **Opening apps or switching Suite:**
   - Use `open_department` (`notes`, `meet`, `voice`, `code`, `suite`, or `settings` with optional `section`).
   - Use `code_open_codebase` / `code_open_file` for Code, `open_space` for Notes.
6. **Live media & recording:**
   - Only when `media` is granted and explicitly requested: `meet_set_mic`, `meet_set_camera`, `meet_set_screen_share`, `meet_set_recording`, `voice_start_recording`/`voice_stop_recording`, `voice_start_dictation`/`voice_stop_dictation`. Always tell the user what was turned on or off.
