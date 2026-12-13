---
phase: 01-playback-engine-walking-skeleton
reviewed: 2026-12-13T13:51:53Z
depth: standard
files_reviewed: 9
files_reviewed_list:
  - lib/features/playback/engine/audio_session_port_impl.dart
  - lib/features/playback/engine/just_audio_stream_player.dart
  - lib/features/playback/engine/ports.dart
  - lib/features/playback/engine/radio_audio_handler.dart
  - lib/features/playback/engine/state_machine.dart
  - test/app/tracer_e2e_test.dart
  - test/features/playback/engine/radio_audio_handler_test.dart
  - test/features/playback/engine/state_machine_test.dart
  - test/support/fakes.dart
findings:
  critical: 0
  warning: 5
  info: 14
  total: 19
status: issues_found
---

# Phase 01: Code Review Report (re-review after gap closure 01-16)

**Reviewed:** 2026-12-13T13:51:53Z
**Depth:** standard
**Files Reviewed:** 9 (the diff `0894a12..HEAD`; every prior finding was re-checked against the current code)
**Status:** issues_found

## Summary

This re-review covers gap-closure plan 01-16 (engine-owned audio focus for CR-02, the IN-11 clear, and the WR-07 `play()` error). It replaces the 2026-11-30 review and gives the full current picture for phase 01. `flutter analyze` is clean on the touched directories. The three affected test files pass locally (329 tests).

**CR-02 is resolved.** I traced each point the orchestrator asked about against the reducer, the handler queue and the plugin sources (`audio_session-0.2.4` `core.dart:223-293`, `AndroidAudioManager.kt:345-388, 654-675`; `just_audio-0.10.6` `just_audio.dart:360-368, 1097-1120`).

- **Ordering after a refusal.** `_start` emits no `StartTimer(connect)` and no `Resolve` unless it owns focus (`state_machine.dart:933-939`). `_focusGranted` is the only other place that arms them, and it requires `generation == state.generation`, `Connecting` and `!focusHeld` (`:946-961`). `_focusDenied` goes through `_pause`, which bumps the generation and cancels every timer. A refusal therefore cannot reach `Resolve`, `Load` or rotation. `Resolved`, `ResolveFailed`, `PlayerFailed` and `TimerFired(connect)` of the refused generation are all dropped by the generation guard.
- **Queued double press.** The handler runs `RequestFocus` inside the drain loop and releases a refused request inside the same command, before the next queued event is reduced (`radio_audio_handler.dart:481-501`). A second `UserPlay` therefore always meets an empty plugin cache. After a grant, a second start reduced before `FocusGranted` gets `true` from the plugin cache, which is correct because the focus really is held. The stale `FocusGranted` or `FocusDenied` is then dropped by its generation.
- **Pending request versus pause, stop, a new station or a call.**
  - Pause and stop are reduced after the command finishes. Their `ReleaseFocus` gives back a grant that has just arrived, and the late `FocusGranted` changes nothing.
  - A new station asks again, and only its own answer counts.
  - The method-channel reply that completes `activate()` reaches Dart before any focus-change callback for that request. Android posts that callback later on the main looper. So `FocusGranted` is always queued ahead of a call's `transientLoss`.
- **Focus bookkeeping.** `_forgetFocusOnRelease` clears `focusHeld` on every transition that emits `ReleaseFocus`: pause, stop, error, give-up, permanent loss, becoming noisy and refusal. If `activate()` throws, the handler treats it as a refusal and still releases. On a permanent loss the plugin abandons the request itself (`AndroidAudioManager.kt:353`), and the engine's own `ReleaseFocus` is then a harmless no-op.
- **Unchanged behaviour.** A gain in Interrupted calls `_start(afterGain: true)`. With `focusHeld` true it resolves at once and issues no request (D-11). `FocusGranted` only continues a start that is waiting for its own answer, so PLAY-10 still holds.
- **Becoming noisy.** The native receiver is registered only on a granted request and removed only on abandon. A new-station start that owns focus and the Interrupted state both keep the request, so the receiver stays registered, and every abandon goes with a non-playing state or a fresh request. Unplugging still pauses. The only state without a receiver is the few milliseconds of Connecting while the request is in flight, which was already true before 01-16.
- **Foreground service start order.** `_apply` publishes Connecting (`playing: true, loading`) before any command runs, so the foreground service starts before Android is asked (Pitfall G). The handler test asserts this through `onActivate`.
- **just_audio.** With `handleAudioSessionActivation: false`, just_audio skips only `setActive(true)`. Audio attributes are still applied (`androidApplyAudioAttributes`), so framework ducking is unchanged.

