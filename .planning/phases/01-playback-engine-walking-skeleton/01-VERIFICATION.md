---
phase: 01-playback-engine-walking-skeleton
verified: 2026-12-13T13:57:13Z
status: human_needed
score: 48/50 must-haves verified
covered_files: [".github/workflows/ci.yml",".github/workflows/release.yml",".gitignore",".planning/REQUIREMENTS.md",".planning/ROADMAP.md",".planning/phases/01-playback-engine-walking-skeleton/01-01-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-01-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-02-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-02-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-03-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-03-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-04-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-04-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-05-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-05-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-06-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-06-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-07-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-07-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-08-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-08-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-09-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-09-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-10-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-10-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-11-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-11-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-12-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-12-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-13-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-13-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-14-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-14-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-15-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-15-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-16-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-16-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/COVERAGE.md",".planning/phases/01-playback-engine-walking-skeleton/SKELETON.md",".planning/research/STACK.md","analysis_options.yaml","android/app/build.gradle.kts","android/app/src/main/AndroidManifest.xml","android/app/src/main/kotlin/bg/izk/radio/MainActivity.kt","android/app/src/main/res/drawable/ic_stat_radio.xml","android/app/src/main/res/drawable/launch_background.xml","android/app/src/main/res/raw/keep.xml","android/app/src/main/res/xml/network_security_config.xml","docs/RELEASE-SIGNING.md","lib/app/app.dart","lib/app/bootstrap.dart","lib/app/home_screen.dart","lib/core/network/app_http_client.dart","lib/core/network/media_http_client.dart","lib/core/network/user_agent.dart","lib/core/settings/settings_repository.dart","lib/core/text/cp1251.dart","lib/core/text/icy_charset.dart","lib/core/text/sanitize.dart","lib/features/catalog/application/catalog_providers.dart","lib/features/catalog/data/debug_stations.dart","lib/features/catalog/data/phase1_stations.dart","lib/features/catalog/data/station_directory.dart","lib/features/catalog/domain/station.dart","lib/features/playback/application/playback_providers.dart","lib/features/playback/domain/audio_engine.dart","lib/features/playback/domain/engine_diagnostics.dart","lib/features/playback/domain/engine_strings.dart","lib/features/playback/domain/media_id.dart","lib/features/playback/domain/now_playing.dart","lib/features/playback/domain/play_context.dart","lib/features/playback/domain/playback_status.dart","lib/features/playback/domain/retry_budget.dart","lib/features/playback/engine/audio_service_engine.dart","lib/features/playback/engine/audio_session_port_impl.dart","lib/features/playback/engine/connectivity_port_impl.dart","lib/features/playback/engine/icy/now_playing_parser.dart","lib/features/playback/engine/just_audio_stream_player.dart","lib/features/playback/engine/media_session_mapping.dart","lib/features/playback/engine/ports.dart","lib/features/playback/engine/radio_audio_handler.dart","lib/features/playback/engine/reconnect_policy.dart","lib/features/playback/engine/resolver/m3u_parser.dart","lib/features/playback/engine/resolver/playlist_text.dart","lib/features/playback/engine/resolver/pls_parser.dart","lib/features/playback/engine/resolver/stream_resolver.dart","lib/features/playback/engine/state_machine.dart","lib/features/playback/engine/wifi_lock_channel.dart","lib/features/playback/presentation/debug_panel.dart","lib/features/playback/presentation/mini_player.dart","lib/features/playback/presentation/state_label.dart","lib/l10n/app_bg.arb","lib/l10n/app_en.arb","lib/l10n/app_localizations.dart","lib/l10n/app_localizations_bg.dart","lib/l10n/app_localizations_en.dart","lib/main.dart","pubspec.lock","pubspec.yaml","test/app/tracer_e2e_test.dart","test/core/network/http_clients_test.dart","test/core/settings/settings_repository_test.dart","test/core/text/cp1251_test.dart","test/core/text/sanitize_test.dart","test/features/catalog/phase1_stations_test.dart","test/features/catalog/station_test.dart","test/features/playback/domain/media_id_test.dart","test/features/playback/engine/audio_session_port_impl_test.dart","test/features/playback/engine/connectivity_port_impl_test.dart","test/features/playback/engine/icy/now_playing_parser_test.dart","test/features/playback/engine/media_session_mapping_test.dart","test/features/playback/engine/radio_audio_handler_test.dart","test/features/playback/engine/reconnect_policy_test.dart","test/features/playback/engine/resolver/playlist_parsers_test.dart","test/features/playback/engine/resolver/stream_resolver_test.dart","test/features/playback/engine/state_machine_test.dart","test/features/playback/engine/wifi_lock_channel_test.dart","test/features/playback/presentation/debug_panel_test.dart","test/features/playback/presentation/mini_player_test.dart","test/support/fakes.dart"]
covered_digest: "v1:sha256:ebd1b01f37589638b35a8f09f63f66e3d647e21bd73a4391574d9cb13bee4108"
behavior_unverified: 0
overrides_applied: 1
overrides:
  - must_have: "In a release build the stations together cover MP3, AAC+, HLS including non-.m3u8, a .pls/.m3u playlist URL, a plain http:// stream and a windows-1251 station"
    reason: "D-02/D-03 owner decision 2026-09-25 (option-a/option-c): no official .pls/.m3u, non-.m3u8 HLS or verified cp1251 endpoint exists for the chosen stations, and D-03 forbids substitutes. The capability is covered by resolver, sniff and cp1251 golden tests and the debug HLS-sniff station; release coverage moves to the Phase 2 catalogue."
    accepted_by: "owner (ifchy)"
    accepted_at: "2026-09-26T05:23:16Z"
