---
phase: 01-playback-engine-walking-skeleton
verified: 2026-12-14T05:33:38Z
status: passed
score: 52/52 must-haves verified
covered_files: [".github/workflows/ci.yml",".github/workflows/release.yml",".gitignore",".planning/REQUIREMENTS.md",".planning/ROADMAP.md",".planning/debug/lock-screen-media-controls-missing.md",".planning/debug/no-notification-after-refused-play.md",".planning/phases/01-playback-engine-walking-skeleton/01-01-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-01-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-02-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-02-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-03-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-03-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-04-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-04-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-05-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-05-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-06-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-06-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-07-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-07-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-08-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-08-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-09-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-09-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-10-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-10-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-11-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-11-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-12-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-12-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-13-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-13-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-14-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-14-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-15-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-15-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-16-PLAN.md",".planning/phases/01-playback-engine-walking-skeleton/01-16-SUMMARY.md",".planning/phases/01-playback-engine-walking-skeleton/01-UAT.md",".planning/phases/01-playback-engine-walking-skeleton/COVERAGE.md",".planning/phases/01-playback-engine-walking-skeleton/SKELETON.md",".planning/quick/261213-tmi-keep-resume-after-hang-up-when-a-station/261213-tmi-PLAN.md",".planning/quick/261213-tmi-keep-resume-after-hang-up-when-a-station/261213-tmi-SUMMARY.md",".planning/research/STACK.md","analysis_options.yaml","android/app/build.gradle.kts","android/app/src/main/AndroidManifest.xml","android/app/src/main/kotlin/bg/izk/radio/MainActivity.kt","android/app/src/main/res/drawable/ic_stat_radio.xml","android/app/src/main/res/drawable/launch_background.xml","android/app/src/main/res/raw/keep.xml","android/app/src/main/res/xml/network_security_config.xml","docs/RELEASE-SIGNING.md","lib/app/app.dart","lib/app/bootstrap.dart","lib/app/home_screen.dart","lib/core/network/app_http_client.dart","lib/core/network/media_http_client.dart","lib/core/network/user_agent.dart","lib/core/settings/settings_repository.dart","lib/core/text/cp1251.dart","lib/core/text/icy_charset.dart","lib/core/text/sanitize.dart","lib/features/catalog/application/catalog_providers.dart","lib/features/catalog/data/debug_stations.dart","lib/features/catalog/data/phase1_stations.dart","lib/features/catalog/data/station_directory.dart","lib/features/catalog/domain/station.dart","lib/features/playback/application/playback_providers.dart","lib/features/playback/domain/audio_engine.dart","lib/features/playback/domain/engine_diagnostics.dart","lib/features/playback/domain/engine_strings.dart","lib/features/playback/domain/media_id.dart","lib/features/playback/domain/now_playing.dart","lib/features/playback/domain/play_context.dart","lib/features/playback/domain/playback_status.dart","lib/features/playback/domain/retry_budget.dart","lib/features/playback/engine/audio_service_engine.dart","lib/features/playback/engine/audio_session_port_impl.dart","lib/features/playback/engine/connectivity_port_impl.dart","lib/features/playback/engine/icy/now_playing_parser.dart","lib/features/playback/engine/just_audio_stream_player.dart","lib/features/playback/engine/media_session_mapping.dart","lib/features/playback/engine/ports.dart","lib/features/playback/engine/radio_audio_handler.dart","lib/features/playback/engine/reconnect_policy.dart","lib/features/playback/engine/resolver/m3u_parser.dart","lib/features/playback/engine/resolver/playlist_text.dart","lib/features/playback/engine/resolver/pls_parser.dart","lib/features/playback/engine/resolver/stream_resolver.dart","lib/features/playback/engine/state_machine.dart","lib/features/playback/engine/wifi_lock_channel.dart","lib/features/playback/presentation/debug_panel.dart","lib/features/playback/presentation/mini_player.dart","lib/features/playback/presentation/state_label.dart","lib/l10n/app_bg.arb","lib/l10n/app_en.arb","lib/l10n/app_localizations.dart","lib/l10n/app_localizations_bg.dart","lib/l10n/app_localizations_en.dart","lib/main.dart","pubspec.lock","pubspec.yaml","test/app/tracer_e2e_test.dart","test/core/network/http_clients_test.dart","test/core/settings/settings_repository_test.dart","test/core/text/cp1251_test.dart","test/core/text/sanitize_test.dart","test/features/catalog/phase1_stations_test.dart","test/features/catalog/station_test.dart","test/features/playback/domain/media_id_test.dart","test/features/playback/engine/audio_session_port_impl_test.dart","test/features/playback/engine/connectivity_port_impl_test.dart","test/features/playback/engine/icy/now_playing_parser_test.dart","test/features/playback/engine/media_session_mapping_test.dart","test/features/playback/engine/radio_audio_handler_test.dart","test/features/playback/engine/reconnect_policy_test.dart","test/features/playback/engine/resolver/playlist_parsers_test.dart","test/features/playback/engine/resolver/stream_resolver_test.dart","test/features/playback/engine/state_machine_test.dart","test/features/playback/engine/wifi_lock_channel_test.dart","test/features/playback/presentation/debug_panel_test.dart","test/features/playback/presentation/mini_player_test.dart","test/support/fakes.dart"]
covered_digest: "v1:sha256:01adbd1e9d6cbafcea73bc010c1bddb75cf0f4e3474ba3fadfda4ad4a1f7ae6f"
behavior_unverified: 0
overrides_applied: 2
overrides:
  - must_have: "In a release build the stations together cover MP3, AAC+, HLS including non-.m3u8, a .pls/.m3u playlist URL, a plain http:// stream and a windows-1251 station"
    reason: "D-02/D-03 owner decision 2026-09-25 (option-a/option-c): no official .pls/.m3u, non-.m3u8 HLS or verified cp1251 endpoint exists for the chosen stations, and D-03 forbids substitutes. The capability is covered by resolver, sniff and cp1251 golden tests and the debug HLS-sniff station; release coverage moves to the Phase 2 catalogue."
    accepted_by: "owner (ifchy)"
    accepted_at: "2026-09-26T05:23:16Z"
  - must_have: "SC2/PLAY-02/03: the user can play, pause and stop from the notification, lock screen, wired headset, Bluetooth headset and car Bluetooth"
    reason: "Notification and lock-screen controls pass on a device (UAT 3, 78; G-01-3 was device configuration). The wired, Bluetooth and car button paths are covered by tests (tracer e2e headset click, MediaButton next/previous, skipToNext/skipToPrevious), but no hardware was available. The owner closed the phase without that hardware on 2026-12-14 and recorded UAT tests 8 and 14 as deferred follow-ups (01-UAT.md, Deferred Follow-Ups)."
    accepted_by: "owner (ifchy)"
    accepted_at: "2026-12-14T05:30:22Z"