**IN-11 and WR-07 are resolved.** No new blocker or warning was found. The new findings are three info items:
- **IN-14.** The CR-01 row is now unreachable, and its comments in the code and tests are out of date.
- **IN-15.** The fake session has fidelity gaps, so one test assertion proves nothing.
- **IN-16.** A narrow race leaves `focusHeld` stale after the plugin abandons focus on AUDIOFOCUS_LOSS.

WR-02 to WR-06 remain open and unchanged.

### Status of prior findings

| ID | Status | Evidence |
|---|---|---|
| CR-01 | resolved earlier (616a321) | The row is still at `state_machine.dart:1498-1503`. Since 01-16 it cannot be reached (see IN-14). |
| CR-02 | **resolved** by 01-16 | `just_audio_stream_player.dart:23` (`handleAudioSessionActivation: false`); `audio_session_port_impl.dart:29-33` (`activate`); `radio_audio_handler.dart:481-501` (request, refusal released inside the command); `state_machine.dart:760-774, 892-969` (`focusHeld`, `_start` / `_focusGranted` / `_focusDenied`). Tests: handler group "… during a call …" (refusal, double press, Interrupted tap, throw, Pitfall G order), reducer group "the engine asks for audio focus before a start", and the e2e test "tapping a station during a phone call plays nothing". |
| WR-02 | open, unchanged | `state_machine.dart:1517-1540` (`_interrupt`, no upper bound); `media_session_mapping.dart:26-28` (Interrupted is `playing: true`) |
| WR-03 | open, unchanged | `stream_resolver.dart` is not in the diff |
| WR-04 | open, unchanged | `bootstrap.dart:43` still awaits `ensureFirstLaunchAt()` with no try/catch |
| WR-05 | open, unchanged | `connectivity_port_impl.dart` is not in the diff |
| WR-06 | open, unchanged | `release.yml` is not in the diff |
| WR-07 | **resolved** by 01-16 | `just_audio_stream_player.dart:110`: `_player.play().ignore()`. Failures still reach the engine through `errorStream`, or through the connect timer that is armed before every Load. |
| IN-01 | resolved earlier (b111cec) | No change |
| IN-02 | open, unchanged | `media_session_mapping.dart:43-46` |
| IN-03 | open, unchanged | `sanitize.dart` is not in the diff |
| IN-04 | open, unchanged | `engine_diagnostics.dart:2` |
| IN-05 | open, unchanged | `AndroidManifest.xml`; `radio_audio_handler.dart:289-299` |
| IN-06 | open, unchanged | `state_machine.dart:1120-1128` (`formatFailure: false` at `:1123`) |
| IN-07 | open, unchanged | ARB and `mini_player.dart` are not in the diff |
| IN-08 | open, unchanged | `radio_audio_handler.dart:188, 237-243` |
| IN-09 | open, unchanged | `state_machine.dart:792-798, 892-942`. A same-station UserPlay while Playing still restarts the station, now without a focus request. |
| IN-10 | open, unchanged | `build.gradle.kts` and `release.yml` are not in the diff |
| IN-11 | **resolved** by 3f0af5f (test 8bec3db) | `state_machine.dart:1184` (`_nextCandidate`) and `:1240` (`_nextStream`) emit `ClearNowPlaying`. The other ways out of Connecting already cleared it (`_reconnect`, `_toError`, `_pause`, `_interrupt`). The UI and the media item show the title only in Playing (`mini_player.dart:34`, `media_session_mapping.dart:73`). |
| IN-12 | open, unchanged | `.claude/CLAUDE.md:58, 130, 210` still say minSdk 24 |
| IN-13 | open, unchanged | `now_playing.dart`; `media_session_mapping.dart:73-74` |

## Narrative Findings (AI reviewer)

## Warnings

### WR-02: Interrupted has no upper bound, so the foreground service and a partial wake lock can be held indefinitely

**Files:** `lib/features/playback/engine/state_machine.dart:1517-1540`, `lib/features/playback/engine/media_session_mapping.dart:26-28`