re_verification:
  previous_status: gaps_found
  previous_score: 39/42
  gaps_closed:
    - "A phone call pauses the radio and it resumes by itself at the live edge after hang-up, and other media apps pause it (CR-02; closed in code and tests by 01-16: engine-owned focus request, refusal released inside the command and reduced to Paused; RED 5dbd59c fails, GREEN cd46b37/ebdb603; mutations M1 and M2 reproduced independently by the verifier)"
  gaps_remaining: []
  regressions: []
advisory:
  - finding: "IN-16: after the plugin abandons focus itself on AUDIOFOCUS_LOSS, focusHeld stays true until the queued permanentLoss is reduced, so a start reduced in that window loads without a new request; permanentLoss then pauses it"
    category: other
    reason: "Raised by 01-REVIEW.md as Info. A millisecond window that self-corrects to Paused. It stays harmless only while 'permanentLoss pauses from every active state' holds; a reducer test for Playing -> UserPlay(B) -> permanentLoss -> Paused, focusHeld false, would pin that rule"
    evidence_status: "none provided: review reasoning only, no test or reproduction"
  - finding: "IN-15: FakeAudioSessionPort throws activateError before storing the request and delivers focus/noisy events with no request held, so the throw test's requestCached assertion cannot fail"
    category: other
    reason: "Test fidelity only. The handler code releases inside the command on a throw (radio_audio_handler.dart:481-501, verified by reading). Fix: store the request before throwing in the fake, as the review proposes"
    evidence_status: "none provided: no behaviour of the app is shown to be wrong"
behavior_unverified_items: []
coincidental_reliance_items:
  - truth: "01-16 truth 5: a focus request that throws is handled as a refusal and nothing is held"
    reason: fixture-only
    harden: "In fakes.dart, set _requestCached (and androidRequests) before throwing activateError, as audio_session does at AndroidAudioManager.kt:362-364, so 'requestCached false' proves the in-command release on a throw (IN-15)"
human_verification:
  - test: "CR-02 device check (01-16 Task 2 human-check; release build on the owner's phone). (1) Stop eRadioto, start a phone call, tap БГ Радио in the app. (2) If available: after Stop, during a call, press PLAY on a Bluetooth headset or in the car. (3) Hang up and press Play in the mini-player or notification. (4) While it plays, take a second call, then hang up. (5) While a station plays, take a call, tap a different station during it, then hang up. (6) Pitfall G: pause, screen off, wait 5 minutes, press PLAY on a headset"
    expected: "(1)(2) no radio audio during the call, 'На пауза' in the mini-player and notification, nothing starts after 10 s or later. (3) plays within about 3 s. (4) goes quiet for the call and comes back by itself after hang-up. (5) no audio during the call; the mini-player and notification show the new station as 'Прекъснато'; after hang-up the new station plays by itself within about 3 s. (6) plays; a pause here must be reported (a refusal now stays paused where it used to play late)"
    why_human: "Telephony focus refusal, the Android 15+ foreground-service start window and Bluetooth/car buttons exist only on a device (D-16)"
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
**Verified:** 2026-12-13T13:57:13Z
**Status:** human_needed
**Re-verification:** Yes, after gap-closure plan 01-16. The one previous gap (CR-02) is closed in code and tests. No regressions. The remaining items are device checks and owner decisions.

MVP mode: ROADMAP marks the phase `**Mode:** mvp`, and the goal is a valid user story (outcome: "I can listen without having to babysit the app").

## User Flow Coverage