re_verification:
  previous_status: human_needed
  previous_score: 48/50
  gaps_closed: []
  gaps_remaining: []
  regressions: []
advisory:
  - finding: "IN-16: after the plugin abandons focus itself on AUDIOFOCUS_LOSS, focusHeld stays true until the queued permanentLoss is reduced, so a start reduced in that window loads without a new request; permanentLoss then pauses it"
    category: other
    reason: "Raised by 01-REVIEW.md as Info. A millisecond window that ends Paused. Since quick 261213-tmi a pick in that window while Interrupted only switches the station (no load), so the window is narrower than before. A reducer test for Playing -> UserPlay(B) -> permanentLoss -> Paused, focusHeld false, would pin the rule"
    evidence_status: "none provided: review reasoning only, no test or reproduction"
  - finding: "IN-15: FakeAudioSessionPort throws activateError before storing the request and delivers focus/noisy events with no request held, so the throw test's requestCached assertion cannot fail"
    category: other
    reason: "Test fidelity only. The handler releases inside the command on a throw (radio_audio_handler.dart RequestFocus arm, verified by reading). Fix: store the request before throwing in the fake, as the review proposes"
    evidence_status: "none provided: no behaviour of the app is shown to be wrong"
behavior_unverified_items: []
coincidental_reliance_items:
  - truth: "01-16 truth 5: a focus request that throws is handled as a refusal and nothing is held"
    reason: fixture-only
    harden: "In fakes.dart, set _requestCached (and androidRequests) before throwing activateError, as audio_session does at AndroidAudioManager.kt:362-364, so 'requestCached false' proves the in-command release on a throw (IN-15)"
human_verification: []
---

# Phase 1: Playback Engine & Walking Skeleton Verification Report

**Phase Goal:** As a listener in Bulgaria, I want to start a Bulgarian station on my Android phone and have it keep playing on its own through screen-off, calls, headphone changes, network switches and dead primary streams, with live audio, correct Cyrillic now-playing and working media controls, so that I can listen without having to babysit the app.
**Verified:** 2026-12-14T05:33:38Z (HEAD dab9268)
**Status:** passed
**Re-verification:** Yes. The previous report (2026-12-13T13:57Z, commit 4eeea8b) was `human_needed` with no gaps. After it, quick task 261213-tmi changed the engine (71db1ea test, 2831476 fix). The report was then hand-edited (76d2269), but its fingerprint was never recomputed. I verified the new code independently: I confirmed the RED commit fails, ran a fresh mutation, and ran the full suite. The owner's completed UAT (01-UAT.md: 79 pass, 0 issues, 3 skipped) resolves the nine open human items.

MVP mode: ROADMAP marks the phase `**Mode:** mvp`. The goal is a valid user story; its outcome is "I can listen without having to babysit the app".

## User Flow Coverage