**Issue (carried forward, unchanged):** Interrupted reports `playing: true`, so audio_service keeps the foreground service and its `PARTIAL_WAKE_LOCK`. No timer runs in Interrupted. Only a gain, a user command, a permanent loss or becoming noisy leaves it. Some apps hold transient focus and never abandon it, such as voice assistants, some VoIP apps or an app in a bad state. In that case the phone holds a CPU wake lock indefinitely while nothing plays, which breaks the CLAUDE.md battery rule. Since 01-16, Interrupted also keeps `focusHeld` and the native request, so nothing else ends this state.

**Fix:** On entering Interrupted, arm `StartTimer(TimerKind.maxInterruption, Duration(minutes: 30), generation)`. When it fires in Interrupted, go to Paused with `_stopEverything`, which also clears `focusHeld` through `_forgetFocusOnRelease`.

### WR-03: The resolver never lets ExoPlayer try an `unknown` URL that is live audio without an `audio/*` Content-Type

**File:** `lib/features/playback/engine/resolver/stream_resolver.dart:206-214, 258-264, 310-314`

**Issue (carried forward, unchanged):** For `StreamKind.unknown`, the resolver reads any non-`audio/*` body as a playlist, so these URLs never reach ExoPlayer:
- Ogg/Opus (`application/ogg`), `application/octet-stream` and responses with no Content-Type end in `tooLarge` or a timeout.
- Shoutcast v1 (`ICY 200 OK`) ends in `network`.

None of these counts as a format failure. Phase 2 Radio Browser entries will hit this.

**Fix:** On `tooLarge`, `timeout`, a protocol error or a binary body for `unknown`, return `[ResolvedStream(url, PlayableKind.progressive)]`. Sniff only the first 1–4 KB.

### WR-04: Bootstrap has no failure handling; a non-essential first-launch write can keep the app on the splash screen for good

**File:** `lib/app/bootstrap.dart:41-46, 64-96`

**Issue (carried forward, unchanged):** `ensureFirstLaunchAt()` (line 43), `session.configure(...)` and `AudioService.init(...)` are awaited before `runApp` with no try/catch. A DataStore corruption or I/O error leaves the app stuck on the launch theme at every start.

**Fix:** Fall back to `clock.now().toUtc()` when the first-launch write throws. Wrap the remaining steps so that `runApp` always runs, with an error screen if needed.

### WR-05: Connectivity debounce can hide a network switch, so the flow check never runs

**File:** `lib/features/playback/engine/connectivity_port_impl.dart:61-70, 82-99`

**Issue (carried forward, unchanged):** The debounce keeps only the last raw result and compares only transport-type sets. Two cases produce no `ConnectivityChanged`: Wi-Fi A → none → Wi-Fi B within 500 ms, and a handover between two networks of the same type. Recovery then waits for the buffer to drain and the 8 s stall watchdog to fire, which can exceed the ~10 s target.

**Fix:** Latch "went offline during this window". When the window settles online and the latch is set, report `networkChanged: true`.

### WR-06: The release workflow signs and publishes artifacts without running analyze, test or the codegen check

**File:** `.github/workflows/release.yml:92-99`

**Issue (carried forward, unchanged):** A `v*` tag, or a `workflow_dispatch` from any branch, goes straight from `pub get` to a signed AAB/APK. Nothing ties the build to a green `ci.yml` run.

**Fix:** Make `ci.yml`'s `analyze-test` job reusable (`on: workflow_call`). In release.yml, add `checks: uses: ./.github/workflows/ci.yml` and `build: needs: checks`. Restrict dispatch with `if: startsWith(github.ref, 'refs/tags/') || github.ref == 'refs/heads/main'`.

## Info

### IN-02: `errorMessage` exposes an untranslated enum name to the system media UI

**File:** `lib/features/playback/engine/media_session_mapping.dart:43-46`

**Issue (carried forward):** `PlaybackError.kind.name` is set as the session's error message, which some OEM media controls display.

**Fix:** Pass a localised string through `EngineStrings`, or leave the field null until Phase 4.

### IN-03: The ICY sanitiser misses some invisible and bidi format characters

**File:** `lib/core/text/sanitize.dart:36-40`

**Issue (carried forward):** These characters are not removed: U+200E/U+200F/U+061C, U+200B–U+200D, U+FEFF and U+2028/U+2029. The whole ICY line goes into `MediaItem.artist`, which car displays and AVRCP show.

**Fix:** Strip the Unicode `Cf` category (except ZWJ inside emoji) and the line and paragraph separators.

