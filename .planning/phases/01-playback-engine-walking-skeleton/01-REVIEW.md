---
phase: 01-playback-engine-walking-skeleton
reviewed: 2026-11-30T04:39:27Z
depth: standard
files_reviewed: 11
files_reviewed_list:
  - .github/workflows/ci.yml
  - .github/workflows/release.yml
  - android/app/build.gradle.kts
  - docs/RELEASE-SIGNING.md
  - lib/features/playback/engine/audio_session_port_impl.dart
  - lib/features/playback/engine/media_session_mapping.dart
  - lib/features/playback/engine/radio_audio_handler.dart
  - lib/features/playback/engine/state_machine.dart
  - test/features/playback/engine/media_session_mapping_test.dart
  - test/features/playback/engine/radio_audio_handler_test.dart
  - test/features/playback/engine/state_machine_test.dart
findings:
  critical: 1
  warning: 6
  info: 12
  total: 19
status: issues_found
---

# Phase 01: Code Review Report (re-review after gap closure 01-14 and 01-15)

**Reviewed:** 2026-11-30T04:39:27Z
**Depth:** standard
**Files Reviewed:** 11 (the diff `e62fd86..HEAD`; all prior findings were re-checked against current code)
**Status:** issues_found

## Summary

This is a re-review after gap-closure plans 01-14 and 01-15. The prior full-phase review (commit e62fd86, 54 files) is replaced by this file, which gives the complete current picture for phase 01.

- **01-14, CR-01 (duck restore after reload).** Fixed by 616a321, with tests in 3041a73. In `_focusChanged`, a `gainAfterPause` outside Interrupted now ends a duck in progress: one `SetVolume(1.0)`, with no status change, no generation change and no Load or Resolve. I checked whether this row can start playback or fight the call-resume path, and it cannot:
  - In Paused, Idle and PlaybackError, `ducked` is always false, because every transition that releases focus clears it in `_restoreVolumeOnRelease`.
  - In Interrupted, the earlier `status is Interrupted` branch still wins.
  - Against the plugin sources, the native `requestAudioFocus` keeps the original request, so Android's eventual GAIN reaches the rebuilt Dart closure as `(end, pause)`. just_audio re-applies the stored 0.3 volume to each new native platform, so the restore is needed and correct.
  - I also confirmed that `AudioSessionConfiguration.music()` sets no `androidWillPauseWhenDucked`.
- **01-14, minSdk 24→26.** The change is consistent across Gradle, both workflows and the owner guide. Both aapt2 gates use `grep -qxE "(sdkVersion|minSdkVersion):'26'"` with a whole-line match, and both workflows run under `shell: bash`, which GitHub runs as `bash -eo pipefail`. So a missing aapt2 binary or a different level fails the step and cannot pass it by accident. The release.yml diff touches only a comment and the PLAT-01 step; no line that handles a secret changed.
- **01-15, G-01-6 (title held before ready).** `_pendingIcy` is cleared in `_apply` on every generation change. Pause, stop, a new station, a failed candidate, a stream fallback, a reconnect and Interrupted all bump the generation, so a held title cannot survive any of them. The replay runs through `_onIcyTitle`, so the generation guard and the sanitiser still apply.
  - The claim "the held title cannot be the previous source's" holds. just_audio 0.10.6 cancels the old platform's event subscription before it disposes the platform (`_setPlatformActive` → `setPlatform`), and the adapter sets `_generation` only after `await stop()`.
  - The ready snapshot redraws the notification only once. The replay publishes a Connecting item, which `sameMediaItem` drops, and then the Playing publish carries the title.
  - The three engine test files pass locally (332 tests).
- **What is still open.** I found one new way for a now-playing value to leak across a fallback (IN-11). It is narrow and needs a race.
- **Escalated finding.** Re-checking WR-01 against `AndroidAudioManager.kt` showed it is worse than reported. After one denied focus request, audio_session reports every later request as granted, so the engine's next Load plays the radio over a phone call while holding no focus at all. It is now **CR-02** (formerly WR-01).

### Status of prior findings

