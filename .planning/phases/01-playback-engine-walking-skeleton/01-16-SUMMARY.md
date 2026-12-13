---
phase: 01-playback-engine-walking-skeleton
plan: 16
subsystem: playback-engine
status: complete
tags: [audio-focus, audio_session, just_audio, state-machine, gap-closure, CR-02, IN-11, WR-07]
gap_closure: true
gap_ids: [V-01-CR-02]
requirements: [PLAY-05, PLAY-10, STRM-05]
requires:
  - 01-15 (now-playing held title, G-01-6)
  - 01-14 (CR-01 duck rows, minSdk 26)
  - 01-13 (Interrupted, focus and becoming-noisy rows)
provides:
  - AudioSessionPort.activate() over AudioSession.setActive(true)
  - RequestFocus command, FocusGranted / FocusDenied events, EngineState.focusHeld
  - a refused start ends Paused with nothing resolved, loaded or timed
  - ClearNowPlaying on every same-station fallback (IN-11)
affects:
  - lib/features/playback/engine (ports, adapters, reducer, handler)
  - COVERAGE.md audio_session table
tech-stack:
  added: []
  patterns:
    - "focus request as a command whose answer is a generation-stamped event that continues the start"
    - "transition wrapper (_forgetFocusOnRelease) keeps focusHeld consistent with ReleaseFocus, like _restoreVolumeOnRelease"
    - "fake port that models the plugin's stored request (AndroidAudioManager.kt:345-388)"
key-files:
  created:
    - .planning/phases/01-playback-engine-walking-skeleton/01-16-SUMMARY.md
  modified:
    - lib/features/playback/engine/ports.dart
    - lib/features/playback/engine/audio_session_port_impl.dart
    - lib/features/playback/engine/just_audio_stream_player.dart
    - lib/features/playback/engine/state_machine.dart
    - lib/features/playback/engine/radio_audio_handler.dart
    - test/support/fakes.dart
    - test/features/playback/engine/state_machine_test.dart
    - test/features/playback/engine/radio_audio_handler_test.dart
    - test/app/tracer_e2e_test.dart
    - .planning/phases/01-playback-engine-walking-skeleton/COVERAGE.md
    - .planning/STATE.md
decisions:
  - "Owner decision 2026-12-13 'Stay paused': a refused focus request ends Paused, released at once; no retry, waiting state or delayed gain"
  - "The engine is the single owner of audio-session activation; just_audio runs with handleAudioSessionActivation false"
  - "On a refusal the handler releases inside the RequestFocus command, before any other event is reduced; a throwing activate() is a refusal"
  - "A user start while Interrupted releases the waiting request and asks again (planner discretion, reversible); the call-end gain requests nothing (D-11)"
  - "_nextCandidate and _nextStream clear now-playing (IN-11); play() future errors are ignored (WR-07)"
metrics:
  duration: "13 min"
  started: 2026-12-13T13:30:44Z
  completed: 2026-12-13T13:43:21Z
  tasks: 3
  files: 11
estimate:
  tokens: 85000
  tasks: 3
actuals:
  tokens: 18200
  tasks: 3
  commits: 7
plan_head_before: 0894a12db8e76dc93485fd21a817d30dcd677a22
---

# Phase 1 Plan 16: Play pressed during a phone call stays paused, and the radio keeps its audio focus afterwards Summary

**The engine now requests audio focus itself (`AudioSessionPort.activate()` over `setActive(true)`, issued as `RequestFocus` after Connecting is published). A refusal is given back at once and ends Paused. just_audio never activates the session, so audio_session 0.2.4's stored refused request can no longer let a later load play over a call.**

## Owner decision

> **Owner decision, 2026-12-13 (locked): "Stay paused".** Nothing plays during the call. The engine gives the focus request back at once, so audio_session's stored request is cleared and the next activation really asks Android. The start never enters stream/candidate rotation or the reconnect/backoff path. It shows the existing Paused status with its existing D-09 label ("На пауза" / "Paused"). The user presses Play again after the call.

The plan implements this exactly: there is no retry loop, no waiting state, no delayed focus gain and no new string.

## What changed

- **Port and adapter.** `AudioSessionPort.activate()` returns whether Android granted focus. `AudioSessionPortImpl.activate()` calls `AudioSession.setActive(true)`, which is now the only such call in `lib/`. `JustAudioStreamPlayer` builds `AudioPlayer(handleAudioSessionActivation: false)`. `load()` ends with `_player.play().ignore()` (WR-07) and keeps `await stop()` before stamping the generation.
- **Reducer.**
  - A start that does not own focus emits `[CancelAllTimers, StopTransport, ClearNowPlaying, RequestFocus(g)]` and nothing else.
  - `FocusGranted(g)` alone continues the start with `StartTimer(connect)` and `Resolve`.
  - `FocusDenied(g)` reduces through `_pause`. Both rows act only for the current generation, while Connecting and with `focusHeld` false.
  - `_forgetFocusOnRelease` clears `focusHeld` on every transition that releases focus.
  - A user start while Interrupted releases the waiting request first (`ReleaseFocus`, then `RequestFocus`). The call-end gain (`afterGain: true`) requests nothing.
  - `_nextCandidate` and `_nextStream` emit `ClearNowPlaying` (IN-11).