| Step | Expected | Evidence | Status |
|------|----------|----------|--------|
| Open app | 5 stations, BG UI, no ТЕСТ entries | `home_screen.dart`, `phase1_stations.dart`; UAT 1 pass | ✓ |
| Start a station | Audio within ~3 s, notification shows the station | tap → engine → `playFromMediaId` → RequestFocus → grant → Resolve/Load; tracer e2e log `['stop', 'activate', 'load']`; UAT 2 and 5 pass (before 01-16) | ✓ code / ? re-run in item 1 step 3 |
| Control without opening the app | Notification and lock-screen controls | Notification ✓ (UAT 3). Lock screen: G-01-3 pending | ? human |
| Screen off, background | Keeps playing 60 min | UAT 4 pass on the owner phone; Xiaomi/Samsung not yet run | ✓ / ? OEMs |
| Network switches, dead primary | Back within ~10 s; fallback plays; bounded budget | Reducer PLAY-07 (+55) and PLAY-08 (+13), handler fallback rotation (+11) re-run green; UAT 11, 12, 16 pass | ✓ |
| Calls | Call pauses, resumes after hang-up; Play during a call plays nothing | Normal path ✓ (UAT 13). **CR-02 closed**: engine-owned focus, refusal → Paused, 15 reducer + 12 handler + 2 e2e CR-02 tests pass; fail-first and M1/M2 reproduced by the verifier | ✓ code / ? device (item 1) |
| Navigation prompts | Duck, then restore | Duck rows and CR-01 tests green; reloads no longer re-activate the session | ✓ |
| Headphone changes | Unplug or BT disconnect pauses | `BecomingNoisy` → `_pause`, tests pass; UAT 14 blocked | ✓ code / ? device |
| Cyrillic now-playing | Full line, at once, never stale | G-01-6 (+14) green; IN-11 fallback clear (+3 reducer, +1 handler) | ✓ code / ? UAT 6 re-run |
| Outcome | "Listen without babysitting the app" | Every path, including Play during a call, holds in code and tests. Device confirmation is pending | ✓ code / ? device |

## Goal Achievement

### Observable Truths