| Step | Expected | Evidence | Status |
|------|----------|----------|--------|
| Open app | 5 stations, BG UI, no ТЕСТ entries | `home_screen.dart`, `phase1_stations.dart`; UAT 1 pass | ✓ |
| Start a station | Audio within ~3 s; notification shows the station | tap → engine → `playFromMediaId` → RequestFocus → grant → Resolve/Load; tracer e2e green; UAT 2, 5 pass | ✓ |
| Control without opening the app | Notification and lock-screen controls | UAT 3 pass (notification); lock screen G-01-3 resolved as device configuration, owner confirmed controls work (UAT 78) | ✓ |
| Screen off, background | Keeps playing 60 min on Xiaomi and Samsung | UAT 4 pass (owner phone); UAT 81 pass (Xiaomi and Samsung, Wi-Fi and 4G, FGS video recorded) | ✓ |
| Network switches, dead primary | Back within ~10 s; fallback plays; bounded budget | PLAY-07/PLAY-08 reducer and handler selections green in the full run; UAT 11, 12, 16 pass | ✓ |
| Calls | Call pauses and resumes after hang-up; Play during a call plays nothing; a station picked during a call plays after hang-up | CR-02 reducer +15, handler +14 pass; "picked while Interrupted" reducer +3, handler +3 pass; UAT 13, 76, 77 pass | ✓ |
| Navigation prompts | Duck, then restore | CR-01 rows green; UAT 13 pass | ✓ |
| Headphone changes | Unplug or BT disconnect pauses | `BecomingNoisy` → `_pause`, tests green; device check deferred (UAT 14, see Acknowledged Gaps) | ✓ code / deferred on hardware |
| Cyrillic now-playing | Full line, at once, never stale | G-01-6 handler +14, IN-11 +3/+1 pass; UAT 75 pass | ✓ |
| Outcome | "Listen without babysitting the app" | Every flow step passes on a device, except the headset/BT/car buttons, which the owner deferred for lack of hardware | ✓ |

## Goal Achievement

### Observable Truths