### IN-04: The domain layer imports the engine layer

**File:** `lib/features/playback/domain/engine_diagnostics.dart:2`

**Issue (carried forward):** `import '../engine/ports.dart' show PlayableKind;` reverses the domain→engine direction.

**Fix:** Move `PlayableKind` into `domain/`.

### IN-05: The exported MediaBrowserService accepts any caller

**Files:** `android/app/src/main/AndroidManifest.xml:39-47`, `lib/features/playback/engine/radio_audio_handler.dart:289-299`

**Issue (carried forward):** Any installed app can send play, pause or `playFromMediaId` and read the last station. Since 01-16 a foreign `playFromMediaId` sent during a call ends Paused instead of playing, but the surface is otherwise unchanged.

**Fix:** In v1.1, validate callers (a package allow-list or the platform signature) for anything beyond the recent root.

### IN-06: Player failure codes are ignored, so decoder or format failures are reported as `allStreamsFailed`

**File:** `lib/features/playback/engine/state_machine.dart:1120-1128`

**Issue (carried forward):** `_playerFailed` always calls `_nextCandidate(formatFailure: false)`.

**Fix:** Map ExoPlayer source-format error codes to `formatFailure: true`.

### IN-07: The mini-player region label says "Now playing" in Paused and Error

**Files:** `lib/l10n/app_en.arb:61`, `lib/l10n/app_bg.arb:16`, `lib/features/playback/presentation/mini_player.dart:39`

**Issue (carried forward):** TalkBack announces "Now playing: X" / "Сега звучи: X" while the station is paused or has failed. This now includes the Paused state after a start refused during a call.

**Fix:** Use a neutral label such as "Player: {station}" / "Плейър: {station}".

### IN-08: The shared, mutable `playContext` leaks into external `playFromMediaId` calls

**Files:** `lib/features/playback/engine/radio_audio_handler.dart:188, 237-243`, `lib/features/playback/engine/audio_service_engine.dart:50`

**Issue (carried forward):** A car or system-UI `playFromMediaId` uses whatever list the phone UI last set.

**Fix:** Pass the context explicitly for phone-UI starts, and use `PlayContext.single()` for external callers.

### IN-09: A UserPlay of the station that is already playing restarts it

**File:** `lib/features/playback/engine/state_machine.dart:792-798, 892-942`

**Issue (carried forward):** Tapping the current station again, or a car re-sending `playFromMediaId`, drops the audio and reconnects.

**Fix:** If this is not intended, treat a UserPlay of the same station and start stream while Playing or Buffering as a no-op.

### IN-10: Release signing properties are fragile for some passwords

**Files:** `android/app/build.gradle.kts:18`, `.github/workflows/release.yml:77-84`

**Issue (carried forward):** `Properties.load(InputStream)` decodes the file as ISO-8859-1 and trims leading whitespace. Only the store password is checked early.

**Fix:** Load with `InputStreamReader(it, Charsets.UTF_8)`, and check the key password too (for example, run `keytool -certreq -keypass:env KEY_PASS` against the alias).

### IN-12: Project instructions still state minSdk 24

**File:** `.claude/CLAUDE.md:58, 130, 210`

**Issue (carried forward):** The generated CLAUDE.md stack section still says "minSdk 24 (Android 7.0)" and "sets the app floor". The Gradle value and the CI gates are 26 (owner decision 2026-11-29).

**Fix:** Regenerate CLAUDE.md from the updated STACK.md, or change the three rows to say minSdk 26 by owner decision, with 24 as the stack floor.

### IN-13: `NowPlaying.artist` and `NowPlaying.title` are not read anywhere in `lib/`

**Files:** `lib/features/playback/domain/now_playing.dart:11-18`, `lib/features/playback/engine/media_session_mapping.dart:73-74`

**Issue (carried forward):** The media item uses only `nowPlaying.text`. The split fields are parsed and compared for equality, but only tests use them.

**Fix:** Keep the fields if Phase 3 will show artist and title separately, and add a doc line saying so. Otherwise drop them from the model and the parser.

### IN-14 (new): The CR-01 "gainAfterPause while ducked" row is now unreachable, but the code and tests still say every Load re-activates audio_session

**Files:**
- `lib/features/playback/engine/state_machine.dart:1474-1481, 1498-1503`
- `lib/features/playback/engine/audio_session_port_impl.dart:68-70`
- `test/features/playback/engine/radio_audio_handler_test.dart:2269-2291` (comment at 2277-2278)
- `test/features/playback/engine/state_machine_test.dart:2201-2203, 2238`