- **Handler.** The `RequestFocus` arm awaits `activate()` and queues `FocusGranted` or `FocusDenied`. On a refusal it calls `release()` inside the same command, before any other event is reduced. Any error from `activate()` is logged as "handled as a refusal".
- **Fake.** `FakeAudioSessionPort` models the plugin's stored request:
  - the request is stored before asking Android, and a stored request answers `true`;
  - `release()` and `permanentLoss` clear it;
  - new members `grantFocus`, `activateError`, `onActivate`, `activateCalls`, `androidRequests`, `requestCached` and `holdsFocus`.
- **Docs.**
  - COVERAGE.md has a `audio_session.setActive(true)` INTEGRATE row and a delayed-focus-gain (`AUDIOFOCUS_REQUEST_DELAYED`) OPT-OUT row, and its intro notes that audio_session is the only path to focus.
  - In STATE.md the [01-14] activation bullet is marked superseded, and five [01-16] decision bullets are added.

## Commits (RED before GREEN in every task)

| Task | Phase | Commit | Message | RED failures |
|------|-------|--------|---------|--------------|
| 1 (tracer) | RED | 5dbd59c | test(01-16): reproduce CR-02, Play during a call must stay paused | 13 in the full suite: 'from Idle … (CR-02)', FocusGranted, FocusDenied, startStreamIndex + 3 out-of-range, resume from Paused, resume from Error, play from Error or Paused, handler Play-during-a-call, both tracer widget tests. The stale/no-op test and the fake self-test passed, as planned. |
| 1 (tracer) | GREEN | cd46b37 | fix(01-16): the engine owns audio focus; a refused start stays paused (CR-02) | 623/623 pass |
| 2 | RED | 6fca3b0 | test(01-16): every Play entry point stays paused during a call (CR-02) | 4: the reducer Interrupted start, its refusal and its ducked variant, and the handler Interrupted test. Every other new test locked in Task 1's design and passed. |
| 2 | GREEN | ebdb603 | fix(01-16): a user start while Interrupted asks Android again (CR-02) | 644/644 pass |
| 3 | RED | 8bec3db | test(01-16): a fallback must clear a replayed title (IN-11) | 5: 3 reducer "(IN-11)" tests, the resolve-failure rotation list and 1 handler "(IN-11)" test. All selected IN-11 tests failed. |
| 3 | GREEN | 3f0af5f | fix(01-16): clear now-playing on every fallback (IN-11) | 645/645 pass |
| 3 | DOCS | 8c7ad7f | docs(01-16): engine-owned audio focus in COVERAGE and STATE; owner decision "Stay paused" | n/a |

Tracer feedback gate (Task 1): auto mode is active. The `<verify>` lines were re-run end to end after GREEN and passed, so expansion went ahead.

## Test selections (final)

| Selection | Result |
|-----------|--------|
| state_machine_test `--plain-name "CR-02"` | +15, all passed (needed ≥ 13) |
| radio_audio_handler_test `--plain-name "CR-02"` | +12, all passed (needed ≥ 11; includes the per-state row 'Paused after a refused start (CR-02)') |
| tracer_e2e_test | +2, all passed; step-2 log `['stop', 'activate', 'load']` |
| state_machine_test `--plain-name "start nothing"` | +27 (needed ≥ 27) |
| state_machine_test / handler `--plain-name "CR-01"` | +7 / +1 |
| handler `--plain-name "G-01-6"` | +14 (needed ≥ 14) |
| handler `--plain-name "calls, navigation prompts"` | +14 |
| state_machine_test / handler `--plain-name "IN-11"` | +3 / +1 |
| `flutter analyze`, `dart analyze` | No issues found |
| full `flutter test` | 645 passed |
| api-coverage gate | `"passed": true` |

## Mutation proof (Task 2, not committed)

- **M1:** I deleted the `release()` that follows a refusal in the RequestFocus arm. Exactly 1 handler CR-02 test failed: "two Play presses in one call, the second while the first request is pending, both stay paused …". The second press was answered from the stored request and loaded.
- **M2:** I made the FocusDenied row call `_nextCandidate(…, formatFailure: false)` instead of `_pause`.
  - 6 reducer CR-02 tests failed. These include the FocusDenied test, "a refused start never rotates", and the refusals from Paused, Error, Idle and Interrupted.
  - 10 handler CR-02 tests failed. These include "Play tapped in the app during a call …", all four entry points, the throwing-activate test and the per-state refused row.
- After each mutation I restored the code, the CR-02 selections were green again (+15 / +12), and `git status --porcelain lib/` was empty.

## CR-02 closure evidence