| ID | Status | Evidence |
|---|---|---|
| CR-01 | **resolved** by 616a321 (test 3041a73) | `state_machine.dart:1372-1377`; handler test "a reload during a navigation prompt …" and reducer tests "… while ducked + gainAfterPause …". The engine-owned activation proposed as the root fix was not done, so CR-02 remains. |
| WR-01 | **escalated → CR-02** | See CR-02 |
| WR-02 | open, unchanged | `state_machine.dart:1391-1414` |
| WR-03 | open, unchanged | `stream_resolver.dart` not modified since e62fd86 |
| WR-04 | open, unchanged | `bootstrap.dart:43` still awaits `ensureFirstLaunchAt()` with no try/catch |
| WR-05 | open, unchanged | `connectivity_port_impl.dart` not modified |
| WR-06 | open, unchanged | `release.yml` still has no analyze/test/codegen step before signing |
| WR-07 | open, unchanged | `just_audio_stream_player.dart:103` |
| IN-01 | **resolved** by b111cec (tests 17eddf4, 0aad04c) | `radio_audio_handler.dart:567-581, 611-616` |
| IN-02 … IN-10 | open, unchanged | Files/lines re-checked; not touched by the diff |

## Narrative Findings (AI reviewer)

## Critical Issues

### CR-02 (formerly WR-01, escalated): After a denied focus request, audio_session reports every later request as granted, so the next Load plays the radio over a phone call with no focus held

**Files:**
- `lib/features/playback/engine/just_audio_stream_player.dart:19, 103` (`handleAudioSessionActivation: true`, `play()` on every Load)
- `lib/features/playback/engine/state_machine.dart:1026-1029, 1046-1123` (connect timeout → `_nextCandidate` / `_nextStream` → another Load)
- Plugin: `audio_session-0.2.4/android/.../AndroidAudioManager.kt:345-369`; `just_audio-0.10.6/lib/just_audio.dart:1097-1120`

**Issue:** `requestAudioFocus` stores `audioFocusRequest = builder.build()` **before** it asks Android and never clears it when the request is denied. Every later call then hits `if (audioFocusRequest != null) return true` and never asks Android again. Only `abandonAudioFocus` clears it. Here is the sequence when the user, a Bluetooth or steering-wheel PLAY, or a car's `playFromMediaId` starts a station while a call holds focus:

1. UserPlay → Connecting → Load → `play()` → `setActive(true)` → denied. just_audio reverts `playing` to false and nothing loads. The engine gets no event.
2. After 10 s the connect timer moves to the next candidate or stream. `load()` → `play()` → `setActive(true)` → the native side returns **true** from the stale request → ExoPlayer starts. **The radio plays over the phone call.**
3. The app holds no focus. Android has no listener registered for it, so no transientLoss, permanentLoss or gain will ever arrive. When another media app starts later, both play at once. Navigation prompts never duck the radio, not even through framework ducking, because the app is not in the focus stack.

This breaks the PLAY-05/PLAY-10 call behaviour, and the hands-free car case makes it plausible: pressing play on the steering wheel during a call. No unit test can catch it, because the fake session never denies a request.

**Fix:** Make the engine the only owner of activation and treat a denial as an event, as the CR-01 fix originally proposed:
```dart
// just_audio_stream_player.dart
AudioPlayer(..., handleInterruptions: false, handleAudioSessionActivation: false, ...)

// ports.dart
abstract interface class AudioSessionPort {
  Future<bool> activate();   // session.setActive(true)
  Future<void> release();
  ...
}

// state_machine.dart: new command, issued by _start only when focus is not held
final class RequestFocus extends EngineCommand { const RequestFocus(); }

// handler
case RequestFocus():
  final granted = await _session.activate();
  if (!granted) {
    // Clear audio_session's stale native request so the next activate() really asks.
    await _session.release();
    unawaited(_dispatch(const FocusDenied()));
  }
```
Reduce `FocusDenied` to Paused with a dedicated error kind, or to Interrupted waiting for a gain. Never feed it into stream rotation. Add a handler test with a fake session whose `activate()` returns false, and assert that no Load runs.

## Warnings

### WR-02: Interrupted has no upper bound, so the foreground service and a partial wake lock can be held indefinitely

**Files:** `lib/features/playback/engine/state_machine.dart:1391-1414`, `lib/features/playback/engine/media_session_mapping.dart:26-28`

**Issue (carried forward, unchanged):** Interrupted reports `playing: true`, so audio_service keeps the foreground service and its `PARTIAL_WAKE_LOCK`. No timer runs in Interrupted, and only a gain, a user command, a permanent loss or becoming noisy leaves it. Some apps hold transient focus and never abandon it: voice assistants, some VoIP apps, or an app in a bad state. In that case the phone holds a CPU wake lock forever while nothing plays. That breaks the CLAUDE.md battery rule.

**Fix:** On entering Interrupted, arm `StartTimer(TimerKind.maxInterruption, Duration(minutes: 30), generation)`. When it fires in Interrupted, go to Paused with `_stopEverything`.