Truths 1-42 come from the previous report. Truth 11 (the previous gap) was fully re-verified; the others were regression-checked. Only five lib/ files changed since the previous report (all in `lib/features/playback/engine/`), so truths that do not touch them were checked for file changes only. Truths 43-50 are the 01-16 must-haves. The 01-16 prohibition is under Prohibitions.

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | SC1: in a release build each of the ~5 stations plays | ✓ VERIFIED | UAT 5 pass (rc.4). Catalogue files unchanged |
| 2 | SC1 (original wording): release lineup covers .pls/.m3u, non-.m3u8 HLS and windows-1251 | PASSED (override) | Override: D-02/D-03 owner decision, accepted by owner (ifchy) on 2026-09-26. ROADMAP SC1 amended |
| 3 | SC1/STRM-05: Cyrillic now-playing, cleared on switch | ✓ VERIFIED | G-01-6 handler +14 re-run green; parser and cp1251 goldens unchanged |
| 4 | SC2/PLAT-03: 60 min screen-off on Xiaomi and Samsung | ? UNCERTAIN (human) | UAT 4 pass on the owner phone; named OEMs untested |
| 5 | SC2/PLAY-02/03: controls from notification, lock screen, wired, BT, car BT | ? UNCERTAIN (human) | Notification ✓ (UAT 3); lock screen G-01-3; wired/BT/car UAT 8 blocked |
| 6 | APP-07: controls work with the notification permission denied | ✓ VERIFIED | UAT 9 observed; manifest unchanged |
| 7 | SC2/PLAT-06: after Stop no notification, FGS, wake lock, Wi-Fi lock or focus | ✓ VERIFIED | Per-state group re-run +19 green, focus now read from `session.holdsFocus`; `_stop` still emits ReleaseFocus |
| 8 | SC3/PLAY-07: network switch / drop → audio back at the live edge | ✓ VERIFIED | Reducer `PLAY-07` +55 green; UAT 11 |
| 9 | SC3/PLAY-08: a dead primary falls back | ✓ VERIFIED | Reducer `PLAY-08` +13 and handler `fallback rotation` +11 green; UAT 16 |
| 10 | SC3: retries stop after a bounded budget | ✓ VERIFIED | Budget rows unchanged; UAT 12 |
| 11 | SC4/PLAY-05/01-13: a call pauses the radio and it resumes after hang-up; another media app pauses it | ✓ VERIFIED (gap closed) | `just_audio_stream_player.dart:23` `handleAudioSessionActivation: false`; `setActive(true)` appears in `audio_session_port_impl.dart` only; just_audio 0.10.6 `play()` (`just_audio.dart:1098`) has the only `setActive(true)` call and skips it with the flag off; audio_service 0.18.19 only calls `setActive(false)` in the deprecated `onStop`. Handler "after the call, Play asks Android again and plays; the next call pauses it and it resumes after hang-up without a new request" passes (`androidRequests` 2, `activateCalls` 2). "calls, navigation prompts" group +14 green. Device check: human item 1 |
| 12 | SC4/PLAY-05: navigation prompts duck, then restore, also around a reload (CR-01) | ✓ VERIFIED | Reducer CR-01 +7, handler CR-01 +1 green. Since 01-16 a reload no longer re-activates the session, so the duck ends with a normal duckEnd; the CR-01 row stays as defence in depth (IN-14: now unreachable, comments stale) |
| 13 | SC4/PLAY-06: unplug or BT disconnect pauses and stays paused | ✓ VERIFIED (logic) | `becoming noisy` test green; noisy receiver registered on the engine's grant (`AndroidAudioManager.kt:366-368`) and kept through Interrupted and owned starts |
| 14 | SC4/PLAY-11: resume after a 5-min pause is live | ✓ VERIFIED | Resume is `_start` → RequestFocus → grant → fresh Resolve/Load; no seek ('no command ever seeks' covers RequestFocus) |
| 15 | SC4/PLAY-10: nothing restarts playback the user paused or stopped | ✓ VERIFIED | `start nothing` +27 green, now including FocusGranted/FocusDenied in Paused, Idle and Error |
| 16 | SC5/PLAT-01: minSdk 26, targets 36, explicit in Gradle | ✓ VERIFIED | `build.gradle.kts:25,38,40` unchanged. API 26 install: human item 3 |
| 17 | SC5/PLAT-04: every PR runs analyze and test; stale codegen fails CI | ✓ VERIFIED | ci.yml unchanged; orchestrator at HEAD: analyze clean, 645 tests pass |
| 18 | SC5/PLAT-04: v* tags build a signed AAB/APK and fail closed without secrets | ✓ VERIFIED (workflow) | release.yml unchanged since the previous report |
| 19 | SC5: no key or secret in the public repo | ✓ VERIFIED | No files added outside lib/test/.planning since the previous report |
| 20 | SC5/APP-06: first-launch date stored once | ✓ VERIFIED | Unchanged |
| 21 | SC5/PLAT-06: no tracking SDK | ✓ VERIFIED | pubspec unchanged |
| 22 | 01-03: BG/EN UI, accessible mini-player, no seek | ✓ VERIFIED | Unchanged; the refused-start path reuses the existing 'Paused' label (no new strings) |
| 23 | 01-07 (amended per G-01-7): media card icon; channel 'Възпроизвеждане' | ✓ VERIFIED | Unchanged |
| 24 | 01-04: resolver limits and allow-list; AppHttpClient HTTPS-only | ✓ VERIFIED | Unchanged |
| 25 | 01-05/01-11: no debug stations or panel in release | ✓ VERIFIED | Unchanged |
| 26 | 01-09/PLAY-03: headset/car next and previous step through the list | ✓ VERIFIED (logic) | `next and previous` green; "headset or car next after Stop during a call stays paused" passes |
| 27 | 01-10/D-10: one engine-level RetryBudget preset | ✓ VERIFIED | Unchanged |
| 28 | 01-13: Wi-Fi lock only in Connecting, Playing, Buffering, Reconnecting | ✓ VERIFIED | Per-state group +19 green, including the new 'Paused after a refused start (CR-02)' row (lock released) |
| 29 | 01-13: another app pauses for good; a swipe while paused ends the service | ✓ VERIFIED | permanentLoss → `_pause` → ReleaseFocus → `focusHeld` false; the CR-02 state with no focus held can no longer arise from a user start |
| 30 | 01-12: offline wait, one fresh connection per outage, connectivity after pause starts nothing | ✓ VERIFIED | Covered by the PLAY-07 selection, green |
| 31 | 01-14: CI and release fail any APK that is not minSdk 26 / targetSdk 36 | ✓ VERIFIED | `ci.yml:161,165`, `release.yml:157` unchanged |
| 32 | 01-14: while ducked in an active state, gainAfterPause gives exactly one SetVolume(1.0) | ✓ VERIFIED | Reducer CR-01 +7 green |
| 33 | 01-14: a focus gain outside Interrupted never starts playback | ✓ VERIFIED | `start nothing` +27 |
| 34 | 01-14: bootstrap uses AudioSessionConfiguration.music() with no will-pause-when-ducked | ✓ VERIFIED | bootstrap.dart unchanged |
| 35 | 01-14: owner guide and planning contract say Android 8.0 / minSdk 26 | ✓ VERIFIED | Unchanged; `.claude/CLAUDE.md` still says 24 (IN-12, info) |
| 36 | 01-15: a mid-song start shows the song at the first ready snapshot | ✓ VERIFIED | G-01-6 +14 green after IN-11 |
| 37 | 01-15: while Playing, title = station name, artist = full line | ✓ VERIFIED | `media_session_mapping.dart` unchanged |
| 38 | 01-15: a held title is discarded on every generation change before ready | ✓ VERIFIED | G-01-6 green |
| 39 | 01-15: a title stamped with an older generation never shows | ✓ VERIFIED | G-01-6 green; the IN-11 advisory from the last report is now closed (truth 50) |
| 40 | 01-15: latest pre-ready title wins; junk shows nothing | ✓ VERIFIED | G-01-6 green |
| 41 | 01-15: post-ready title at once; unchanged title republishes nothing | ✓ VERIFIED | G-01-6 green |
| 42 | 01-15: non-playing states keep their D-09 text; only parseIcyTitle output reaches the session | ✓ VERIFIED | awk over `_onSnapshot`: no `parseIcyTitle` or `_setNowPlaying` call |
| 43 | 01-16: Play during a call (app list/mini-player, notification/media card, headset/BT/steering wheel) plays nothing: focus is asked before any resolve or load, and a refusal shows Paused with no rotation, reconnect or connect timer | ✓ VERIFIED | `_start` (`state_machine.dart:897-941`) emits `[CancelAllTimers, StopTransport, ClearNowPlaying, RequestFocus(g)]` and nothing else when it does not own focus; `_focusGranted` is the only other source of StartTimer(connect)+Resolve; `_focusDenied` → `_pause`. Handler: "Play tapped in the app during a call" (zero loads/resolves for 10 fake minutes, Paused, 'Paused' subtitle) and the 4 parametrized entry points pass; e2e "tapping a station during a phone call plays nothing" passes. Verifier ran this handler test at RED 5dbd59c: fails (Connecting instead of Paused) |
| 44 | 01-16: after a refusal the request is given back at once, so the next Play really asks Android; after hang-up Play starts, and the next call still pauses and resumes it with no new request | ✓ VERIFIED | `radio_audio_handler.dart:481-501` releases inside the RequestFocus command. Double-press test passes; the verifier deleted that release in a scratch worktree (M1) and exactly that test failed. "after the call …" test: `androidRequests` 2, resume after the gain makes no request |
| 45 | 01-16: the engine is the single owner of activation; focus is requested only by a start that does not own it; rotation, reconnect, stall/network reloads, the post-call resume and a station change while playing never ask again | ✓ VERIFIED | Gate greps pass (flag false, single `setActive(true)` file). Reducer "a whole session … requests focus exactly once" passes (1 RequestFocus, 0 ReleaseFocus, `focusHeld` true). `_resumeAfterInterruption` reaches `_start` with `focusHeld` still true, so it owns focus and requests nothing |
| 46 | 01-16 + quick 261213-tmi (owner decision 2026-12-13, Resume after hang-up): a station picked while Interrupted (tap, playFromMediaId, headset/BT/car next or previous) plays nothing over the call and keeps the radio Interrupted on the new station, with focus held and no request; after hang-up the gain starts the new station live from its start stream with one load and no request | ✓ VERIFIED | `_reduce` routes UserPlay in Interrupted to `_switchWhileInterrupted`, which emits exactly [CancelAllTimers, ClearNowPlaying, StopTransport] (no Resolve, Load, RequestFocus or ReleaseFocus; `focusHeld` and `ducked` kept). The three reducer and three parametrized handler "picked while Interrupted" tests pass (loads stay 1 during the call, `activateCalls` and `releaseCalls` unchanged, 2 loads after the gain). RED 71db1ea fails, GREEN 2831476 |
| 47 | 01-16: after a refusal nothing is held (playing false, Wi-Fi lock and focus released, no timer); a throwing request is a refusal; two presses in one call both stay paused | ✓ VERIFIED (coincidental-reliance) | Per-state row 'Paused after a refused start (CR-02)' green; throw test passes and the code releases on a throw. The throw test's `requestCached false` holds only because the fake throws before storing (IN-15, fixture-only) |
| 48 | 01-16: a stale grant/refusal changes nothing; a refusal never pauses a playing station; resting states start nothing on any event (PLAY-10) | ✓ VERIFIED | `_awaitsFocus` guard (generation, Connecting, `!focusHeld`); reducer stale/no-op test and the 'start nothing' loop with FocusGranted/FocusDenied (+27) pass |
| 49 | 01-16: the request runs only after Connecting (playing: true, loading) is published (Pitfall G) | ✓ VERIFIED | `_drain` calls `_apply` before `_execute`; handler "Android is asked only after Connecting … is published" captures `playing: true, loading` at `activate()`. Device FGS timing: human item 1 step 6 |
| 50 | 01-16: a same-station fallback clears now-playing (IN-11); a mid-song start still shows the held title in one redraw (G-01-6) | ✓ VERIFIED | `ClearNowPlaying` at `state_machine.dart:1184` (`_nextCandidate`) and `:1240` (`_nextStream`); reducer IN-11 +3 and handler IN-11 +1 pass (handler asserts the replayed title shows, then null after the fallback); G-01-6 +14 green |

