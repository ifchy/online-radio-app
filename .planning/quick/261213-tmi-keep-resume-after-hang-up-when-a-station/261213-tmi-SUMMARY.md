---
phase: quick-261213-tmi
plan: 01
subsystem: playback-engine
status: complete
tags: [audio-focus, interrupted, phone-call, reducer, CR-02, D-11]
requires: [01-16]
provides: ["_switchWhileInterrupted reducer row", "Resume after hang-up for a station picked during a call"]
affects: [lib/features/playback/engine/state_machine.dart]
tech-stack:
  added: []
  patterns: ["guarded switch-expression arm before the unguarded UserPlay arm", "shared static const command list for rows that must not drift"]
key-files:
  created: []
  modified:
    - lib/features/playback/engine/state_machine.dart
    - test/features/playback/engine/state_machine_test.dart
    - test/features/playback/engine/radio_audio_handler_test.dart
    - .planning/STATE.md
    - .planning/phases/01-playback-engine-walking-skeleton/01-VERIFICATION.md
decisions:
  - "Owner decision 2026-12-13 'Resume after hang-up': UserPlay while Interrupted switches to the pick and stays Interrupted; the call-end gain starts it (D-11)"
  - "everPlayed is false after a switch: a pick that never plays after hang-up is given up after the dead-on-arrival rounds (PLAY-08), like any fresh start"
  - "The _start parameter added by ebdb603 was removed (planner discretion): no user start reaches _start from Interrupted any more"
requirements: [PLAY-05, PLAY-03, PLAY-10]
metrics:
  duration: "~10 min"
  completed: 2026-12-13
  tests: 647
actuals:
  tokens: 9100
  tasks: 2
  commits: 3
plan_head_before: 4eeea8b7a987ecdd31d133d5abc154793ae5b75e
---

# Quick 261213-tmi: A station picked during a call waits and resumes after hang-up

A station picked while the radio waits out a phone call (tap, playFromMediaId, headset/Bluetooth/car next or previous) now becomes the Interrupted station. Nothing plays and focus is untouched, and after hang-up the existing gainAfterPause path starts the new station at the live edge from its start stream. This reverses the ebdb603 Interrupted-start rule (owner decision 2026-12-13).

## Commits

| Task | Commit | Message |
|------|--------|---------|
| 1 (RED) | 71db1ea | test(01-16): a station picked during a call waits and resumes after hang-up |
| 1 (GREEN) | 2831476 | fix(01-16): a station picked while Interrupted stays Interrupted and starts after hang-up |
| 2 | 76d2269 | docs(01-16): owner decision "Resume after hang-up" supersedes the Interrupted-start rule |

## What changed

- `state_machine.dart`:
  - New row `_switchWhileInterrupted`. It bumps the generation and takes the pick's station, context and clamped start stream. It clears candidates, lastWorkingStreamIndex, outage, budget clock, lastBuffered and flow check, sets everPlayed false, and keeps `ducked` and `focusHeld`. Its commands are exactly `[CancelAllTimers, ClearNowPlaying, StopTransport]`.
  - `_reduce` routes `UserPlay ... when state.status is Interrupted` to the new row, ahead of the unguarded UserPlay arm.
  - `_interruptCommands` static const is shared by `_interrupt` and the new row.
  - `_clampStart` static helper is shared by `_start` and the new row (T-tmi-01).
  - `_start` again uses `ownsFocus = state.focusHeld`. The ebdb603 named parameter and the ReleaseFocus before RequestFocus are removed, as is the matching argument in `_resumeAfterInterruption`. This was planner discretion: the parameter would have been dead code.
  - Doc comments were rewritten: the class-doc UserPlay and focus-request bullets, `_start`, `_focusChanged` (the IN-14 example is removed), `_interrupt` and `_resumeAfterInterruption`.
- The tests replace the four 6fca3b0 Interrupted-start tests in place:
  - three reducer tests named "picked while Interrupted";
  - one handler test, parametrized over tap, next and previous (three cases).
- STATE.md marks the old [01-16] bullet superseded and records the owner decision. 01-VERIFICATION.md was updated:
  - device-check (5) changed;
  - the keep-or-revert entry is removed from the frontmatter;
  - truth rows 45 and 46 rewritten;
  - the IN-14 impact cell updated;
  - human item 2 struck through and marked resolved.

## RED failure evidence (commit 71db1ea)

`flutter analyze` was clean on the RED commit. Every failure was on a behaviour assertion; none was a compile error.
- Reducer (3 of 3 failed):
  - R1: `Expected: Interrupted(station: Един поток)`, `Actual: Connecting(...)`.
  - R2: the gain commands gave `Expected: [...]`, `Actual: []`; the old code was still waiting for focus, so the gain started nothing.
  - R3: `t.next.ducked` gave `Expected: true`, `Actual: false`; the old ReleaseFocus restored the volume.
- Handler (3 of 3 failed: tap, next, previous): `Expected: Interrupted(station: Фокус Б)`, `Actual: Paused(station: Фокус Б)`.

## Verification (after GREEN)

- `--plain-name "picked while Interrupted"`: reducer +3, handler +3, all pass.
- `--plain-name "CR-02"`: reducer +15, handler +14, all pass. The existing "Stay paused" tests for Play from Idle, Paused or Error passed without changes.
- `--plain-name "D-11"`: reducer +64, handler +18, all pass.
- `flutter analyze`: no issues.
- `flutter test`: **647 tests, all passed**.
- Stale-text greps are clean: the removed parameter name, "waiting request back", "request back first" and "for example a start from Interrupted" are absent from lib/ and test/.

## Deviations from Plan

None. The plan was executed as written. The R2 test also asserts that the gain emits no RequestFocus or ReleaseFocus. That is implied by the exact command list, and was added only for readability.

## Threat Flags

None. No new surface beyond the plan's threat model. T-tmi-01 (clamp) and T-tmi-04 (stale events) are covered by R1 and R2. T-tmi-02 (no playback over a call) is covered by the handler test, where loads stay at 1 for 10 fake minutes with grantFocus false.

## Self-Check: PASSED

- FOUND: lib/features/playback/engine/state_machine.dart contains `_switchWhileInterrupted` and `when state.status is Interrupted`
- FOUND: commits 71db1ea, 2831476 and 76d2269 in git log