**Issue:** The CR-01 row needs a new `setActive(true)` between a duck and its end, because that call rebuilds the Dart focus closure with `ducked = false`. Since 01-16, the engine sends a `RequestFocus` only in two cases:
- `focusHeld` is false. That happens in Paused, Idle and Error, where `ducked` is always false, or in Connecting while the answer is pending, where no duck can arrive because no request is registered yet.
- A user start from Interrupted. Its `ReleaseFocus` makes `_restoreVolumeOnRelease` clear `ducked` in the same transition.

So the row is dead code. The doc comment gives "a start from Interrupted" as an example that reaches it, and that is wrong. The handler and reducer tests still describe a reload that "re-activates audio_session (just_audio's play())", which no longer happens. These tests now check a defence row against a scenario that the device cannot produce. A later reader may keep the stale comments or "fix" code to match them.

**Fix:** Keep the row as defence in depth if you want, but change the comments to say it is unreachable since 01-16. Retitle or drop the reload-based CR-01 tests, keeping one reducer test for the row itself.

### IN-15 (new): `FakeAudioSessionPort` gaps: the throw path never stores a request, and focus and noisy events can be emitted when no focus is held

**File:** `test/support/fakes.dart:343-379`; affected test `test/features/playback/engine/radio_audio_handler_test.dart:2669-2689`

**Issue:** The fake models the stored-request rule correctly, but it differs from audio_session 0.2.4 in three ways:
1. `activateError` is thrown before `_requestCached` is set. In the plugin, a native exception after `audioFocusRequest = builder.build()` (`AndroidAudioManager.kt:362-364`) leaves the request stored. In "a focus request that throws is handled as a refusal", the check `expect(session.requestCached, isFalse)` therefore always passes. `releaseCalls >= 1` is also satisfied by `_pause`'s `ReleaseFocus`. As a result, the test does not prove that the handler releases *inside* the command, which is what protects a queued second press after a throw.
2. `emitFocus` and `emitNoisy` deliver events even when no request is stored or granted. In the plugin, focus callbacks exist only for a stored request, and the noisy receiver exists only after a grant (`:366-368, 375`). No test can catch a change that leaves an active state without a registered receiver.
3. The plugin's Dart side replaces the focus closure on every `activate()`, which resets its duck flag (`core.dart:243-282`). The fake does not model this, so CR-01-style sequences cannot be checked against the fake.

**Fix:** For (1), store the request before checking `activateError`, so the throw test proves the in-command release:
```dart
if (_requestCached) return true;
_requestCached = true;
androidRequests++;
final error = activateError;
if (error != null) throw error;
_granted = grantFocus;
return _granted;
```
For (2), either assert `holdsFocus` in `emitFocus` and `emitNoisy`, or add a `strict` flag that drops events when no focus is held, and use it in the CR-02 group.

### IN-16 (new): After the plugin abandons focus itself on AUDIOFOCUS_LOSS, `focusHeld` stays true until the queued `permanentLoss` is reduced, so a start reduced in that window loads with no focus

**Files:** `lib/features/playback/engine/state_machine.dart:906-907, 933-935`; plugin `AndroidAudioManager.kt:353`

**Issue:** On AUDIOFOCUS_LOSS the plugin calls `abandonAudioFocus()` on the main thread before Dart sees the event. Consider a `UserPlay` (a station tap, a car `playFromMediaId`, or skip) that is queued before the resulting `FocusChanged(permanentLoss)`. `_start` sees `focusHeld: true` and resolves and loads without asking Android. The radio briefly plays alongside the other media app while holding no focus. Then `permanentLoss` is reduced in Connecting and pauses it. The outcome, Paused, is acceptable. The window is a few milliseconds, and the transition is self-correcting.

This is the only remaining way for a Load to run with no focus held. It is recorded so that later changes keep the "permanentLoss always pauses from any active state" rule. Without that rule, this race would become a lasting CR-02-style leak.

**Fix:** None is needed now. Optionally, add a reducer comment at `_focusChanged`'s `permanentLoss` row noting that it also corrects a stale `focusHeld`, plus a reducer test: Playing, then UserPlay(B), then permanentLoss, ending Paused with `focusHeld` false.

---

_Reviewed: 2026-12-13T13:51:53Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