**Score:** 48/50 truths verified (1 override included; 0 present-but-behavior-unverified). 2 UNCERTAIN (truths 4 and 5, owner devices). 0 FAILED.

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/features/playback/engine/ports.dart` | `Future<bool> activate()` | ✓ VERIFIED | Present, documented, implemented by the impl and the fake |
| `lib/features/playback/engine/audio_session_port_impl.dart` | `activate()` over `setActive(true)` | ✓ VERIFIED | Lines 29-33; the only `setActive(true)` in lib/ |
| `lib/features/playback/engine/just_audio_stream_player.dart` | `handleAudioSessionActivation: false`; `play().ignore()` (WR-07) | ✓ VERIFIED | Lines 23, 110; `await stop()` (90) before `_generation = generation` (91) |
| `lib/features/playback/engine/state_machine.dart` | RequestFocus, FocusGranted/FocusDenied, `focusHeld`, `_forgetFocusOnRelease`, IN-11 clears | ✓ VERIFIED | Lines 98/169 (field), 437-455 (events), 527-540 (command), 760-774 (wrapper), 897-969 (rows), 1184/1240 (IN-11) |
| `lib/features/playback/engine/radio_audio_handler.dart` | RequestFocus arm with in-command release | ✓ VERIFIED | Lines 481-501; class doc updated |
| `test/support/fakes.dart` | Fake that refuses and models the stored request | ✓ VERIFIED | Matches `AndroidAudioManager.kt:345-388` for the refusal and abandon paths; throw path diverges (IN-15) |
| `COVERAGE.md` | `audio_session.setActive(true)` INTEGRATE row; delayed-gain OPT-OUT | ✓ VERIFIED | Lines 48, 53; api-coverage gate `"passed": true` |

### Key Link Verification

| From | To | Via | Status |
|------|----|-----|--------|
| state_machine `_start` | handler `_execute` | `RequestFocus(g)` → `_session.activate()` → `FocusGranted(g)` / `FocusDenied(g)` | WIRED (tracer log `['stop', 'activate', 'load']`) |
| handler RequestFocus arm | audio_session_port_impl | refusal → `_session.release()` → `setActive(false)` → `abandonAudioFocus` clears the stored request | WIRED (M1 proves it is load-bearing) |
| handler | state_machine `_focusGranted` | the only source of a requesting start's StartTimer(connect)+Resolve | WIRED |
| just_audio_stream_player | just_audio `play()` | flag false skips `setActive(true)` (`just_audio.dart:1098`) | WIRED |
| Engine | Android audio focus | engine-owned request, previously PARTIAL (CR-02) | WIRED |
| bootstrap | audio_session music() | unchanged | WIRED |
| `_publishStatus` | `mediaItemFor` | unchanged | WIRED |

### Data-Flow Trace (Level 4)

| Artifact | Data | Source | Real data | Status |
|----------|------|--------|-----------|--------|
| Notification / lock screen | MediaItem.artist | ICY → `_pendingIcy`/`_onIcyTitle` → `parseIcyTitle` → `_setNowPlaying` → `mediaItemFor`; cleared on fallback | Yes | ✓ FLOWING |
| Mini-player | status label | handler status → `PlaybackStatus.paused` after a refusal → 'Paused' (e2e finds the text) | Yes | ✓ FLOWING |
| Player start | focus grant | Android → `setActive(true)` result → FocusGranted/FocusDenied → reducer | Yes | ✓ FLOWING |

### Behavioral Spot-Checks

The orchestrator ran the full suite at HEAD (analyze clean, 645 pass). I ran only named selections:

| Behavior | Command | Result | Status |
|----------|---------|--------|--------|
| Reducer CR-02 | `state_machine_test.dart --plain-name "CR-02"` | +15 | ✓ PASS |
| Handler CR-02 | `radio_audio_handler_test.dart --plain-name "CR-02"` | +12 | ✓ PASS |
| Widget tracer | `flutter test test/app/tracer_e2e_test.dart` | +2 | ✓ PASS |
| IN-11 | reducer / handler `--plain-name "IN-11"` | +3 / +1 | ✓ PASS |
| PLAY-10 | `--plain-name "start nothing"` | +27 | ✓ PASS |
| CR-01 regression | reducer / handler `"CR-01"` | +7 / +1 | ✓ PASS |
| G-01-6 regression | handler `"G-01-6"` | +14 | ✓ PASS |
| Calls/ducks/unplug | handler `"calls, navigation prompts"` | +14 | ✓ PASS |
| Locks/focus/FGS per state | handler `"Wi-Fi lock, focus and the foreground service per state"` | +19 | ✓ PASS |
| Rotation / reconnect | handler `"fallback rotation"`; reducer `"PLAY-08"`, `"PLAY-07"` | +11; +13, +55 | ✓ PASS |
| Fail-first | handler "Play tapped in the app during a call" at RED `5dbd59c` (scratch worktree) | `-1`: expected Paused, actual Connecting | ✓ PASS (RED really red) |
| Mutation M1 | delete the in-command `release()` (scratch worktree, HEAD) | handler CR-02 `+11 -1`: only the double-press test fails | ✓ PASS (test load-bearing) |
| Mutation M2 | FocusDenied → `_nextCandidate` (scratch worktree, HEAD) | reducer CR-02, handler CR-02 and the e2e refusal test fail | ✓ PASS (tests load-bearing) |
| Activation gates | `grep` flag, `grep -rln "setActive(true)" lib/`, awk load order | flag false only; one file; 90 < 91 | ✓ PASS |
| Other activation paths | `grep setActive` in audio_service 0.18.19 / just_audio 0.10.6 | just_audio: only line 1098 (gated); audio_service: only `setActive(false)` in deprecated `onStop` | ✓ PASS |

The scratch worktree was removed, and the repo working tree matches its state at the start.

### Probe Execution

No `scripts/*/tests/probe-*.sh` exist, and no plan declares a probe. Step 7c: N/A.

### Requirements Coverage

All 20 phase IDs appear in plan frontmatter (union of `requirements:` across 01-01..01-16), and REQUIREMENTS.md maps exactly these 20 to Phase 1. None is orphaned.

| Requirement | Source Plans | Status | Evidence |
|-------------|--------------|--------|----------|
| PLAY-01 | 01,07,10,13 | ✓ SATISFIED | FGS table; UAT 4, 10 |
| PLAY-02 | 01,06,07,08,15 | ✓ SATISFIED / ? lock screen | G-01-3 pending |
| PLAY-03 | 01,09,13 | ? NEEDS HUMAN | UAT 8 blocked |
| PLAY-05 | 13,14,16 | ✓ SATISFIED (code) / ? device | CR-02 closed; device check human item 1 |
| PLAY-06 | 13 | ✓ SATISFIED (code) / ? device | UAT 14 blocked |
| PLAY-07 | 10,11,12 | ✓ SATISFIED | UAT 11 (WR-05 caveat) |
| PLAY-08 | 05,09,11 | ✓ SATISFIED | UAT 16 |
| PLAY-10 | 09,10,12,13,16 | ✓ SATISFIED | 'start nothing' +27 including the focus events |
| PLAY-11 | 01,03,09,10 | ✓ SATISFIED | UAT 15 |
| STRM-01 | 01,05 | ✓ SATISFIED | UAT 5 |
| STRM-02 | 04,05 | ✓ SATISFIED (override for release) | Sniff tests + debug station |
| STRM-03 | 04,05 | ✓ SATISFIED (override for release) | Resolver tests |
| STRM-04 | 01,04,05 | ✓ SATISFIED | БГ Радио http:// |
| STRM-05 | 05,06,08,15,16 | ✓ SATISFIED (code) / ? UAT 6 re-run | G-01-6 + IN-11 |
| APP-06 | 07,11 | ✓ SATISFIED | WR-04 caveat |
| APP-07 | 01,02,07,13 | ✓ SATISFIED | UAT 9 |
| PLAT-01 | 02,14 | ✓ SATISFIED / ? API 26 install | Gradle, CI badging |
| PLAT-03 | 13 | ? NEEDS HUMAN | Xiaomi/Samsung |
| PLAT-04 | 02 | ✓ SATISFIED | WR-06 caveat |
| PLAT-06 | 01,02,13 | ✓ SATISFIED with caveat | WR-02 (Interrupted unbounded; now also keeps focus). A refused start holds nothing |

The REQUIREMENTS.md traceability table still reads "Gaps Found" for most rows. That is tracker state for the orchestrator to update, not a code gap.

### Prohibitions

| Plan | Statement (short) | Tier | Disposition |
|------|-------------------|------|-------------|
| 01-16 | MUST NOT play over a call or another app's focus after a refusal; no Load for a refused start; no rotation, reconnect, wait or retry | test | ✓ Enforced. Wired tests: reducer "a refused start never rotates", handler zero-loads tests, double press, Interrupted tap, e2e. Fail-first confirmed at RED 5dbd59c and by M1/M2, all run by the verifier |
| 01-13 | No unrequested audio | test | ✓ Enforced ('start nothing' +27) |
| 01-05 | Only official streams; no silent substitutes (D-03) | judgment | Unchanged. **unverified-prohibition: human review recommended** (human item 9a) |
| 01-11 | No listening activity transmitted or persisted; diagnostics debug-only | test | **Flagged (fail-closed), unchanged.** The release ring buffer remains, and 01-16 adds focus entries to it (T-16-07 accepted). Human item 9b |

### Test Quality Audit

| Test File | Linked Req | Skipped | Circular | Assertion Level | Verdict |
|-----------|-----------|---------|----------|-----------------|---------|
| state_machine_test.dart (CR-02, IN-11) | PLAY-05, PLAY-10, STRM-05 | 0 | No | Exact command lists, state, generation, `focusHeld` | ✓ RED-first (verified), mutation-sensitive (M2) |
| radio_audio_handler_test.dart (CR-02, IN-11) | PLAY-05, STRM-05 | 0 | No | fakeAsync loads, resolves, Android request counts, media-session state | ✓ RED-first (verified), M1 and M2 sensitive |
| tracer_e2e_test.dart | PLAY-05 | 0 | No | Call-log order, widget text, lock and focus state | ✓ M2 sensitive |
| fakes.dart FakeAudioSessionPort | PLAY-05 | n/a | n/a | n/a | ✓ Models the stored request; ⚠️ throw path and event gating diverge from the plugin (IN-15) |

Debt markers (TBD/FIXME/XXX/TODO/HACK) in the six lib/fake files changed by 01-16: none.

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| state_machine.dart | 1474-1481, 1498-1503 | CR-01 row now unreachable; doc's example ("a start from Interrupted") is wrong because that start's ReleaseFocus clears `ducked` (IN-14) | ℹ️ Info | The stale doc example was removed by quick 261213-tmi; the CR-01 row stays as defence in depth |
| state_machine.dart | 1517-1540 | Interrupted unbounded (WR-02), now also holding focus | ⚠️ Warning | Carried forward; owner decision |
| stream_resolver.dart | 206-314 | `unknown` non-audio/* never handed to ExoPlayer (WR-03) | ⚠️ Warning | Phase 2 Radio Browser |
| bootstrap.dart | 41-96 | No failure handling before runApp (WR-04) | ⚠️ Warning | Carried forward |
| connectivity_port_impl.dart | 61-99 | Debounce loses same-type switches (WR-05) | ⚠️ Warning | Carried forward |
| release.yml | 92-99 | Signs without analyze/test (WR-06) | ⚠️ Warning | Carried forward |
| fakes.dart | 343-379 | Throw before store; events without held focus (IN-15) | 📋 Advisory | Test fidelity; see coincidental reliance |
| state_machine.dart | 906-907 | Stale `focusHeld` window after plugin-side abandon (IN-16) | 📋 Advisory | Self-correcting; unevidenced |
| .claude/CLAUDE.md | 58, 130, 210 | Still states minSdk 24 (IN-12) | ℹ️ Info | Owner follow-up |

WR-07 and IN-11 from the previous report are resolved: `play().ignore()` at line 110, and ClearNowPlaying in both fallback rows.

### Advisory (New Scope, Unevidenced)

| # | Finding | Category | Why Advisory |
|---|---------|----------|--------------|
| 1 | IN-16: a start reduced between the plugin's own abandon on AUDIOFOCUS_LOSS and the queued permanentLoss loads without a request, then is paused | other | New scope, review reasoning only; the window is milliseconds and ends Paused |
| 2 | IN-15: the fake's throw path and ungated events make one assertion vacuous | other | Test fidelity; the app code is correct on that path by reading |

### How the code review findings affect the must-haves

- **CR-02: resolved, confirmed independently.** I did not rely on the SUMMARY or the review. I read the pinned plugin sources (the stored request at `AndroidAudioManager.kt:345-364`, the gated `setActive(true)` in just_audio) and the four changed engine files. I ran the RED test (it fails), and I reproduced both mutations (each turns the intended tests red).
- **IN-11, WR-07: resolved** (code at the cited lines, tests green).
- **IN-14/15/16: info only.** None falsifies a must-have. IN-15 is recorded as coincidental reliance on truth 47.
- **WR-02..WR-06:** unchanged; no Phase 1 must-have falsified.

### Human Verification Required

1. **CR-02 device check** (01-16 Task 2): Play during a call from the app and from BT/car; Play after hang-up; a second call; a station tap while Interrupted; the Pitfall G headset PLAY after a 5-minute screen-off pause.
2. ~~**Owner decision: confirm or revert** the rule that a user start while Interrupted asks Android again (and so ends Paused during a call).~~ Resolved 2026-12-13 by the owner: reversed (quick 261213-tmi); a station picked during a call now waits and starts after hang-up.
3. **API 26 install and CI badging** (01-14).
4. **UAT test 6 re-run** (G-01-6).
5. **G-01-3 lock-screen controls.**
6. **PLAT-03 on Xiaomi and Samsung**, plus the FGS video.
7. **UAT tests 8 and 14**: headset, BT and car buttons; unplug and disconnect.
8. **UAT test 7 TalkBack.**
9. **Prohibition review**: official URLs (01-05), release diagnostics ring buffer (01-11).

Full test steps and expected results are in the frontmatter.

### Gaps Summary

No gaps remain. The single previous gap, CR-02, is closed at its root. The engine is now the only caller that activates the audio session: just_audio runs with activation off, and `setActive(true)` exists in one adapter. A start that does not own focus asks Android before it resolves anything. A refusal is given back inside the same command and reduces to Paused, so audio_session's stored request can no longer answer a later load with a false grant. I re-ran the relevant selections, confirmed that the RED commit really fails, and reproduced both planned mutations in a throwaway worktree. The rest of the phase shows no regressions in rotation, reconnect, ducking, unplug, PLAY-10, per-state locks or now-playing.

The status is `human_needed`, not `passed`. Playback phases need owner checks on a physical phone (D-16), and nine items are open. The most important is item 1, which proves on a device what the tests prove against a faithful fake. Item 2 is a pending product decision on one reversible rule.

---

_Verified: 2026-12-13T13:57:13Z_
_Verifier: Claude (gsd-verifier)_
