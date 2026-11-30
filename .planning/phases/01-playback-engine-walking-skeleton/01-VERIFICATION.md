---
phase: 01-playback-engine-walking-skeleton
verified: 2026-11-30T04:46:07Z
status: gaps_found
score: 39/42 must-haves verified
covered_files: [".github/workflows/ci.yml",".github/workflows/release.yml",".gitignore",".planning/REQUIREMENTS.md",".planning/ROADMAP.md",".planning/phases/01-playback-engine-walking-skeleton/01-01-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-01-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-02-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-02-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-03-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-03-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-04-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-04-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-05-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-05-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-06-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-06-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-07-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-07-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-08-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-08-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-09-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-09-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-10-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-10-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-11-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-11-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-12-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-12-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-13-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-13-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-14-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-14-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-15-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-15-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/SKELETON.md",".planning/research/STACK.md","analysis_options.yaml","android/app/build.gradle.kts","android/app/src/main/AndroidManifest.xml","android/app/src/main/kotlin/bg/izk/radio/MainActivity.kt","android/app/src/main/res/drawable/ic_stat_radio.xml","android/app/src/main/res/drawable/launch_background.xml","android/app/src/main/res/raw/keep.xml","android/app/src/main/res/xml/network_security_config.xml","docs/RELEASE-SIGNING.md","lib/app/app.dart","lib/app/bootstrap.dart","lib/app/home_screen.dart","lib/core/network/app_http_client.dart","lib/core/network/media_http_client.dart","lib/core/network/user_agent.dart","lib/core/settings/settings_repository.dart","lib/core/text/cp1251.dart","lib/core/text/icy_charset.dart","lib/core/text/sanitize.dart","lib/features/catalog/application/catalog_providers.dart","lib/features/catalog/data/debug_stations.dart","lib/features/catalog/data/phase1_stations.dart","lib/features/catalog/data/station_directory.dart","lib/features/catalog/domain/station.dart","lib/features/playback/application/playback_providers.dart","lib/features/playback/domain/audio_engine.dart","lib/features/playback/domain/engine_diagnostics.dart","lib/features/playback/domain/engine_strings.dart","lib/features/playback/domain/media_id.dart","lib/features/playback/domain/now_playing.dart","lib/features/playback/domain/play_context.dart","lib/features/playback/domain/playback_status.dart","lib/features/playback/domain/retry_budget.dart","lib/features/playback/engine/audio_service_engine.dart","lib/features/playback/engine/audio_session_port_impl.dart","lib/features/playback/engine/connectivity_port_impl.dart","lib/features/playback/engine/icy/now_playing_parser.dart","lib/features/playback/engine/just_audio_stream_player.dart","lib/features/playback/engine/media_session_mapping.dart","lib/features/playback/engine/ports.dart","lib/features/playback/engine/radio_audio_handler.dart","lib/features/playback/engine/reconnect_policy.dart","lib/features/playback/engine/resolver/m3u_parser.dart","lib/features/playback/engine/resolver/playlist_text.dart","lib/features/playback/engine/resolver/pls_parser.dart","lib/features/playback/engine/resolver/stream_resolver.dart","lib/features/playback/engine/state_machine.dart","lib/features/playback/engine/wifi_lock_channel.dart","lib/features/playback/presentation/debug_panel.dart","lib/features/playback/presentation/mini_player.dart","lib/features/playback/presentation/state_label.dart","lib/l10n/app_bg.arb","lib/l10n/app_en.arb","lib/l10n/app_localizations.dart","lib/l10n/app_localizations_bg.dart","lib/l10n/app_localizations_en.dart","lib/main.dart","pubspec.lock","pubspec.yaml","test/app/tracer_e2e_test.dart","test/core/network/http_clients_test.dart","test/core/settings/settings_repository_test.dart","test/core/text/cp1251_test.dart","test/core/text/sanitize_test.dart","test/features/catalog/phase1_stations_test.dart","test/features/catalog/station_test.dart","test/features/playback/domain/media_id_test.dart","test/features/playback/engine/audio_session_port_impl_test.dart","test/features/playback/engine/connectivity_port_impl_test.dart","test/features/playback/engine/icy/now_playing_parser_test.dart","test/features/playback/engine/media_session_mapping_test.dart","test/features/playback/engine/radio_audio_handler_test.dart","test/features/playback/engine/reconnect_policy_test.dart","test/features/playback/engine/resolver/playlist_parsers_test.dart","test/features/playback/engine/resolver/stream_resolver_test.dart","test/features/playback/engine/state_machine_test.dart","test/features/playback/engine/wifi_lock_channel_test.dart","test/features/playback/presentation/debug_panel_test.dart","test/features/playback/presentation/mini_player_test.dart","test/support/fakes.dart"]
covered_digest: "v1:sha256:fdb99e16499eb4d96d6a70359afc95cc889a056d0bcb08c680dc6607072b8549"
behavior_unverified: 0
overrides_applied: 1
overrides:
  - must_have: "In a release build the stations together cover MP3, AAC+, HLS including non-.m3u8, a .pls/.m3u playlist URL, a plain http:// stream and a windows-1251 station"
    reason: "D-02/D-03 owner decision 2026-09-25 (option-a/option-c): no official .pls/.m3u, non-.m3u8 HLS or verified cp1251 endpoint exists for the chosen stations, and D-03 forbids substitutes. The capability is covered by resolver, sniff and cp1251 golden tests and the debug HLS-sniff station; release coverage moves to the Phase 2 catalogue."
    accepted_by: "owner (ifchy)"
    accepted_at: "2026-09-26T05:23:16Z"