1. just_audio never activates the session:
   ```
   $ grep -n "handleAudioSessionActivation" lib/features/playback/engine/just_audio_stream_player.dart
   23:        handleAudioSessionActivation: false,
   ```
   just_audio 0.10.6 `play()` (`just_audio.dart:1098`, `if (!_handleAudioSessionActivation || await audioSession.setActive(true))`) therefore skips activation.
2. Only the engine's `activate()` requests focus:
   ```
   $ grep -rn "setActive(true)" lib/
   lib/features/playback/engine/audio_session_port_impl.dart:7:/// - [activate] requests focus with `setActive(true)` and returns Android's
   lib/features/playback/engine/audio_session_port_impl.dart:32:    return session.setActive(true);
   ```
   (`grep -rln` lists only `audio_session_port_impl.dart`.)
3. Reducer (`flutter test test/features/playback/engine/state_machine_test.dart --plain-name "CR-02"` → `+15: All tests passed!`):
   - a start without focus emits `RequestFocus` and no Resolve, Load or connect timer;
   - Resolve comes only from FocusGranted, and FocusDenied is Paused;
   - a refused start never rotates;
   - a whole session (fallback, drop and reconnect, stall, network change, call and resume, a station change while playing) requests focus exactly once.
4. Handler (`flutter test test/features/playback/engine/radio_audio_handler_test.dart --plain-name "CR-02"` → `+12: All tests passed!`):
   - Play during a call gives zero loads and zero resolves for 10 fake minutes, and Paused.
   - After the call, Play reaches Android again (`androidRequests` 2) and plays. The next call pauses it, and it resumes after hang-up with `androidRequests` and `activateCalls` still 2.
   - Two presses during one call both stay paused, and mutation M1 makes that test fail.
5. The fake models `AndroidAudioManager.kt:345-369`: the request is stored before asking, answered `true` while stored, and cleared only by abandon (or by AUDIOFOCUS_LOSS). The fake self-test "the fake session answers like audio_session 0.2.4 …" passes.
6. Owner device check: **pending**, batched into the end-of-phase UAT (see below).

## CR-02 device check

**Pending owner verification. It has not been run and is not claimed as passed.** This is the Task 2 human-check, batched into the end-of-phase UAT (VERIFICATION human item 8). Use a release build (`flutter build apk --release`) on the physical phone:

1. During a call, tap БГ Радио in the app.
2. During a call after Stop, press PLAY on Bluetooth or the car.
3. Hang up, then press Play.
4. While it plays, take a second call and hang up.
5. While a station plays, take a call, tap a different station during it, then hang up.
6. Pitfall G: pause, turn the screen off, wait 5 minutes, then press PLAY on a headset.

Expected: no radio audio during any call, and "На пауза" after steps 1, 2 and 5. Step 3 plays within about 3 s, step 4 resumes by itself, and step 6 plays. A pause at step 6 must be reported.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] COVERAGE.md capability cells shortened to pass the api-coverage gate**
- **Found during:** Task 3 DOCS
- **Issue:** The gate rejects capability text over 80 characters. The plan's exact row texts ("… engine-owned via AudioSessionPort.activate, 01-16" and "… ; not exposed by audio_session 0.2.4") were 96 and 90 characters.
- **Fix:** The capability cells became `audio_session.setActive(true) (request focus; AudioSessionPort.activate, 01-16)` (79 chars) and `Android delayed focus gain (AUDIOFOCUS_REQUEST_DELAYED)`. The "not exposed by audio_session 0.2.4" note moved into the OPT-OUT reason. Both grep strings the verify gate needs are still present.
- **Files modified:** .planning/phases/01-playback-engine-walking-skeleton/COVERAGE.md
- **Commit:** 8c7ad7f

**2. [Process] STATE.md decisions committed as scoped hunks only**
- STATE.md already had uncommitted frontmatter and position changes from the orchestrator when the plan started. The DOCS commit staged only the decision-bullet hunks (`git apply --cached`), so that commit leaves the frontmatter byte-identical. The orchestrator's position changes go in with the final metadata commit.

**3. [Process] Fixture helper deferred to avoid an unused-element warning**
- The handler CR-02 group's `ready(async)` helper (plus `focus` and `playingA`) was added in Task 2, where it is first used, not in Task 1. This kept `flutter analyze` clean on the Task 1 commits.

Otherwise the plan ran as written. The one planner-discretion behaviour change, which the plan flagged as reversible, is that a user start while Interrupted asks Android again.

## Known Stubs

None.

## Threat Flags

None. No new network endpoint, auth path, file access or schema. The focus request is the T-16-01..05 surface already in the plan's threat model, and every `mitigate` row is covered by the tests above.

## Self-Check: PASSED

- All 11 modified files and this SUMMARY exist on disk.
- The commits 5dbd59c, cd46b37, 6fca3b0, ebdb603, 8bec3db, 3f0af5f and 8c7ad7f are present in `git log`.
- `git rev-list --count 0894a12..HEAD` = 7 before this SUMMARY commit.