Truths 1-50 come from the previous report. Since 4eeea8b, only one `lib/` file changed (`state_machine.dart`, quick 261213-tmi). Truths that depend on it (43-48) were fully re-verified. The other truths were checked for regressions through the full suite at HEAD. Truths 51-52 are the 261213-tmi must-haves that are not already in truth 46.

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | SC1: each of the ~5 stations plays in a release build | ✓ VERIFIED | UAT 5 pass; catalogue files unchanged |
| 2 | SC1 (original wording): release lineup covers .pls/.m3u, non-.m3u8 HLS, windows-1251 | PASSED (override) | Override: D-02/D-03 owner decision, accepted by owner (ifchy) on 2026-09-26. ROADMAP SC1 amended |
| 3 | SC1/STRM-05: Cyrillic now-playing, cleared on switch | ✓ VERIFIED | Handler G-01-6 +14, IN-11 pass; UAT 75 pass (release build, mid-song start, HLS switch) |
| 4 | SC2/PLAT-03: 60 min screen-off on Xiaomi and Samsung | ✓ VERIFIED | UAT 81 pass (both OEMs, Wi-Fi and 4G, FGS video recorded). Previously UNCERTAIN |
| 5 | SC2/PLAY-02/03: controls from notification, lock screen, wired, BT, car BT | PASSED (override) | Notification (UAT 3) and lock screen (UAT 78, G-01-3 resolved: face-unlock bypass hides the keyguard stack on Android 15; `.planning/debug/lock-screen-media-controls-missing.md`) pass on a device. Wired/BT/car: button paths covered by tests; hardware check deferred by the owner on 2026-12-14 (UAT 8). See Acknowledged Gaps |
| 6 | APP-07: controls work with the notification permission denied | ✓ VERIFIED | UAT 9; manifest unchanged |
| 7 | SC2/PLAT-06: after Stop no notification, FGS, wake lock, Wi-Fi lock or focus | ✓ VERIFIED | Per-state group green in the full run; UAT 10 |
| 8 | SC3/PLAY-07: network switch or drop → audio back at the live edge | ✓ VERIFIED | Reducer PLAY-07 rows green (full run); UAT 11 |
| 9 | SC3/PLAY-08: a dead primary falls back | ✓ VERIFIED | Reducer and handler rotation rows green (full run); UAT 16 |
| 10 | SC3: retries stop after a bounded budget | ✓ VERIFIED | Budget rows green; UAT 12 |
| 11 | SC4/PLAY-05: a call pauses the radio and it resumes after hang-up; another media app pauses it | ✓ VERIFIED | Activation gates unchanged since 4eeea8b; handler "calls, navigation prompts" and CR-02 selections green; UAT 13, 76 step (3) pass |
| 12 | SC4/PLAY-05: navigation prompts duck, then restore (CR-01) | ✓ VERIFIED | CR-01 rows green; UAT 13 |
| 13 | SC4/PLAY-06: unplug or BT disconnect pauses and stays paused | ✓ VERIFIED (logic) | `becoming noisy` reducer and handler tests green; receiver registered on the engine's grant. Hardware route deferred (UAT 14, Acknowledged Gaps) |
| 14 | SC4/PLAY-11: resume after a 5-min pause is live | ✓ VERIFIED | `_resume` → `_start` → fresh Resolve, no seek; UAT 15 |
| 15 | SC4/PLAY-10: nothing restarts playback the user paused or stopped | ✓ VERIFIED | Reducer `start nothing` +27 and handler +5 pass at HEAD |
| 16 | SC5/PLAT-01: minSdk 26, targets 36 | ✓ VERIFIED | `build.gradle.kts` unchanged; UAT 79 pass (API 26 emulator install and play; owner confirmed the CI badging shows minSdkVersion 26 / targetSdkVersion 36) |
| 17 | SC5/PLAT-04: every PR runs analyze and test; stale codegen fails CI | ✓ VERIFIED | ci.yml unchanged; at HEAD `flutter analyze`: no issues; `flutter test`: 647 pass |
| 18 | SC5/PLAT-04: v* tags build a signed AAB/APK and fail closed without secrets | ✓ VERIFIED (workflow) | release.yml unchanged |
| 19 | SC5: no key or secret in the public repo | ✓ VERIFIED | Since 4eeea8b only `.planning/`, `lib/` and `test/` files changed |
| 20 | SC5/APP-06: first-launch date stored once | ✓ VERIFIED | Unchanged; settings tests green |
| 21 | SC5/PLAT-06: no tracking SDK | ✓ VERIFIED | pubspec unchanged |
| 22 | 01-03: BG/EN UI, accessible mini-player, no seek | ✓ VERIFIED | Mini-player accessibility tests green; UAT 80 TalkBack pass |
| 23 | 01-07 (amended per G-01-7): media-card icon; channel 'Възпроизвеждане' | ✓ VERIFIED | Unchanged; UAT 7 pass |
| 24 | 01-04: resolver limits and allow-list; AppHttpClient HTTPS-only | ✓ VERIFIED | Unchanged; tests green |
| 25 | 01-05/01-11: no debug stations or panel in release | ✓ VERIFIED | Unchanged; UAT 1 |
| 26 | 01-09/PLAY-03: headset/car next and previous step through the list | ✓ VERIFIED (logic) | `next and previous` tests green; during a call a pick now switches the waiting station (truth 46). Hardware check deferred (UAT 8) |
| 27 | 01-10/D-10: one engine-level RetryBudget preset | ✓ VERIFIED | Unchanged |
| 28 | 01-13: Wi-Fi lock only in Connecting, Playing, Buffering, Reconnecting | ✓ VERIFIED | Per-state group green in the full run |
| 29 | 01-13: another app pauses for good; a swipe while paused ends the service | ✓ VERIFIED | permanentLoss → `_pause` → ReleaseFocus; unchanged |
| 30 | 01-12: offline wait, one fresh connection per outage, connectivity after pause starts nothing | ✓ VERIFIED | Green in the full run |
| 31 | 01-14: CI and release reject any APK that is not minSdk 26 / targetSdk 36 | ✓ VERIFIED | `ci.yml`, `release.yml` unchanged; UAT 79 (CI badging) |
| 32 | 01-14: while ducked in an active state, gainAfterPause gives exactly one SetVolume(1.0) | ✓ VERIFIED | CR-01 reducer rows green |
| 33 | 01-14: a focus gain outside Interrupted never starts playback | ✓ VERIFIED | `start nothing` +27 |
| 34 | 01-14: bootstrap uses AudioSessionConfiguration.music() | ✓ VERIFIED | bootstrap.dart unchanged |
| 35 | 01-14: owner guide and planning contract say Android 8.0 / minSdk 26 | ✓ VERIFIED | Unchanged; `.claude/CLAUDE.md` still says 24 (IN-12, info) |
| 36 | 01-15: a mid-song start shows the song at the first ready snapshot | ✓ VERIFIED | G-01-6 +14; UAT 75 |
| 37 | 01-15: while Playing, title = station name, artist = full line | ✓ VERIFIED | `media_session_mapping.dart` unchanged; UAT 75 |
| 38 | 01-15: a held title is discarded on every generation change before ready | ✓ VERIFIED | G-01-6 green. The new switch row bumps the generation, so a held title from the old station is discarded the same way |
| 39 | 01-15: a title stamped with an older generation never shows | ✓ VERIFIED | G-01-6 green |
| 40 | 01-15: latest pre-ready title wins; junk shows nothing | ✓ VERIFIED | G-01-6 green |
| 41 | 01-15: post-ready title at once; an unchanged title republishes nothing | ✓ VERIFIED | G-01-6 green |
| 42 | 01-15: non-playing states keep their D-09 text | ✓ VERIFIED | Unchanged |
| 43 | 01-16: Play during a call (from Idle, Paused or Error) plays nothing: focus is asked before any resolve or load, and a refusal shows Paused with no rotation, reconnect or connect timer | ✓ VERIFIED | `_start` at HEAD: `ownsFocus = state.focusHeld`; without focus the commands are `[CancelAllTimers, StopTransport, ClearNowPlaying, RequestFocus(g)]`. Paused, Idle and Error all have `focusHeld` false, because every row that releases focus clears it. CR-02 reducer +15 and handler +14 pass at HEAD; UAT 76 step (1) pass |
| 44 | 01-16: after a refusal the request is given back at once; after hang-up Play starts; the next call pauses and resumes it with no new request | ✓ VERIFIED | Handler RequestFocus arm unchanged since 4eeea8b (M1 evidence carries forward); CR-02 handler +14 pass; UAT 76 steps (2, under the G-01-76 corrected truth) and (3) pass |
| 45 | 01-16: the engine is the single owner of activation; focus is requested only by a start that does not own it | ✓ VERIFIED | `_start` has exactly three callers: UserPlay outside Interrupted, `_resume` (Paused/Error, `focusHeld` false) and `_resumeAfterInterruption` (`focusHeld` true, so no request). The removed `afterGain` parameter and the stale wording are gone from `lib/` and `test/` (grep) |
| 46 | 01-16 + quick 261213-tmi: a station picked while Interrupted (tap, playFromMediaId, headset/BT/car next or previous) plays nothing over the call and keeps the radio Interrupted on the new station, with focus held and no request; after hang-up the gain starts the new station live from its start stream with one load and no request | ✓ VERIFIED | `_reduce` routes `UserPlay … when state.status is Interrupted` to `_switchWhileInterrupted`, ahead of the unguarded arm. That row emits exactly `_interruptCommands` = `[CancelAllTimers, ClearNowPlaying, StopTransport]` and leaves `focusHeld` and `ducked` unchanged. `copyWith` uses an `_unset` sentinel, so `lastWorkingStreamIndex: null` really clears it, and `_resumeAfterInterruption` starts from `startStreamIndex`. `UserResume` in Interrupted is `_unchanged`. Tests: reducer +3 and handler +3 pass at HEAD. **The verifier ran them at RED 71db1ea: reducer 0/3 and handler 0/3** (handler: expected Interrupted(Фокус Б), actual Paused). **Mutation M3** (`focusHeld: false` added to the switch row, scratch worktree): reducer 0/3 and handler 0/3, so the tests are load-bearing. UAT 77 pass on a device |
| 47 | 01-16: after a refusal nothing is held; a throwing request is a refusal; two presses in one call both stay paused | ✓ VERIFIED (coincidental-reliance) | Per-state and CR-02 rows green. The throw test still relies on the fake throwing before it stores the request (IN-15, fixture-only) |
| 48 | 01-16: a stale grant or refusal changes nothing; a refusal never pauses a playing station; resting states start nothing | ✓ VERIFIED | `_awaitsFocus` requires Connecting, so a grant or refusal for a superseded generation after a switch is a no-op; `start nothing` +27 |
| 49 | 01-16: the request runs only after Connecting (playing: true, loading) is published (Pitfall G) | ✓ VERIFIED | `_drain` applies before it executes; the handler test is green. The device headset step after a 5-min pause is deferred with UAT 8 |
| 50 | 01-16: a same-station fallback clears now-playing (IN-11); a mid-song start still shows the held title (G-01-6) | ✓ VERIFIED | IN-11 reducer +3 and handler +1 pass at HEAD; G-01-6 +14 |
| 51 | 261213-tmi: a duck in progress when the call came is kept through the switch, and the gain restores full volume before the new station resolves | ✓ VERIFIED | `_switchWhileInterrupted` copies `ducked` through; `_resumeAfterInterruption` sets `ducked: false` and emits SetVolume(1.0). The reducer "picked while Interrupted and ducked" test passes at HEAD and failed at RED (`ducked` expected true, actual false) |
| 52 | 261213-tmi: `flutter analyze` and `flutter test` pass; STATE.md records the owner decision | ✓ VERIFIED | The verifier ran both at HEAD dab9268: "No issues found!"; "+647: All tests passed!". STATE.md lines 144-145 mark the old rule superseded and record "Resume after hang-up" |