re_verification:
  previous_status: gaps_found
  previous_score: 24/30
  gaps_closed:
    - "A navigation prompt lowers (ducks) the radio volume and restores it afterwards without stopping playback, also when a reload happens during the prompt (CR-01; closed by 01-14: minSdk 26 plus the gainAfterPause-while-ducked reducer row, tests 3041a73 RED / 616a321 GREEN)"
    - "SC1 release format matrix (closed by the accepted owner override and the 2026-09-26 amendment of ROADMAP SC1)"
  gaps_remaining: []
  new_gaps:
    - "CR-02 (review escalation of prior WR-01): a denied focus request is cached by audio_session 0.2.4, so play pressed during a phone call plays over the call and leaves the app with no audio focus"
  regressions: []
gaps:
  - truth: "A phone call pauses the radio and it resumes by itself at the live edge after hang-up, and other media apps pause it (ROADMAP SC4 'A phone call with the screen off pauses the radio'; PLAY-05 'pauses for phone calls and other apps'; 01-13 truths)"
    status: partial
    reason: "CR-02, confirmed against the pinned plugin sources. The normal path works (the radio is playing, a call arrives, it goes to Interrupted and resumes; owner UAT test 13 passed). The failing path starts when playback is requested while a call holds audio focus: a tap in the app, a Bluetooth or steering-wheel PLAY, or a car's playFromMediaId. (1) JustAudioStreamPlayer.load() calls play() on every Load (just_audio_stream_player.dart:103), and with handleAudioSessionActivation: true (line 19) just_audio's play() calls AudioSession.setActive(true) (just_audio.dart:1098). (2) audio_session 0.2.4 AndroidAudioManager.kt:346-364 stores audioFocusRequest = builder.build() before asking Android and never clears it on AUDIOFOCUS_REQUEST_FAILED; every later requestAudioFocus returns true at line 347 without asking Android. Only abandonAudioFocus clears it. (3) The first play is denied, so just_audio reverts playing to false and loads nothing. The engine gets no event. (4) After 10 s, TimerFired(connect) in Connecting runs _nextCandidate (state_machine.dart:1025), which issues another Load. Its play() gets the stale true, and ExoPlayer starts: the radio plays over the call. (5) Android never registered the listener, so for the rest of the session (until a pause, stop or error runs ReleaseFocus and abandons the stale request), no transientLoss, permanentLoss or duck ever arrives. A later phone call does not pause the radio, another media app plays on top of it, and navigation prompts are neither framework-ducked nor app-ducked. ExoPlayer's own focus handling is off (AudioPlayer.java:355/387/818 pass false), so nothing else catches it. No unit test can see this, because FakeAudioSessionPort never denies a request, and no device repro exists yet. This is the 'undeclared precondition' the previous report flagged as coincidental reliance on truth 11. It is now shown to fail."
    artifacts:
      - path: "lib/features/playback/engine/just_audio_stream_player.dart"
        issue: "handleAudioSessionActivation: true (line 19) plus unawaited(_player.play()) on every load (line 103) makes just_audio re-request focus on every Load, and a denial is invisible to the engine"
      - path: "lib/features/playback/engine/state_machine.dart"
        issue: "Connect timeout -> _nextCandidate/_nextStream issues a fresh Load after a silent focus denial (lines 1025-1029), which audio_session then reports as granted"
      - path: "lib/features/playback/engine/ports.dart"
        issue: "AudioSessionPort has release() but no activate(); the engine cannot learn that focus was denied"
      - path: "test/support/fakes.dart"
        issue: "FakeAudioSessionPort cannot model a denied request, so no handler test covers play-during-call"
    missing:
      - "Make the engine the single owner of session activation: AudioPlayer(handleAudioSessionActivation: false), AudioSessionPort.activate() returning the grant, a RequestFocus command issued by _start before Resolve/Load (REVIEW CR-02 fix)"
      - "On a denial, call release() at once so audio_session's stale request is cleared, and dispatch a FocusDenied event that never enters stream rotation (reduce to Paused with a dedicated error kind, or to Interrupted waiting for a gain)"
      - "Add a reducer test and a handler test with a fake session whose activate() returns false: no Load runs, no audio starts, and a later activate() really asks again"
      - "Owner device check: start a station from the app (and, if possible, a BT/steering-wheel PLAY) during a call; expect no audio over the call; after hang-up and a normal start, a second call must still pause the radio"
advisory:
  - finding: "IN-11: the held-title replay in _onSnapshot sets _nowPlaying before PlayerStateChanged(ready) is reduced. If a TimerFired(connect, N) is queued ahead of it, or the ready snapshot reports playing:false, a Connecting->Connecting fallback (_nextCandidate/_nextStream emit no ClearNowPlaying) can carry generation N's title into Playing(N+1)"
    category: other
    reason: "Raised by 01-REVIEW.md as Info. It needs a race at the 10 s connect boundary, or a ready-without-playing snapshot that preload:false makes unlikely. The leaked title belongs to the same station (a fallback, not a station switch), so STRM-05's 'no stale title after switching stations' still holds. Resolve by adding ClearNowPlaying to _nextCandidate/_nextStream, or replaying only on ready && playing. This becomes reachable once the CR-02 fix defers play()."
    evidence_status: "none provided: no test or reproduction shows the race; review reasoning only"