### WR-03: The resolver never lets ExoPlayer try an `unknown` URL that is live audio without an `audio/*` Content-Type

**File:** `lib/features/playback/engine/resolver/stream_resolver.dart:206-214, 258-264, 310-314`

**Issue (carried forward, unchanged):** For `StreamKind.unknown`, the resolver reads any non-`audio/*` body as a playlist, so these URLs are never handed to ExoPlayer:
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

**Issue (carried forward, unchanged):** The debounce keeps only the last raw result and compares only transport-type sets. Wi-Fi A → none → Wi-Fi B within 500 ms, or a same-type handover, produces no `ConnectivityChanged`. Recovery then waits for the buffer to drain plus the 8 s stall watchdog, which can exceed the ~10 s target.

**Fix:** Latch "went offline during this window". When the window settles online and the latch is set, report `networkChanged: true`.

### WR-06: The release workflow signs and publishes artifacts without running analyze, test or the codegen check

**File:** `.github/workflows/release.yml:92-99`

**Issue (carried forward, unchanged by 43007f7, which only changed the SDK gate and a comment):** Any `v*` tag or a `workflow_dispatch` from any branch goes straight from `pub get` to a signed AAB/APK. Nothing ties it to a green `ci.yml` run.

**Fix:** Make `ci.yml`'s `analyze-test` job reusable (`on: workflow_call`). In release.yml add `checks: uses: ./.github/workflows/ci.yml` and `build: needs: checks`. Restrict dispatch with `if: startsWith(github.ref, 'refs/tags/') || github.ref == 'refs/heads/main'`.

### WR-07: `unawaited(_player.play())` can surface as an uncaught async error

**File:** `lib/features/playback/engine/just_audio_stream_player.dart:103`

**Issue (carried forward, unchanged):** `play()` completes with an error when the platform `play` call throws (just_audio.dart:1147-1155). The future is unawaited and has no handler, so the error goes to the zone's uncaught handler.

**Fix:**
```dart
unawaited(_player.play().catchError((Object _) {
  // Failures are reported through errorStream (PlayerFailed).
}));
```

## Info

### IN-02: `errorMessage` exposes an untranslated enum name to the system media UI

**File:** `lib/features/playback/engine/media_session_mapping.dart:43-46`

**Issue (carried forward):** `PlaybackError.kind.name` is set as the session's error message, which some OEM media controls display.

**Fix:** Pass a localised string through `EngineStrings`, or leave the field null until Phase 4.

### IN-03: The ICY sanitiser misses some invisible and bidi format characters

**File:** `lib/core/text/sanitize.dart:36-40`

**Issue (carried forward):** These characters are not removed: U+200E/U+200F/U+061C, U+200B–U+200D, U+FEFF and U+2028/U+2029. This matters more now: since G-01-6, the whole ICY line goes into `MediaItem.artist`, which car displays and AVRCP show.

**Fix:** Strip the Unicode `Cf` category (except ZWJ inside emoji) and the line/paragraph separators.

### IN-04: The domain layer imports the engine layer

**File:** `lib/features/playback/domain/engine_diagnostics.dart:2`

**Issue (carried forward):** `import '../engine/ports.dart' show PlayableKind;` reverses the domain→engine direction.

**Fix:** Move `PlayableKind` into `domain/`.

### IN-05: The exported MediaBrowserService accepts any caller

**Files:** `android/app/src/main/AndroidManifest.xml:39-47`, `lib/features/playback/engine/radio_audio_handler.dart:285-295`

**Issue (carried forward):** Any installed app can send play/pause/`playFromMediaId` and read the last station.

**Fix:** In v1.1, validate callers (package allow-list or platform signature) for anything beyond the recent root.

### IN-06: Player failure codes are ignored, so decoder or format failures are reported as `allStreamsFailed`

**File:** `lib/features/playback/engine/state_machine.dart:1003-1011`

**Issue (carried forward):** `_playerFailed` always calls `_nextCandidate(formatFailure: false)`.

**Fix:** Map ExoPlayer source-format error codes to `formatFailure: true`.

### IN-07: The mini-player region label says "Now playing" in Paused and Error

**Files:** `lib/l10n/app_en.arb:61`, `lib/l10n/app_bg.arb:16`, `lib/features/playback/presentation/mini_player.dart:39`

**Issue (carried forward):** TalkBack announces "Now playing: X" / "Сега звучи: X" while the station is paused or has failed.

**Fix:** Use a neutral label such as "Player: {station}" / "Плейър: {station}".

### IN-08: The shared, mutable `playContext` leaks into external `playFromMediaId` calls