**Score:** 52/52 truths verified (2 overrides included; 0 present-but-behavior-unverified). 0 UNCERTAIN, 0 FAILED.

### Acknowledged Gaps

The owner accepted these on 2026-12-14 and closed the phase without the hardware (01-UAT.md, Deferred Follow-Ups). They are deferred follow-ups, not blockers. The code paths behind them are covered by automated tests; only the check on physical hardware is missing.

| # | Item | Covered in code/tests by | Still unverified on hardware | Follow-up |
|---|------|--------------------------|------------------------------|-----------|
| 1 | UAT 8: play/pause and next/previous from a wired headset, a Bluetooth headset and car Bluetooth (SC2, PLAY-02, PLAY-03) | Tracer e2e headset click (pause, resume, stop); `next and previous` handler tests (MediaButton.next/previous, skipToNext/skipToPrevious); the "picked while Interrupted" handler cases for next and previous | Real button delivery through MediaButtonReceiver on wired, BT and car routes | Re-test when the hardware is available. Phase 3 SC2 later re-checks next/previous from the steering wheel or a headset over favourites, but not play/pause or unplug |
| 2 | UAT 14: unplugging wired headphones or disconnecting Bluetooth while playing pauses it, keeps it paused and does not switch to the speaker (SC4, PLAY-06) | `BecomingNoisy` → `_pause` reducer and handler tests; noisy receiver registered on the engine's grant | Real ACTION_AUDIO_BECOMING_NOISY on a route change | Re-test when the hardware is available |
| 3 | CR-02 device-check steps that need hardware: Bluetooth or car PLAY during a call; the Pitfall G headset PLAY after a 5-minute screen-off pause | Handler CR-02 parametrized entry points (headset/BT/car) and the Pitfall G ordering test | Android 15+ FGS start window from a hardware button | Run together with item 1 |

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/features/playback/engine/state_machine.dart` | `_switchWhileInterrupted`; UserPlay guarded on Interrupted; `_start` back to `ownsFocus = state.focusHeld`; shared `_interruptCommands`, `_clampStart` | ✓ VERIFIED | Lines 797-811 (routing), 895-898 (`_clampStart`), 911-954 (`_start`), 974-1003 (switch row), 1607-1611 (`_interruptCommands`), 1621-1630 (resume after the call) |
| `test/features/playback/engine/state_machine_test.dart` | Three "picked while Interrupted" reducer tests | ✓ VERIFIED | Lines 2475, 2526, 2576; RED-first confirmed |
| `test/features/playback/engine/radio_audio_handler_test.dart` | Handler test parametrized over tap, next and previous | ✓ VERIFIED | Line 2653; RED-first confirmed |
| `lib/features/playback/engine/ports.dart`, `audio_session_port_impl.dart`, `just_audio_stream_player.dart`, `radio_audio_handler.dart`, `test/support/fakes.dart`, `COVERAGE.md` | 01-16 artifacts | ✓ VERIFIED | Unchanged since 4eeea8b (git diff); previous evidence carries forward |

### Key Link Verification

| From | To | Via | Status |
|------|----|-----|--------|
| `_reduce` UserPlay arm | `_switchWhileInterrupted` | `when state.status is Interrupted`, before the unguarded arm | WIRED (the M3 mutation and the RED run show the routing is load-bearing) |
| `_focusChanged` gainAfterPause in Interrupted | `_resumeAfterInterruption` → `_start` | `focusHeld` still true → StartTimer(connect) + Resolve, no RequestFocus | WIRED (reducer R2 asserts the exact command list) |
| Handler `playFromMediaId` / `_skip` | `UserPlay` | `radio_audio_handler.dart:237, 267` | WIRED |
| Handler `play()` in Interrupted | `UserResume` → `_unchanged` | `_resume` matches only Paused and Error | WIRED (no path plays over a call) |
| state_machine `_start` | handler `_execute` | `RequestFocus(g)` → `_session.activate()` → FocusGranted/FocusDenied | WIRED (unchanged) |
| just_audio_stream_player | just_audio `play()` | `handleAudioSessionActivation: false` | WIRED (unchanged) |

### Data-Flow Trace (Level 4)

| Artifact | Data | Source | Real data | Status |
|----------|------|--------|-----------|--------|
| Notification / mini-player during a call | station + 'Прекъснато' | `_switchWhileInterrupted` → `PlaybackStatus.interrupted(station: pick)` → `_publishStatus` → `mediaItemFor` | Yes (UAT 77 shows the new station as 'Прекъснато') | ✓ FLOWING |
| Notification / lock screen | MediaItem.artist | ICY → parse → `_setNowPlaying` → `mediaItemFor`; cleared on switch and fallback | Yes | ✓ FLOWING |
| Player start | focus grant | Android → `setActive(true)` result → FocusGranted/FocusDenied → reducer | Yes | ✓ FLOWING |

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|----------|---------|--------|--------|
| Static analysis | `flutter analyze` (HEAD) | No issues found | ✓ PASS |
| Full suite (run once) | `flutter test` (HEAD) | +647, all passed | ✓ PASS |
| Station picked during a call | `--plain-name "picked while Interrupted"` reducer / handler | +3 / +3 | ✓ PASS |
| CR-02 | `--plain-name "CR-02"` reducer / handler | +15 / +14 | ✓ PASS |
| PLAY-10 | `--plain-name "start nothing"` reducer / handler | +27 / +5 | ✓ PASS |
| IN-11 | reducer / handler | +3 / +1 | ✓ PASS |
| G-01-6 | handler | +14 | ✓ PASS |
| Widget tracer | `flutter test test/app/tracer_e2e_test.dart` | +2 | ✓ PASS |
| Fail-first | the new tests at RED 71db1ea (scratch worktree) | reducer `+0 -3`, handler `+0 -3`; assertion failures, not compile errors | ✓ PASS (RED really red) |
| Mutation M3 | `focusHeld: false` in `_switchWhileInterrupted` (scratch worktree at HEAD) | reducer `+0 -3`, handler `+0 -3` | ✓ PASS (tests load-bearing) |
| Commits | `verify.commits 71db1ea 2831476 76d2269` | all valid | ✓ PASS |

The scratch worktree was removed. `git status` matches the start of this run: only the three orchestrator state files are modified.

### Probe Execution

No `scripts/*/tests/probe-*.sh` exist, and no plan declares a probe. Step 7c: N/A.

### Requirements Coverage

All 20 phase IDs appear in the union of the plans' `requirements:` fields (01-01..01-16; quick 261213-tmi adds PLAY-05, PLAY-03 and PLAY-10). REQUIREMENTS.md maps exactly these 20 to Phase 1. None is orphaned.

| Requirement | Source Plans | Status | Evidence |
|-------------|--------------|--------|----------|
| PLAY-01 | 01,07,10,13 | ✓ SATISFIED | FGS table; UAT 4, 10, 81 |
| PLAY-02 | 01,06,07,08,15 | ✓ SATISFIED | Notification and lock screen on a device (UAT 3, 78); hardware buttons deferred (override) |
| PLAY-03 | 01,09,13,tmi | ✓ SATISFIED (logic; override for hardware) | Next/previous tests; hardware check deferred (UAT 8) |
| PLAY-05 | 13,14,16,tmi | ✓ SATISFIED | CR-02 and switch-during-call tests; UAT 13, 76, 77 |
| PLAY-06 | 13 | ✓ SATISFIED (logic) | Becoming-noisy tests; hardware check deferred (UAT 14) |
| PLAY-07 | 10,11,12 | ✓ SATISFIED | UAT 11 (WR-05 caveat) |
| PLAY-08 | 05,09,11 | ✓ SATISFIED | UAT 16 |
| PLAY-10 | 09,10,12,13,16,tmi | ✓ SATISFIED | 'start nothing' +27/+5 |
| PLAY-11 | 01,03,09,10 | ✓ SATISFIED | UAT 15 |
| STRM-01 | 01,05 | ✓ SATISFIED | UAT 5 |
| STRM-02 | 04,05 | ✓ SATISFIED (override for release) | Sniff tests + debug station |
| STRM-03 | 04,05 | ✓ SATISFIED (override for release) | Resolver tests |
| STRM-04 | 01,04,05 | ✓ SATISFIED | БГ Радио http:// |
| STRM-05 | 05,06,08,15,16 | ✓ SATISFIED | G-01-6 + IN-11; UAT 75 |
| APP-06 | 07,11 | ✓ SATISFIED | WR-04 caveat |
| APP-07 | 01,02,07,13 | ✓ SATISFIED | UAT 9 |
| PLAT-01 | 02,14 | ✓ SATISFIED | Gradle; UAT 79 (API 26 install, CI badging) |
| PLAT-03 | 13 | ✓ SATISFIED | UAT 81 (Xiaomi, Samsung) |
| PLAT-04 | 02 | ✓ SATISFIED | WR-06 caveat |
| PLAT-06 | 01,02,13 | ✓ SATISFIED with caveat | WR-02 (Interrupted unbounded, holds focus); UAT 10 |

The REQUIREMENTS.md traceability table still shows "Gaps Found" or "Pending" for these rows. That is tracker state for the orchestrator to update, not a code gap.

### Prohibitions

| Plan | Statement (short) | Tier | Disposition |
|------|-------------------|------|-------------|
| 01-16 / tmi | MUST NOT play over a call; no Load for a refused start or for a station picked during a call | test | ✓ Enforced. Handler tests keep loads at 1 for 10 fake minutes with focus refused. Fail-first at RED 5dbd59c (previous report) and 71db1ea (this run); mutations M1, M2 (previous) and M3 (this run) |
| 01-13 | No unrequested audio | test | ✓ Enforced ('start nothing' +27/+5) |
| 01-05 | Only official streams; no silent substitutes (D-03) | judgment | ✓ Resolved by owner disposition: UAT 82(a), 2026-12-14, "every shipped stream URL is the station's own official, publicly offered stream" |
| 01-11 | No listening activity transmitted or persisted; diagnostics log only in memory and only in debug/profile builds | test | ✓ Resolved by explicit owner disposition (accepted deviation): UAT 82(b), 2026-12-14, "keep the 50-entry in-memory diagnostics log in release builds". The log is in memory only and never transmitted or persisted, and there is still no tracking SDK. The "only in debug/profile" clause is waived by the owner. No enforcing test exists for that clause; it is recorded as an accepted deviation, not as test-enforced |

### Test Quality Audit

| Test File | Linked Req | Skipped | Circular | Assertion Level | Verdict |
|-----------|-----------|---------|----------|-----------------|---------|
| state_machine_test.dart ("picked while Interrupted", CR-02, IN-11) | PLAY-05, PLAY-03, PLAY-10 | 0 | No | Exact command lists, state, generation, `focusHeld`, `ducked` | ✓ RED-first (verified), M3-sensitive |
| radio_audio_handler_test.dart ("picked while Interrupted", CR-02) | PLAY-05, PLAY-03 | 0 | No | fakeAsync load counts, Android request counts, published status | ✓ RED-first (verified), M3-sensitive |
| tracer_e2e_test.dart | PLAY-05, PLAY-02 | 0 | No | Call-log order, widget text, lock and focus state | ✓ |
| fakes.dart FakeAudioSessionPort | PLAY-05 | n/a | n/a | n/a | ✓ Models the stored request; ⚠️ the throw path diverges from the plugin (IN-15) |

No skipped tests (the `.skip(1)` matches in the handler test are stream operators). No debt markers (TBD/FIXME/XXX/TODO/HACK) in the three files quick 261213-tmi changed.

### Decision Coverage

`check.decision-coverage-verify`: 17/17 trackable CONTEXT.md decisions honored by shipped artifacts. Non-blocking gate.

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| state_machine.dart | CR-01 row doc (~1535-1541) | CR-01 row now unreachable (IN-14); the stale example was removed by 261213-tmi | ℹ️ Info | Kept as defence in depth |
| state_machine.dart | `_interrupt` (~1590) | Interrupted unbounded and holding focus (WR-02) | ⚠️ Warning | Carried forward; owner decision; not a must-have failure |
| stream_resolver.dart | 206-314 | `unknown` non-audio/* never handed to ExoPlayer (WR-03) | ⚠️ Warning | Phase 2 Radio Browser |
| bootstrap.dart | 41-96 | No failure handling before runApp (WR-04) | ⚠️ Warning | Carried forward |
| connectivity_port_impl.dart | 61-99 | Debounce loses same-type switches (WR-05) | ⚠️ Warning | Carried forward |
| release.yml | 92-99 | Signs without analyze/test (WR-06) | ⚠️ Warning | Carried forward |
| fakes.dart | 343-379 | Throws before it stores the request; delivers events without held focus (IN-15) | 📋 Advisory | Test fidelity |
| state_machine.dart | `_start` | Stale `focusHeld` window after a plugin-side abandon (IN-16) | 📋 Advisory | Self-correcting; unevidenced |
| .claude/CLAUDE.md | 58, 130, 210 | Still states minSdk 24 (IN-12) | ℹ️ Info | Owner follow-up |

No 🛑 Blocker. `state_machine.dart` changed since the previous `verified:` timestamp, so I re-scanned it in full. It has no debt markers, and no new finding has evidence.

### Advisory (New Scope, Unevidenced)

| # | Finding | Category | Why Advisory |
|---|---------|----------|--------------|
| 1 | IN-16: a start reduced between the plugin's own abandon on AUDIOFOCUS_LOSS and the queued permanentLoss loads without a request, then is paused | other | Carried forward; review reasoning only; the window is milliseconds and ends Paused |
| 2 | IN-15: the fake's throw path and ungated events make one assertion vacuous | other | Carried forward; test fidelity; the app code is correct on that path by reading |

### How the owner UAT resolves the previous human items

| Previous item | Resolution |
|---------------|------------|
| 1. CR-02 device check | UAT 76 pass. Step (2): under the corrected truth of G-01-76, no notification card appears after a refused start from Stop. This is Android SystemUI behaviour: an inactive resume card stays hidden until the session plays (`.planning/debug/no-notification-after-refused-play.md`). Play from the mini-player after hang-up works. UAT 77 pass (switching station during a call). BT/car PLAY during a call and the Pitfall G headset step were not run (no hardware); they are in Acknowledged Gaps item 3 |
| 2. Interrupted-start rule | Resolved 2026-12-13 by the owner ("Resume after hang-up"), implemented by 261213-tmi; verified as truth 46 |
| 3. API 26 install and CI badging | UAT 79 pass |
| 4. UAT 6 re-run (G-01-6) | UAT 75 pass |
| 5. G-01-3 lock screen | Resolved: face-unlock skip-lock-screen bypass hides the keyguard notification stack on Android 15 (device configuration). The owner confirmed lock-screen controls work with it off (UAT 78; `.planning/debug/lock-screen-media-controls-missing.md`) |
| 6. PLAT-03 on Xiaomi and Samsung, plus the FGS video | UAT 81 pass |
| 7. UAT 8 and 14 (hardware) | Owner accepted closing without hardware on 2026-12-14; see Acknowledged Gaps and override 2 |
| 8. TalkBack | UAT 80 pass |
| 9. Prohibition review | UAT 82: (a) official streams confirmed; (b) release ring buffer accepted (keep) |

### Human Verification Required

None open. Every previous item is resolved by the owner's UAT or recorded under Acknowledged Gaps with the owner's acceptance.

### Gaps Summary

No gaps. The only code change since the last report, quick 261213-tmi, does what it claims, and I checked it directly rather than relying on its SUMMARY. A station picked during a call goes to a dedicated reducer row. That row keeps the radio Interrupted on the new station, emits only the interrupt commands, and leaves focus and the duck untouched. The call-end gain then starts the new station from its start stream with no new focus request. The shared `_interruptCommands` and `_clampStart` are wired, and the `copyWith` sentinel really clears the old station's stream state. Play from a resting state during a call is still refused and stays Paused. The new tests failed at RED 71db1ea, and they fail under a fresh mutation, so they prove the behaviour. `flutter analyze` is clean, and all 647 tests pass at HEAD.

The owner's UAT closed every device item from the previous report. The one exception is the hardware-button and route-change checks (UAT 8 and 14). The owner explicitly deferred these on 2026-12-14; they are recorded as an override on truth 5 and listed under Acknowledged Gaps for a later re-test. The phase goal holds on a device: start, background playback on the named OEMs, network recovery, calls (including Play and a station switch during a call), ducking, live resume, Cyrillic now-playing, and notification and lock-screen controls.

---

_Verified: 2026-12-14T05:33:38Z_
_Verifier: Claude (gsd-verifier)_