behavior_unverified_items: []
coincidental_reliance_items: []
human_verification:
  - test: "API 26 install (01-14 human-check, replaces UAT test 17): run `flutter run --release` on an Android 8.0 emulator and tap БГ Радио. After the PR is open, confirm that CI job release-apk-checks is green and that its log prints minSdkVersion:'26' / targetSdkVersion:'36'"
    expected: "The app installs, launches and plays on Android 8.0, and the CI badging step passes"
    why_human: "Needs an emulator image, and the CI result exists only after the push"
  - test: "UAT test 6 re-run (G-01-6, 01-15): in a release build, start Радио 1 or БГ Радио in the middle of a song. Check the notification shade, the lock-screen card (where shown) and the mini-player. Then switch to Хоризонт (HLS)"
    expected: "Within about a second of audio starting, 'Artist - Title' shows in correct Cyrillic under the station name, and the title stays the station name. After the switch, the previous song disappears and Хоризонт shows only the station name"
    why_human: "Real ICY senders, Media3's event order on a device and OEM rendering of the second line"
  - test: "G-01-3 lock-screen controls: run `adb shell settings get secure media_controls_lock_screen` on the Hammer Iron 6 and enable 'Show media on lock screen'. Check that face unlock does not skip the keyguard. Re-test on a near-stock Android 13-15 phone"
    expected: "Lock-screen pause/play/stop work wherever other players show lock-screen controls"
    why_human: "Device setting or OEM skin; no code fix is pending"
  - test: "SC2/PLAT-03 on the named OEMs: 60 min screen-off on a Xiaomi and on a Samsung phone, on Wi-Fi and on 4G. Also record the FGS background-playback video"
    expected: "No dropout and no OS kill. UAT test 4 passed on the owner's phone, but the requirement names Xiaomi and Samsung"
    why_human: "OEM power management"
  - test: "UAT tests 8 and 14 (blocked: no hardware): play/pause and next/previous from wired headset, Bluetooth headset and car Bluetooth; unplug wired and disconnect Bluetooth while playing"
    expected: "Buttons control playback and step through the list. Unplug or disconnect pauses and stays paused, with no switch to the speaker"
    why_human: "Hardware buttons and audio routes (PLAY-03, PLAY-06)"
  - test: "UAT test 7 TalkBack (untested): Bulgarian phone, TalkBack on, every mini-player control and state change"
    expected: "Every control and every state label is announced"
    why_human: "Screen-reader behaviour"
  - test: "Prohibition review, carried forward: (a) 01-05 judgment tier: the owner confirms every shipped URL is the station's own official stream; (b) 01-11 test tier, flagged fail-closed: accept the 50-entry in-memory diagnostics ring buffer in release builds, or gate RadioAudioHandler._log behind !kReleaseMode"
    expected: "An explicit owner disposition for each"
    why_human: "Judgment-tier prohibition, plus a test-tier prohibition with no wired enforcement"
---

# Phase 1: Playback Engine & Walking Skeleton Verification Report

**Phase Goal:** As a listener in Bulgaria, I want to start a Bulgarian station on my Android phone and have it keep playing on its own through screen-off, calls, headphone changes, network switches and dead primary streams, with live audio, correct Cyrillic now-playing and working media controls, so that I can listen without having to babysit the app.
**Verified:** 2026-11-30T04:46:07Z
**Status:** gaps_found
**Re-verification:** Yes, after gap closure plans 01-14 and 01-15. Both previous gaps are closed. One new gap, CR-02, is confirmed.

MVP mode: ROADMAP marks the phase `**Mode:** mvp`, and the goal is now a valid user story (`user-story.validate`: valid, outcome "I can listen without having to babysit the app"). The discrepancy noted last time is resolved.

## User Flow Coverage

| Step | Expected | Evidence | Status |
|------|----------|----------|--------|
| Open app | 5 stations, BG UI, no ТЕСТ entries | `home_screen.dart`, `phase1_stations.dart`; UAT 1 pass (rc.4 release APK) | ✓ |
| Start a station | Audio within ~3 s, notification shows the station | tap → `audioEngineProvider.play` → handler `playFromMediaId`; tracer_e2e; UAT 2 and 5 pass | ✓ |
| Control without opening the app | Notification and lock-screen controls | Notification ✓ (UAT 3). Lock screen: G-01-3 device check pending (diagnosed as not an app defect) | ? human |
| Screen off, background | Keeps playing 60 min | FGS table, Wi-Fi lock; UAT 4 pass on the owner phone; Xiaomi/Samsung not yet run | ✓ / ? OEMs |
| Network switches, dead primary | Back within ~10 s; fallback plays; bounded budget | reducer and handler groups; UAT 11, 12, 16 pass | ✓ |
| Calls | Call pauses, resumes after hang-up | Normal path ✓ (UAT 13). **Play pressed during a call plays over the call and leaves the app without focus (CR-02)** | ✗ partial |
| Navigation prompts | Duck, then restore | CR-01 closed (minSdk 26 + reducer row + tests); UAT 13 pass | ✓ |
| Headphone changes | Unplug or BT disconnect pauses | `BecomingNoisy` → `_pause`, tests pass; UAT 14 blocked (no hardware) | ✓ code / ? device |
| Cyrillic now-playing | Full line, at once, never stale | 01-15: artist = full line, held pre-ready title, 14+1 G-01-6 tests pass; UAT 6 re-run pending | ✓ code / ? device |
| Outcome | "Listen without babysitting the app" | Holds on every path the owner tested. It does not hold after a play-during-call (CR-02): from then on the radio ignores calls and other apps until the user pauses or stops | ✗ one gap |

