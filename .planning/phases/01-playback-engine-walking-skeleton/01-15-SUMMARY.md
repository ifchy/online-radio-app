---
phase: 01-playback-engine-walking-skeleton
plan: 15
subsystem: playback-engine
status: complete
tags: [now-playing, icy, media-session, gap-closure, G-01-6, STRM-05]
requires:
  - 01-14 (CR-01 duck fix, minSdk 26)
provides:
  - "mediaItemFor: while Playing, MediaItem.artist and displaySubtitle are the full now-playing text"
  - "RadioAudioHandler._pendingIcy: latest pre-ready ICY title per generation, replayed at the first ready snapshot"
affects:
  - lib/features/playback/engine/media_session_mapping.dart
  - lib/features/playback/engine/radio_audio_handler.dart
tech-stack:
  added: []
  patterns:
    - "Single-slot, generation-keyed hold for events that arrive before a load is ready, replayed through the normal guarded handler"
key-files:
  created: []
  modified:
    - lib/features/playback/engine/media_session_mapping.dart
    - lib/features/playback/engine/radio_audio_handler.dart
    - test/features/playback/engine/media_session_mapping_test.dart
    - test/features/playback/engine/radio_audio_handler_test.dart
    - .planning/STATE.md
decisions:
  - "[01-08, revised by 01-15 for G-01-6]: the latest pre-ready ICY title of the current generation is held (_pendingIcy) and shown at the first ready snapshot via _onIcyTitle/parseIcyTitle; every generation change discards it"
  - "[01-08, revised by 01-15 for G-01-6]: while Playing, MediaItem.artist = displaySubtitle = full now-playing text; title = station name; displayTitle unset"
metrics:
  duration: "4 min"
  completed: 2026-11-30
actuals:
  tokens: 6200
  tasks: 2
  commits: 4
plan_head_before: 996ab656e54c75fbd3a2e0f5ae30d5732082faac
commits: 4
---

# Phase 1 Plan 15: Now-playing shows the whole song, even when you tune in mid-song Summary

The media session now carries the whole "Artist - Title" line in MediaItem.artist, which is what Android 13+ controls, cars and the legacy notification show. The song already playing when you tune in is held from before the ready snapshot and shown as soon as audio starts, with one notification redraw. This closes G-01-6 and review finding IN-01.

## What changed

- **Mapping (symptom 1, artist only).** In `mediaItemFor`, the Playing-with-now-playing branch now sets `artist = displaySubtitle = nowPlaying.text`. `title` is still the station name and `displayTitle` stays unset, as decided in `<mapping_decision>`. Non-playing states keep their D-09 state text in both fields. `NowPlaying` keeps its artist/title split, so the engine stream is unchanged.
- **Handler (symptom 2, late).** `RadioAudioHandler` has a new field, `IcyTitle? _pendingIcy`:
  - `_onIcyTitle` checks the generation first, as before. A current-generation title that arrives before ready is stored in `_pendingIcy`, and the latest one wins.
  - `_apply` clears `_pendingIcy` on every generation change, together with `_readySeenForGeneration`.
  - On the first current-generation ready snapshot, `_onSnapshot` takes the held title and replays it through `_onIcyTitle`. This happens before `_dispatch(PlayerStateChanged)`, so the generation guard and `parseIcyTitle` sanitising still apply. The Connecting item does not change (dedupe), and the Playing publish already carries the title, so the notification redraws exactly once.

## Task 1 (tracer): TDD record

- **RED:** `17eddf4` `test(01-15): now-playing must show the full line and the song in progress (G-01-6)`. **4 tests failed** on the old code: 1 mapping test (artist was 'Артист') and 3 handler tests (two artist expectations, plus the mid-song test where nowPlaying was `null` at ready).
- **GREEN:** `b111cec` `fix(01-15): show the full now-playing line and the song in progress (G-01-6)`. After it, the 1 mapping and 3 handler "(G-01-6)" tests pass.
- **Tracer gate:** the plan ran in auto mode, so the gate re-ran `<verify>` end to end. Both `--plain-name "G-01-6"` runs, `flutter analyze`, `dart analyze`, `flutter test test/features/playback` (517 passed) and the structural awk gate all passed before expansion.

## Task 2: held-title guards and mutation proof

- `0aad04c` `test(01-15): lock held-title guards (G-01-6)` adds 11 tests: other station, pause, failed attempt, older generation, latest wins, five parametrized junk cases and used-once. `radio_audio_handler_test.dart --plain-name "G-01-6"` now selects **14 tests, and all pass**.
- `8c34c26` `docs(state): revise 01-08 now-playing decisions for 01-15 (G-01-6)` changes exactly three Decision bullets: 01-08 ×2 and 01-09 ×1. The STATE.md frontmatter was not touched.

**Mutation results.** Neither mutation was committed. Both were restored from a scratch backup, and `git status --porcelain lib/` is empty.

| Mutation | Tests that failed |
|---|---|
| Removed `_pendingIcy = null` in `_apply` and skipped the generation check in `_onIcyTitle` | other station before ready; pause before ready; failed attempt before ready; older generation (4 failed, 10 passed) |
| `_onSnapshot` skips the replay | mid-song start; latest wins; used once (3 failed, 11 passed). "Used once" fails too because nothing is shown at the first ready. |

## Verification

- `flutter analyze`: No issues found.
- `dart analyze`: No issues found.
- `flutter test`: 617 tests, all passed.
- The Task 1 structural gate passes: no artist-only mapping, `_pendingIcy` exists, the replay runs before `_dispatch` and goes through `_onIcyTitle`, and `load()` awaits `stop()` before it stamps `_generation`.
- The STATE.md gate (Task 2, third verify line) passes.

## Deviations from Plan

**1. [Rule 3 - Blocking] Reworded a comment in `_onSnapshot`.**
- **Found during:** Task 1 (GREEN).
- **Issue:** My first version of the `_onSnapshot` comment named `_setNowPlaying`. The structural gate greps the method body for `parseIcyTitle|_setNowPlaying` and failed on that comment, although the code was correct.
- **Fix:** I rewrote the comment to explain the single redraw without naming the function.
- **Files modified:** `lib/features/playback/engine/radio_audio_handler.dart`. The fix went into GREEN commit `b111cec`.

**2. Task 2 commits split.** As the plan allowed, the tests (`0aad04c`) and STATE.md (`8c34c26`) went into separate commits.

The failed-attempt test runs without fakeAsync. For the one-stream `direct` station, a failure while Connecting starts the next round at once (`maxDeadOnArrivalRounds = 2`), so no timer has to fire.

## Threat surface

The plan's threat model covers everything here: T-15-01..T-15-04 are all mitigated or accepted as planned. The changes add no new endpoints, persistence or logging.

## Known Stubs

None.

## G-01-6 re-test

Owner, in the end-of-phase UAT re-run of **01-UAT.md test 6**, on a release build:

1. Start Радио 1 or БГ Радио in the middle of a song.
2. Within about a second of audio starting, the notification shade, the lock-screen card and the mini-player should show "Artist - Title" in correct Cyrillic under the station name.
3. Switch to Хоризонт. The previous song should disappear at once, and no stale title should appear.

## Self-Check: PASSED

- FOUND: lib/features/playback/engine/media_session_mapping.dart, lib/features/playback/engine/radio_audio_handler.dart, both test files, .planning/STATE.md
- FOUND commits: 17eddf4, b111cec, 0aad04c, 8c34c26