**Files:** `lib/features/playback/engine/radio_audio_handler.dart:184, 233-239`, `lib/features/playback/engine/audio_service_engine.dart:50`

**Issue (carried forward):** A car or system-UI `playFromMediaId` uses whatever list the phone UI last set.

**Fix:** Pass the context explicitly for phone-UI starts, and use `PlayContext.single()` for external callers.

### IN-09: A UserPlay of the station that is already playing restarts it

**File:** `lib/features/playback/engine/state_machine.dart:722-728, 811-852`

**Issue (carried forward):** Tapping the current station again, or a car re-sending `playFromMediaId`, drops the audio and reconnects.

**Fix:** If this is not intended, treat a UserPlay of the same station and start stream while Playing or Buffering as a no-op.

### IN-10: Release signing properties are fragile for some passwords

**Files:** `android/app/build.gradle.kts:18`, `.github/workflows/release.yml:77-84`

**Issue (carried forward):** `Properties.load(InputStream)` decodes ISO-8859-1 and trims leading whitespace, and only the store password is checked early.

**Fix:** Load with `InputStreamReader(it, Charsets.UTF_8)`, and check the key password too (for example `keytool -certreq -keypass:env KEY_PASS` against the alias).

### IN-11 (new): The held-title replay can set `_nowPlaying` while the reducer is still Connecting, and a Connecting→Connecting fallback does not clear it

**Files:** `lib/features/playback/engine/radio_audio_handler.dart:567-591`, `lib/features/playback/engine/state_machine.dart:1046-1067, 1101-1122`

**Issue:** `_onSnapshot` replays `_pendingIcy` into `_setNowPlaying` **before** `PlayerStateChanged(ready)` is reduced. The replay is keyed only on `snapshot.state == ready` and ignores `playing`. If that event does not reach Playing, `_nowPlaying` keeps generation N's title while the reducer is still Connecting. Two cases cause that:
- The snapshot is `ready` with `playing: false`.
- The queue is busy, for example awaiting a duck's `SetVolume`, and a `TimerFired(connect, N)` queued ahead of it fails over first.

`_nextCandidate` and `_nextStream` emit no `ClearNowPlaying`; only `_start`, `_reconnect`, `_reloadNow`, `_interrupt` and `_toError` do. If the next candidate never sends an ICY title, generation N's song is published at Playing(N+1) and stays on the notification indefinitely. That happens with an HLS fallback, or when just_audio's `distinct()` swallows the new platform's leading null. Before 01-15 this needed a title to arrive in the same tiny window; now the replay produces it every time the race happens.

This is unlikely today, because `preload: false` means `ready` follows `playing: true`. It breaks the plan's T-15-01 invariant ("never shows under another load"), though, and any later change that defers `play()` (for example the CR-02 fix) would make it reachable.

**Fix:** Either add `const ClearNowPlaying()` to the command lists of `_nextCandidate` and `_nextStream`, which is idempotent and cheap, or replay only on a ready snapshot that also reports playing:
```dart
if (snapshot.generation == _state.generation &&
    snapshot.state == PlayerProcessingState.ready) {
  _readySeenForGeneration = true;
  final pending = _pendingIcy;
  if (pending != null && snapshot.playing) { _pendingIcy = null; _onIcyTitle(pending); }
}
```

### IN-12 (new): Project instructions still state minSdk 24

**File:** `.claude/CLAUDE.md:58, 130, 210`

**Issue:** 01-14 updated `.planning/research/STACK.md`, the plans and the owner guide to minSdk 26, but the generated CLAUDE.md stack section still says "minSdk 24 (Android 7.0)" and "sets the app floor". Future agents read CLAUDE.md as authoritative and could revert the Gradle value or the CI gates.

**Fix:** Regenerate CLAUDE.md from the updated STACK.md, or edit the three rows to say minSdk 26 by owner decision (2026-11-29), with 24 as the stack floor.

### IN-13 (new): `NowPlaying.artist` and `NowPlaying.title` are no longer read anywhere in `lib/`

**Files:** `lib/features/playback/domain/now_playing.dart:11-18`, `lib/features/playback/engine/media_session_mapping.dart:73-74`

**Issue:** Since b111cec the media item uses only `nowPlaying.text`. The split fields are parsed and compared for equality but used only by tests. That is harmless, but it is dead data until a Phase 3 UI needs it.

**Fix:** Keep the fields if Phase 3 will show artist and title separately, and add a doc line saying so. Otherwise drop them from the model and the parser.

---

_Reviewed: 2026-11-30T04:39:27Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