## Goal Achievement

### Observable Truths

Truths 1-30 come from the previous report, re-checked (full checks for the previous gaps, regression checks for the rest). Truths 31-42 are new must-haves from 01-14 and 01-15. Two 01-14 truths merge into existing rows: the badging/Gradle truth into 16, and the reload-during-prompt truth into 12.

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | SC1: in a release build each of the ~5 stations plays | ✓ VERIFIED | UAT 5 pass on the owner phone (rc.4 release APK) |
| 2 | SC1 (original wording): release lineup also covers .pls/.m3u, non-.m3u8 HLS and windows-1251 | PASSED (override) | Override: D-02/D-03 owner decision, accepted by owner (ifchy) on 2026-09-26. ROADMAP SC1 amended the same day; the amended SC1 (MP3, AAC+, .m3u8 HLS, http://) is met |
| 3 | SC1/STRM-05: Cyrillic now-playing, cleared on switch | ✓ VERIFIED | parser + cp1251 goldens; handler "now playing" group; 01-15 G-01-6 tests (14 handler + 1 mapping pass) |
| 4 | SC2/PLAT-03: 60 min screen-off on Xiaomi and Samsung | ? UNCERTAIN (human) | UAT 4 pass on the owner phone; the named OEMs are not yet tested |
| 5 | SC2/PLAY-02/03: controls from notification, lock screen, wired, BT, car BT | ? UNCERTAIN (human) | Notification ✓ (UAT 3). Lock screen: G-01-3 pending. Wired/BT/car: UAT 8 blocked |
| 6 | APP-07: controls work with the notification permission denied | ✓ VERIFIED | Directly observed: UAT 9 pass. No POST_NOTIFICATIONS in the APK badging |
| 7 | SC2/PLAT-06: after Stop no notification, FGS, wake lock, Wi-Fi lock or focus | ✓ VERIFIED | Handler per-state group; UAT 10 dumpsys pass |
| 8 | SC3/PLAY-07: Wi-Fi→4G, airplane mode, drop → audio back at the live edge | ✓ VERIFIED | Reducer/handler connectivity groups; UAT 11 pass |
| 9 | SC3/PLAY-08: a dead primary falls back | ✓ VERIFIED | Rotation tests; UAT 16 pass (debug dead/slow stations) |
| 10 | SC3: retries stop after a bounded budget | ✓ VERIFIED | Budget tests; UAT 12 pass |
| 11 | SC4/PLAY-05/01-13: a call pauses the radio and it resumes after hang-up; another media app pauses it | ✗ FAILED (partial) | Normal path ✓ (focus group, UAT 13). **CR-02**: after a denied request audio_session reports every later request as granted, so a play during a call plays over it and no focus event ever arrives again in that session. See Gaps |
| 12 | SC4/PLAY-05: navigation prompts duck, then restore, also when a reload happens during the prompt (CR-01) | ✓ VERIFIED | `state_machine.dart:1372-1377` gainAfterPause-while-ducked → `[SetVolume(1.0)]`; `--plain-name "CR-01"`: reducer +6, handler +1 pass; RED 3041a73 precedes GREEN 616a321; minSdk 26 removes API 24/25 |
| 13 | SC4/PLAY-06: unplug or BT disconnect pauses and stays paused | ✓ VERIFIED (logic) | "becoming noisy pauses" tests; device check blocked (UAT 14) |
| 14 | SC4/PLAY-11: resume after a 5-min pause is live | ✓ VERIFIED | Fresh Load on resume, no seek; UAT 15 pass |
| 15 | SC4/PLAY-10: nothing restarts playback the user paused or stopped | ✓ VERIFIED | `--plain-name "start nothing"` +27 pass after 01-14. CR-02 does not break this: the audio it starts was requested by a user PLAY |
| 16 | SC5/PLAT-01: installs on Android 8.0 (minSdk 26), targets 36, explicit in Gradle | ✓ VERIFIED | `build.gradle.kts:25,38,40` compileSdk 36 / minSdk 26 / targetSdk 36; `aapt2 dump badging` of `build/app/outputs/flutter-apk/app-release.apk` (built 2026-11-30 06:24, the 01-14 commit time): `minSdkVersion:'26'`, `targetSdkVersion:'36'`. API 26 install is a human item |
| 17 | SC5/PLAT-04: every PR runs analyze and test; stale codegen fails CI | ✓ VERIFIED | ci.yml unchanged apart from the SDK step; orchestrator: analyze clean, 617 tests pass |
| 18 | SC5/PLAT-04: v* tags build a signed AAB/APK and fail closed without secrets | ✓ VERIFIED (workflow) | release.yml diff since 348f240 touches only the badging step and one comment; no secret-handling line changed |
| 19 | SC5: no key or secret in the public repo | ✓ VERIFIED | `git log --all --diff-filter=A` shows no jks/keystore/key.properties/p12/pem/b64 |
| 20 | SC5/APP-06: first-launch date stored once on the first run | ✓ VERIFIED | Unchanged; settings tests; UAT 16 shows the install date |
| 21 | SC5/PLAT-06: no tracking SDK | ✓ VERIFIED | Unchanged; CI deny-list |
| 22 | 01-03: BG/EN UI, accessible mini-player, no seek | ✓ VERIFIED | mini_player_test; UAT 7 language and largest font ok; TalkBack is a human item |
| 23 | 01-07 (amended per G-01-7): Android 11+ media card shows the white radio icon; channel 'Възпроизвеждане' | ✓ VERIFIED | Truth amended in 01-07-PLAN.md:32. G-01-7 diagnosed as expected Android 11+ behaviour; mapping tests pass |
| 24 | 01-04: resolver limits and allow-list; AppHttpClient HTTPS-only | ✓ VERIFIED | Unchanged |
| 25 | 01-05/01-11: no debug stations or panel in release | ✓ VERIFIED | Unchanged; UAT 1 shows no ТЕСТ entries and no bug icon |
| 26 | 01-09/PLAY-03: headset/car next and previous step through the list | ✓ VERIFIED (logic) | Handler next/previous group; device blocked (UAT 8) |
| 27 | 01-10/D-10: one engine-level RetryBudget preset | ✓ VERIFIED | Unchanged |
| 28 | 01-13: Wi-Fi lock only in Connecting, Playing, Buffering, Reconnecting | ✓ VERIFIED | Unchanged |
| 29 | 01-13: another app pauses for good; a swipe while paused ends the service | ✓ VERIFIED (normal path) | permanentLoss → `_pause`; UAT 13 and 10 pass. The CR-02 state (no focus held) is covered by gap 1 |
| 30 | 01-12: offline wait, one fresh connection per outage, connectivity after pause starts nothing | ✓ VERIFIED | Unchanged |
| 31 | 01-14: ci.yml and release.yml fail any APK that is not exactly minSdk 26 / targetSdk 36; neither accepts 24 | ✓ VERIFIED | `ci.yml:161,165`, `release.yml:157`: `grep -qxE "(sdkVersion\|minSdkVersion):'26'"` and `targetSdkVersion:'36'`; no `:'24'` left |
| 32 | 01-14: while ducked in an active state, gainAfterPause gives exactly one SetVolume(1.0), no status, generation, Load or Resolve change | ✓ VERIFIED | Reducer CR-01 tests (4 parametrized + sequence) assert commands, status, generation and `loadsAndResolves == 0` |
| 33 | 01-14: a focus gain outside Interrupted never starts playback | ✓ VERIFIED | "gainAfterPause in an active state with no duck changes nothing (CR-01)"; "start nothing" +27 |
| 34 | 01-14: bootstrap uses AudioSessionConfiguration.music(), which sets no will-pause-when-ducked flag, and nothing in lib/ overrides it | ✓ VERIFIED | `bootstrap.dart:46`; audio_session `core.dart:548-557` music() has no `androidWillPauseWhenDucked` (only speech() sets it); `AndroidAudioManager.kt:359` sets it only when non-null; `grep androidWillPauseWhenDucked lib/` finds nothing |
| 35 | 01-14: owner guide and planning contract say Android 8.0 / minSdk 26; 01-07 truth matches G-01-7 | ✓ VERIFIED | `RELEASE-SIGNING.md:116`; 01-02-PLAN.md:44 amended; SKELETON.md:15; STACK.md:24; 01-07-PLAN.md:32. `.claude/CLAUDE.md` still says min 24 (IN-12): a follow-up, outside this truth's file list |
| 36 | 01-15: a mid-song start shows the song at the first ready snapshot | ✓ VERIFIED | `radio_audio_handler.dart:567-581` replays `_pendingIcy` via `_onIcyTitle` before `_dispatch`; test "a title sent before the load is ready (a mid-song start) shows in full at ready, in a single notification redraw (G-01-6)" passes; mutation proof in 01-15-SUMMARY |
| 37 | 01-15: while Playing, title = station name, artist = displaySubtitle = full line | ✓ VERIFIED | `media_session_mapping.dart:72-74`; mapping test "(G-01-6)" passes, with displayTitle null |
| 38 | 01-15: a held title is discarded on every generation change before ready | ✓ VERIFIED | `_apply` clears `_pendingIcy` with `_readySeenForGeneration` (lines 422-423); other-station, pause and failed-attempt tests pass and failed under mutation |
| 39 | 01-15: a title stamped with an older generation never shows | ✓ VERIFIED | Generation check first in `_onIcyTitle` (line 612); older-generation test passes. IN-11 advisory: a same-station fallback race could carry a title over (unevidenced, see Advisory) |
| 40 | 01-15: latest pre-ready title wins; junk latest shows nothing and never 'null' | ✓ VERIFIED | Latest-wins test plus 5 parametrized junk tests pass |
| 41 | 01-15: a post-ready title shows at once; an unchanged title republishes nothing; ready redraws once | ✓ VERIFIED | Mid-song test (`items` length 1), used-once test, existing dedupe tests |
| 42 | 01-15: non-playing states keep their D-09 state text; only parseIcyTitle output reaches the session | ✓ VERIFIED | `mediaItemFor` else-branch; `_onSnapshot` calls neither `parseIcyTitle` nor `_setNowPlaying` (01-15 awk gate); per-state mapping tests pass |

**Score:** 39/42 truths verified (1 override included; 0 present-but-behavior-unverified). 1 FAILED (partial: CR-02) and 2 UNCERTAIN (owner device).

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/features/playback/engine/state_machine.dart` | CR-01 row in `_focusChanged` | ✓ VERIFIED | Lines 1350-1377, documented, tested |
| `lib/features/playback/engine/audio_session_port_impl.dart` | Doc updated for minSdk 26; mapping unchanged | ✓ VERIFIED | `focusChangeFor` unchanged; stale API 24/25 sentence removed |
| `android/app/build.gradle.kts` | `minSdk = 26` | ✓ VERIFIED | Line 38 |
| `.github/workflows/ci.yml`, `release.yml` | `(sdkVersion\|minSdkVersion):'26'` | ✓ VERIFIED | Whole-line match in both |
| `docs/RELEASE-SIGNING.md` | "8.0 (API 26)" | ✓ VERIFIED | Line 116 |
| `lib/features/playback/engine/radio_audio_handler.dart` | `_pendingIcy` hold and replay | ✓ VERIFIED | Lines 169, 422-423, 567-581, 611-616 |
| `lib/features/playback/engine/media_session_mapping.dart` | artist = `nowPlaying.text` | ✓ VERIFIED | Line 73 |
| `lib/features/playback/engine/just_audio_stream_player.dart` | Focus owned by the engine | ⚠️ VERIFIED with defect | `handleAudioSessionActivation: true` is the CR-02 root |

### Key Link Verification

| From | To | Via | Status |
|------|----|-----|--------|
| radio_audio_handler.dart | state_machine.dart | `focusChanges` → `FocusChanged` → `_focusChanged` → `SetVolume` → `player.setVolume` | WIRED (handler CR-01 test: volumes `[0.3, 1.0]`) |
| ci.yml | build.gradle.kts | release-apk-checks builds the APK and asserts badging 26/36 | WIRED (CI run on the PR is a human item) |
| bootstrap.dart | audio_session music() | `session.configure(const AudioSessionConfiguration.music())` | WIRED |
| `_onSnapshot` | now_playing_parser | replay through `_onIcyTitle` → `parseIcyTitle` | WIRED |
| `_publishStatus` | `mediaItemFor` | `nowPlaying: _nowPlaying` | WIRED |
| JustAudioStreamPlayer.load | handler generation guard | `await stop()` before `_generation = generation` | WIRED |
| Engine | Android audio focus | just_audio `play()` → `setActive(true)` (implicit) | ⚠️ PARTIAL: a denial never reaches the engine, and the plugin caches it (CR-02) |

### Data-Flow Trace (Level 4)

| Artifact | Data | Source | Real data | Status |
|----------|------|--------|-----------|--------|
| Notification / lock screen | MediaItem.artist | ICY `IcyTitle` → `_pendingIcy`/`_onIcyTitle` → `parseIcyTitle` → `_setNowPlaying` → `mediaItemFor` | Yes | ✓ FLOWING |
| Mini-player | nowPlaying text | `nowPlayingProvider` ← handler `nowPlayingStream` | Yes | ✓ FLOWING |
| Player volume | duck state | `FocusChange` from audio_session → reducer → `SetVolume` | Yes | ✓ FLOWING |

### Behavioral Spot-Checks

The orchestrator ran the full suite once at HEAD: `flutter analyze` clean, `flutter test` 617 passed. I ran only named tests:

| Behavior | Command | Result | Status |
|----------|---------|--------|--------|
| CR-01 reducer rows | `flutter test test/features/playback/engine/state_machine_test.dart --plain-name "CR-01"` | +6 All tests passed | ✓ PASS |
| CR-01 handler reload during duck | `flutter test test/features/playback/engine/radio_audio_handler_test.dart --plain-name "CR-01"` | +1 All tests passed | ✓ PASS |
| PLAY-10 rows unchanged | `state_machine_test.dart --plain-name "start nothing"` | +27 | ✓ PASS |
| Calls/ducks/unplug handler group | `radio_audio_handler_test.dart --plain-name "calls, navigation prompts"` | +14 | ✓ PASS |
| G-01-6 mapping | `media_session_mapping_test.dart --plain-name "G-01-6"` | +1 | ✓ PASS |
| G-01-6 handler | `radio_audio_handler_test.dart --plain-name "G-01-6"` | +14 | ✓ PASS |
| Release APK SDK levels | `aapt2 dump badging build/app/outputs/flutter-apk/app-release.apk` | `minSdkVersion:'26'`, `targetSdkVersion:'36'`, no POST_NOTIFICATIONS | ✓ PASS |
| CR-02 plugin behaviour | `sed -n 340,370p ~/.pub-cache/.../audio_session-0.2.4/.../AndroidAudioManager.kt`; `grep -n setActive just_audio-0.10.6/lib/just_audio.dart` | Request stored before the call, early `return true` when non-null, never cleared on failure; the only `setActive` is `setActive(true)` in `play()` | ✗ defect confirmed (source) |

### Probe Execution

No `scripts/*/tests/probe-*.sh` exist, and no plan declares a probe. Step 7c: N/A.

### Requirements Coverage

All 20 phase IDs are claimed by plans (01-14: PLAY-05, PLAT-01; 01-15: STRM-05; the rest as before). REQUIREMENTS.md maps exactly these 20 to Phase 1, so none are orphaned.

| Requirement | Source Plans | Status | Evidence |
|-------------|--------------|--------|----------|
| PLAY-01 | 01,07,10,13 | ✓ SATISFIED | FGS table; UAT 4, 10 |
| PLAY-02 | 01,06,07,08,15 | ✓ SATISFIED / ? lock screen | Notification ✓; lock screen G-01-3 |
| PLAY-03 | 01,09,13 | ? NEEDS HUMAN | UAT 8 blocked |
| PLAY-05 | 13,14 | ✗ PARTIAL | Ducking ✓ (CR-01 closed); calls and other apps fail after a play-during-call (CR-02). REQUIREMENTS.md marks it `[x] Complete`, which is premature |
| PLAY-06 | 13 | ✓ SATISFIED (code) / ? device | UAT 14 blocked |
| PLAY-07 | 10,11,12 | ✓ SATISFIED | UAT 11 (WR-05 same-type caveat) |
| PLAY-08 | 05,09,11 | ✓ SATISFIED | UAT 16 |
| PLAY-10 | 09,10,12,13 | ✓ SATISFIED | CR-02 audio follows a user PLAY, so no user pause/stop is overridden |
| PLAY-11 | 01,03,09,10 | ✓ SATISFIED | UAT 15 |
| STRM-01 | 01,05 | ✓ SATISFIED | UAT 5 |
| STRM-02 | 04,05 | ✓ SATISFIED (override for non-.m3u8 in release) | Sniff tests + debug station |
| STRM-03 | 04,05 | ✓ SATISFIED (code; override for release) | Resolver tests |
| STRM-04 | 01,04,05 | ✓ SATISFIED | БГ Радио http:// in UAT 5 |
| STRM-05 | 05,06,08,15 | ✓ SATISFIED (code) / ? UAT 6 re-run | G-01-6 fixed and tested |
| APP-06 | 07,11 | ✓ SATISFIED | WR-04 caveat |
| APP-07 | 01,02,07,13 | ✓ SATISFIED | UAT 9 observed |
| PLAT-01 | 02,14 | ✓ SATISFIED / ? API 26 install | Gradle, CI, badging 26/36 |
| PLAT-03 | 13 | ? NEEDS HUMAN | Xiaomi/Samsung |
| PLAT-04 | 02 | ✓ SATISFIED | WR-06 caveat |
| PLAT-06 | 01,02,13 | ✓ SATISFIED with caveat | WR-02 (Interrupted unbounded). CR-02 holds no wake lock beyond normal playback |

### Prohibitions

| Plan | Statement (short) | Tier | Disposition |
|------|-------------------|------|-------------|
| 01-05 | Only official streams; no silent substitutes (D-03) | judgment | Unchanged: non-authoritative LLM judgment consistent. **unverified-prohibition: human review recommended** (human item 7a) |
| 01-11 | No listening activity transmitted or persisted; diagnostics only in debug/profile | test | **Flagged (fail-closed), unchanged.** `_log` (radio_audio_handler.dart:676) still keeps the in-memory ring buffer in release. Human item 7b |
| 01-13 | No unrequested audio | test | ✓ Enforced by named tests ("start nothing" +27 after 01-14). CR-02 audio is requested by a user PLAY, so it does not violate this statement. It violates the call/focus truth (gap 1) |

### Test Quality Audit

| Test File | Linked Req | Skipped | Circular | Assertion Level | Verdict |
|-----------|-----------|---------|----------|-----------------|---------|
| state_machine_test.dart (CR-01) | PLAY-05 | 0 | No | Behavioral (exact commands, status, generation) | ✓ RED-first (6 failed on old code) |
| radio_audio_handler_test.dart (CR-01, G-01-6) | PLAY-05, STRM-05 | 0 | No | Behavioral (fakeAsync, volumes, loads, item counts) | ✓ RED-first; mutation-checked (01-15) |
| media_session_mapping_test.dart (G-01-6) | STRM-05, PLAY-02 | 0 | No | Value | ✓ |
| fakes.dart FakeAudioSessionPort | PLAY-05 | n/a | n/a | n/a | ⚠️ Cannot deny a request or model audio_session's cached request, so CR-02 is a blind spot |

Disabled tests: 0. Circular: 0. Debt markers (TBD/FIXME/XXX/TODO/HACK) in the files changed by 01-14/01-15: none.

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| just_audio_stream_player.dart | 19, 103 | Implicit focus activation per Load; denial invisible (CR-02) | 🛑 Blocker (truth 11 FAILED) | Gap 1. Evidence: pinned plugin source, reproducible with the sed/grep commands above. File not modified since the previous pass; this blocks as a falsified must-have (Step 3), not as a Step 7 opinion |
| radio_audio_handler.dart | 567-581 | Replay before reduce; fallback does not clear (IN-11) | 📋 Advisory | Unevidenced race, same-station only |
| state_machine.dart | 1391-1414 | Interrupted unbounded (WR-02) | ⚠️ Warning | Carried forward; owner decision |
| stream_resolver.dart | 206-314 | `unknown` non-audio/* never handed to ExoPlayer (WR-03) | ⚠️ Warning | Matters for Phase 2 Radio Browser |
| bootstrap.dart | 41-96 | No failure handling before runApp (WR-04) | ⚠️ Warning | Carried forward |
| connectivity_port_impl.dart | 61-99 | Debounce loses same-type switches (WR-05) | ⚠️ Warning | Carried forward |
| release.yml | 92-99 | Signs without analyze/test (WR-06) | ⚠️ Warning | Carried forward |
| just_audio_stream_player.dart | 103 | `unawaited(play())` with no error handler (WR-07) | ⚠️ Warning | Carried forward |
| .claude/CLAUDE.md | 58, 130, 210 | Still states minSdk 24 (IN-12) | ℹ️ Info | Owner follow-up from 01-14: regenerate the stack section |

### Advisory (New Scope, Unevidenced)

| # | Finding | Category | Why Advisory |
|---|---------|----------|--------------|
| 1 | IN-11: the held-title replay plus a Connecting→Connecting fallback without ClearNowPlaying can carry a title of the same station into the next load | other | New scope, no deterministic evidence (a race the review itself rates unlikely). It becomes reachable once the CR-02 fix defers `play()`, so fold `ClearNowPlaying` into `_nextCandidate`/`_nextStream` in the same plan |

### How the code review findings affect the must-haves

- **CR-01: resolved.** The reducer row is correct and tested. minSdk 26 removes the API levels where Android hands ducking to the app, and the row covers OEMs that still do.
- **CR-02: breaks a must-have, conditionally.** It does not affect the path the owner tested (the radio is playing and a call arrives). It does falsify SC4/PLAY-05 "a call pauses the radio" and the 01-13 "another media app pauses it" truth on a reachable path. A play during a call plays over that call, and every later call, media app and prompt is ignored until the user pauses or stops. I did not inflate it into PLAY-10: the audio follows a user PLAY, and the engine does not restart anything the user paused or stopped. The prior report graded WR-01 as "20-60 s Connecting, then allStreamsFailed". The plugin source shows that was wrong: the request is cached, not retried. This is the same evidence standard as CR-01 (source-confirmed, reachable, no device repro), so it is a gap for consistency.
- **WR-02..WR-07, IN-02..IN-13:** no Phase 1 must-have falsified (IN-11 is advisory, see above).

### Decision Coverage

All 17 trackable CONTEXT.md decisions are honored (`check.decision-coverage-verify`: 17/17). Non-blocking gate.

### Human Verification Required

These remain once gap 1 is closed (full list in the frontmatter):

1. **API 26 install and CI badging** (01-14; replaces UAT 17).
2. **UAT test 6 re-run** (G-01-6): mid-song start shows the full line at once; switching never shows the previous song.
3. **G-01-3 lock-screen controls**: device setting check and a second phone.
4. **PLAT-03 on Xiaomi and Samsung**, 60 min screen-off, plus the FGS video.
5. **UAT tests 8 and 14**: headset, BT and car buttons; unplug and disconnect (blocked on hardware).
6. **UAT test 7 TalkBack.**
7. **Prohibition review**: official URLs (01-05), and the release diagnostics ring buffer (01-11).
8. **After the CR-02 fix:** play from the app (and, if possible, from BT/steering wheel) during a call. Expected: no audio over the call; after hang-up, a later call still pauses the radio.

### Gaps Summary

Both previous gaps are closed in code and tests, not just in SUMMARYs. CR-01 has a RED-first reducer row with handler coverage, and minSdk 26 is in Gradle, both CI gates and the release APK badging. G-01-6 is fixed with mutation-checked tests. The SC1 format matrix is closed by the accepted override and the ROADMAP amendment.

One gap remains, with a single root cause: **the engine does not own audio-focus activation (CR-02).** just_audio activates the session implicitly on every Load. audio_session 0.2.4 caches a denied request and then reports every later request as granted. A play pressed during a phone call therefore plays over the call after the 10 s connect timeout. From then until the user pauses or stops, the app holds no focus: calls, other media apps and navigation prompts no longer affect it. The fix is the engine-owned activation that REVIEW proposed for CR-01 and 01-14 deliberately deferred: `handleAudioSessionActivation: false`, `AudioSessionPort.activate()`, a `RequestFocus` command, release-on-denial, and a `FocusDenied` event outside stream rotation, plus a fake that can deny. Fold the IN-11 `ClearNowPlaying` into the same plan.

**Escalation (owner decision).** If you would rather ship Phase 1 and fix this in Phase 4 hardening, the deviation is narrow: it needs a user-initiated play during an active call. It can be accepted with an override. No later phase currently names it, so it is not deferred automatically.

```yaml
overrides:
  - must_have: "A phone call pauses the radio and it resumes by itself at the live edge after hang-up, and other media apps pause it"
    reason: "CR-02 needs a user-initiated play while a call holds focus; the call-during-playback path is verified on device (UAT 13). Engine-owned focus activation is scheduled in {phase/plan}."
    accepted_by: "{owner}"
    accepted_at: "{ISO timestamp}"
```

With the gap fixed (or overridden), the phase moves to `human_needed` with the device checks above.

---

_Verified: 2026-11-30T04:46:07Z_
_Verifier: Claude (gsd-verifier)_
