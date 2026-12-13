---
gsd_state_version: "1.0"
milestone: v1.0
current_phase: 01
current_phase_name: Playback Engine & Walking Skeleton
status: executing
stopped_at: Completed 01-16-PLAN.md
last_updated: "2026-12-13T13:44:28.739Z"
last_activity: 2026-12-13
last_activity_desc: Phase 01 execution started
state_head: 81292136f9a8e5bb7c4afc2a53cf762943f4dbb0
progress:
  total_phases: 4
  completed_phases: 0
  total_plans: 16
  completed_plans: 16
---

# Project State

## Project Reference

See: .planning/PROJECT.md (updated 2026-09-24)

**Core value:** Tap the app → hear the last Bulgarian station within ~3 seconds, and playback never stops on its own (screen off, background, network switches, short signal loss).
**Current focus:** Phase 01 — Playback Engine & Walking Skeleton

## Current Position

Phase: 01 (Playback Engine & Walking Skeleton) — EXECUTING
Plan: 16 of 16 (all plans executed; next: phase verification of gap CR-02)
Status: Executing Phase 01
Last activity: 2026-12-13 - Completed quick task 261213-tmi: keep resume after hang-up when a station is tapped mid-call

Progress: [██████████] 100% (16/16 plans in Phase 01)

## Performance Metrics

**Velocity:**

- Total plans completed: 0
- Average duration: -
- Total execution time: 0.0 hours

**By Phase:**

| Phase | Plans | Total | Avg/Plan |
|-------|-------|-------|----------|
| - | - | - | - |

**Recent Trend:**

- Last 5 plans: -
- Trend: -

*Updated after each plan completion*

**Per-Plan Metrics:**

| Plan | Duration | Tasks | Files |
|------|----------|-------|-------|
| Phase 01 P01 | 2h 3m | 1 tasks | 53 files |
| Phase 01 P03 | 11 min | 2 tasks | 13 files |
| Phase 01 P04 | 13 min | 2 tasks | 14 files |
| Phase 01 P06 | 6 min | 2 tasks | 8 files |
| Phase 01 P05 | 6 min | 2 tasks | 7 files |
| Phase 01 P07 | 8 min | 2 tasks | 13 files |
| Phase 01 P08 | 10 min | 3 tasks | 11 files |
| Phase 01 P09 | 16 min | 2 tasks | 10 files |
| Phase 01 P02 | 1 day (owner step) | 2 tasks | 5 files |
| Phase 01 P10 | 11 min | 2 tasks | 11 files |
| Phase 01 P11 | 5 min | 2 tasks | 5 files |
| Phase 01 P12 | 8 min | 2 tasks | 11 files |
| Phase 01 P13 | 11 min | 2 tasks | 13 files |
| Phase 01 P14 | 5 min | 3 tasks | 12 files |
| Phase 01 P15 | 4 min | 2 tasks | 5 files |
| Phase 01 P16 | 13 min | 3 tasks | 11 files |

## Accumulated Context

### Decisions

Decisions are logged in PROJECT.md Key Decisions table.
Recent decisions affecting current work:

- [Roadmap]: Risk-first order, engine → catalogue → listening experience → hardening + release (coarse granularity, 4 phases)
- [Roadmap]: The brief's "store release" phase is folded into Phase 4, because the Play closed track needs the privacy policy, Data safety, content rating, listing and FGS declaration on day one of Phase 4
- [Roadmap]: Fallback-stream rotation lives in the Phase 1 state machine (not in hardening); user-facing error UX (PLAY-09) is in Phase 4
- [Roadmap]: Next/prev (PLAY-04) is user-complete in Phase 3 (needs favourites order); the engine API for it is shaped in Phase 1
- [Phase 01]: [01-01]: android/app/src/main/res/raw/keep.xml keeps @drawable/audio_service_* in release builds; never remove it (audio_service resolves icons by name, shrinking strips them, the Android 13+ Stop CustomAction then throws and the FGS never starts)
- [Phase 01]: [01-01]: Every release-only behaviour (shrinking, manifest, FGS, cleartext) must be verified on a physical device in a release build; unit tests and debug builds cannot catch it
- [Phase 01]: [01-01]: RadioAudioHandler keeps an in-memory last station: play() from Idle restarts it live and getChildren(recentRootId) returns it, so the Android media card resumes after Stop; persisted last-station comes later
- [Phase 01]: [01-01]: bootstrap.dart logs AudioService.asyncError, which audio_service otherwise swallows
- [Phase 01]: [01-01]: Completed while Playing/Buffering maps to PlaybackError(streamUnreachable) so no FGS runs without audio, until 01-09 adds reconnect
- [Phase 01]: [01-03]: The mini-player's play/pause shows Pause in every state where AudioEngine.togglePause pauses (Connecting/Playing/Buffering/Reconnecting/Interrupted), matching the notification; Play only in Paused and Error
- [Phase 01]: [01-03]: resolveAppLocale(Locale?) in lib/app/app.dart is the single locale rule (bg -> bg, else en); 01-07 builds notification strings with lookupAppLocalizations(resolveAppLocale(...)); all Phase 1 ARB keys exist, so later plans should not edit the ARB files
- [Phase 01]: [01-03]: Widget tests use FakeEngine and pump twice after an engine publish; ConsumerWidgets that return early watch all providers first
- [Phase 01]: [01-04]: Every catalogue stream goes through StreamResolver before StreamPlayer.load; progressive/hls skip the network, pls/m3u/unknown are fetched once with hard limits (5 s per resolution, 64 KB, 5 redirects, depth 3, 10 candidates, http/https only) and cached 1 h; invalidate() on every playback failure
- [Phase 01]: [01-04]: Both Dart clients follow redirects by hand (followRedirects=false) so every hop is scheme-checked and the hop cap is deterministic; MockClient cannot report final URLs or enforce maxRedirects
- [Phase 01]: [01-04]: MediaHttpClient is the only Dart client allowed to fetch http:// (media playlists); Phase 2 catalogue and Radio Browser traffic must use the HTTPS-only AppHttpClient; T-04-06 (block loopback/private playlist entries) is due in Phase 2
- [Phase 01]: [01-06]: parseIcyTitle runs repairCp1251 BEFORE sanitizeIcyText (reverse of RESEARCH Pattern 5) so cp1251 punctuation („ “ –, arriving as U+0080-U+009F) survives; 01-08 passes the playing stream's icyCharset and republishes only when the NowPlaying value changes
- [Phase 01]: [01-06]: sanitizeIcyText turns tab/LF/VT/FF/CR into spaces before collapsing and strips all other C0/DEL/C1 and bidi U+202A-202E/U+2066-2069; clamp is 200 code points by runes; a dangling ' - ' separator yields a title-only NowPlaying
- [Phase 01]: [01-05]: Phase 1 ships 5 owner-verified stations (БНР Хоризонт, Радио 1, БГ Радио, Радио Енерджи, N-JOY), verified 2026-09-25. Радио Витоша is excluded (no official stream, option-c). No unofficial substitute is used (D-03).
- [Phase 01]: [01-05]: N-JOY ships one stream, https://cdn.btv.bg/radio/njoy.mp3 (bTV's own CDN, verified by the owner 2026-09-25). The live.btvradio.bg .m3u and MP3 endpoints are REJECTED.
- [Phase 01]: [01-05]: БНР Хоризонт is HLS-only (lb-hls.cdn.bg, then e106-ts.cdn.bg, both from bnr.bg's player). The port-8011 AAC/MP3 mounts were REJECTED.
- [Phase 01]: [01-05]: No release station uses a .pls/.m3u wrapper or a cp1251 charset. Wrapper coverage (STRM-03) comes from the 01-04 resolver tests, and cp1251 from the 01-06 goldens. Non-.m3u8 HLS is covered by the debug-only "ТЕСТ: Хоризонт (HLS sniff)" entry (kind unknown).
- [Phase 01]: [01-05]: StationDirectory.phase1 appends debugStations only when `!kReleaseMode && includeDebug` (const-false in release). Only station_directory.dart may import debug_stations.dart.
- [Phase 01]: [01-07]: Engine-side text comes from EngineStrings (built in bootstrap via lookupAppLocalizations(resolveAppLocale(PlatformDispatcher.instance.locale))); mediaItemFor puts the D-09 state text in displaySubtitle and artist, the title is always the station name; 01-08 puts ICY text there while Playing
- [Phase 01]: [01-07]: RadioAudioHandler._setStatus publishes the media item (before PlaybackState) only when sameMediaItem says it changed; MediaItem == compares only the id, so never dedupe with ==
- [Phase 01]: [01-07]: ic_stat_radio (notification small icon, Material Symbols radio, Apache-2.0) is in res/raw/keep.xml; any new drawable audio_service looks up by name must be added there too
- [Phase 01]: [01-07]: audio_service creates the notification channel only once, so its name is fixed by the device language at first run; the owner must reinstall before checking 'Възпроизвеждане'
- [Phase 01]: [01-07]: first_launch_at is written once in UTC ISO-8601 via SharedPreferencesAsync before AudioService.init; an unreadable value reads as null so startup never fails; firstLaunchAtProvider is overridden in bootstrap
- [Phase 01]: [01-08, revised by 01-15 for G-01-6]: RadioAudioHandler shows ICY now-playing only for the current generation. The latest title that arrives before the generation's first ready snapshot is held (_pendingIcy) and shown at that snapshot through the same _onIcyTitle/parseIcyTitle path; every generation change discards it. Reason: Media3 1.4.1 delivers the first StreamTitle while still buffering and the servers send it once on connect, so discarding it hid the song in progress until the next song. Stale titles stay blocked by stop-before-load disposal (JustAudioStreamPlayer.load awaits stop() before stamping the generation) plus generation stamps
- [Phase 01]: [01-08]: _setNowPlaying is the single now-playing write path (dedupe by NowPlaying value, then sameMediaItem); _setNowPlaying(null) clears it on every start/switch, pause, stop and failure; later plans that supersede a load must use _nextGeneration()
- [Phase 01]: [01-08, revised by 01-15 for G-01-6]: mediaItemFor(..., nowPlaying:) shows the ICY text only while Playing, with MediaItem.artist set to the full now-playing text and displaySubtitle mirroring it; the title is always the station name and displayTitle stays unset. Android 13+ media controls, cars and the legacy notification show TITLE + ARTIST and ignore DISPLAY_SUBTITLE without DISPLAY_TITLE. The mini-player reuses its live-region line for the same text via nowPlayingProvider
- [Phase 01]: [01-09]: Playback runs through the pure PlaybackStateMachine (state_machine.dart, no Flutter/plugin imports); RadioAudioHandler only executes its commands on one serial queue, publishing station, media item and PlaybackState before any command (Pitfall G). New behaviour = a reducer row + a pure test
- [Phase 01]: [01-09]: Fallback rotation: next resolved candidate, then next stream, a new generation per load, 10 s connect timer per attempt (EngineTimings); a round ends back at the start stream; a station that never played errors after 2 rounds with allStreamsFailed (unsupportedFormat if every failure was a format failure), stopping transport, focus and all timers
- [Phase 01]: [01-09]: The reducer owns the generation counter (01-08's _nextGeneration is gone); the handler resets _readySeenForGeneration on every generation change and, since 01-15, discards the held pre-ready ICY title (_pendingIcy). Stale events return the same state with no commands; only UserPlay/UserResume leave Paused, Idle and Error (PLAY-10)
- [Phase 01]: [01-09]: Headset/car next/previous (MediaButton.next/previous -> skipToNext/skipToPrevious) restart PlayContext.neighbour with the same list, wrapping; single or one-station lists do nothing; not in the notification until Phase 3 (D-12). engine.play(startStreamIndex:) goes through the playFromMediaId extras key 'startStreamIndex' (ints only)
- [Phase 01]: [01-09]: Until 01-10, a failure or completed while Playing/Buffering is Error(streamUnreachable) in the reducer; 01-10 replaces that row (and the everPlayed round-end row) with Reconnecting from lastWorkingStreamIndex and fills EngineDiagnostics.reconnectAttempt/nextRetryDelay
- [Phase 01]: [01-10]: Drops, completed and 8 s stalls go to Reconnecting (playing true, FGS kept) with backoff 0/1/2/4/8/15/30 s ±20 % from ReconnectPolicy.delayFor; a retry is Connecting from lastWorkingStreamIndex, then rotates; a failed retry round backs off as the next attempt
- [Phase 01]: [01-10]: RetryBudgetClock lives in EngineState (pure). recovered() stops it while a retry plays; 30 s stable Playing resets budget and attempt. Standard gives up after 3 min failing online with PlaybackError(streamUnreachable) and full release; offline exhaustion maps to PlaybackError(offline) once 01-12 feeds onConnectivity
- [Phase 01]: [01-10]: The budget timer is the only TimerFired not guarded by generation (it spans an outage's retries); its guard is budget.running + an outage status, and it re-arms if early. UserPlay/UserResume now start with CancelAllTimers
- [Phase 01]: [01-10]: AudioEngine.setRetryBudget(standard|trip|batterySaver) is the single D-10 setting; it reaches the reducer as SetRetryBudget and re-arms the budget timer mid-outage. The notification alternates 'Повторно свързване…' (waiting) and 'Свързване…' (retry loading)
- [Phase 01]: [01-11]: The debug panel (D-07) opens only from HomeScreen's Debug action behind showDebugTools = !kReleaseMode; debug_panel.dart may be imported only by home_screen.dart. It renders providers only (no I/O), so diagnostics stay in memory
- [Phase 01]: [01-11]: The panel's stream switcher starts a station with PlayContext.single() and startStreamIndex i (AudioEngine exposes no current PlayContext); labels are plain English and outside the BG copy review
- [Phase 01]: [01-12]: Network state enters the reducer as ConnectivityChanged from a 500 ms-debounced ConnectivityPort (connectivity_plus only in connectivity_port_impl.dart); EngineState.online is a getter over the budget clock's flag. The adapter reports only differences from the last state seen (isOnline sets the baseline)
- [Phase 01]: [01-12]: Offline during an outage -> Reconnecting(waitingForNetwork) with no backoff and only the offline budget running (standard 10 min -> PlaybackError(offline), full release); offline while Playing/Buffering only records the flag, and the stall watchdog or a failure takes over
- [Phase 01]: [01-12]: Online or a network change while Reconnecting/Buffering -> _reloadNow (retry from the last working stream, backoff reset, new generation); while Playing -> a 5 s flow check that reloads only if the current load's buffered position did not advance. Connecting, Paused, Idle and Error never react (PLAY-10)
- [Phase 01]: [01-12]: RadioAudioHandler's 6th positional parameter is the ConnectivityPort (tests: FakeConnectivityPort); BufferedPositionChanged is reduced but never logged, so the 50-entry diagnostics log stays readable. Flow check on HLS may cause one spurious reload per network change; tune flowCheckDelay on device (A13)
- [Phase 01]: [01-13]: Focus/noisy events are engine-owned reducer events: a transient loss in an active state -> Interrupted (transport stopped, generation bumped, timers and retry budget reset, focus and playing true kept); the gain resumes as a new session from lastWorkingStreamIndex keeping everPlayed, however long the call (D-11)
- [Phase 01]: [01-13]: Permanent focus loss and becoming noisy reuse the user-pause row (focus released, never auto-resumed); in Paused/Idle/PlaybackError every focus, noisy and connectivity event gives no commands. Exactly two paths start playback without a user command: Interrupted+gain and Reconnecting+timer/connectivity
- [Phase 01]: [01-13]: EngineState.ducked tracks a duck (0.3); any transition that releases focus while ducked appends SetVolume(1.0), and the resume after a call restores it first (no duckEnd arrives once focus is abandoned)
- [Phase 01]: [01-13]: The Wi-Fi lock (MethodChannel bg.izk.radio/wifi_lock, WIFI_MODE_FULL_HIGH_PERF, non-reference-counted) is derived in the handler after each transition: held only in Connecting/Playing/Buffering/Reconnecting; the call is awaited only when the value changes so no-command transitions stay synchronous. WifiLockPort is the handler's 7th positional parameter (tests: FakeWifiLockPort)
- [Phase 01]: [01-13]: onTaskRemoved stops only in Paused/Idle/PlaybackError. The Dart WifiLockChannel treats MissingPluginException as a no-op (engine started without an activity); v1.1 moves the channel into an in-repo plugin
- [Phase 01]: [01-14]: gainAfterPause outside Interrupted ends a duck in progress (SetVolume(1.0) only) and is otherwise ignored; CR-01 defence in depth
- [Phase 01]: [01-14]: minSdk 26 (Android 8.0) in Gradle, ci.yml and release.yml badging gates (owner decision 2026-11-29)
- [Phase 01]: [01-14, superseded by 01-16]: 01-14 deferred engine-owned audio_session activation (REVIEW CR-01 refactor); 01-16 took it for CR-02, because audio_session 0.2.4 stores a refused focus request and answers every later request true
- [Phase 01]: [01-15]: While Playing, MediaItem.artist = displaySubtitle = full now-playing text (Android TITLE + ARTIST surfaces); displayTitle unset
- [Phase 01]: [01-15]: Latest pre-ready ICY title per generation held in _pendingIcy, discarded on generation change, replayed through _onIcyTitle at the first ready snapshot before the Playing dispatch (single redraw)
- [Phase 01]: [01-16]: Owner decision 2026-12-13, "Stay paused": when Android refuses focus (Play during a phone call, from the app, the notification, the media card or a Bluetooth/steering-wheel button) nothing plays; the request is given back at once, the station shows Paused and the user presses Play after the call. No retry loop, waiting state or delayed focus gain
- [Phase 01]: [01-16]: The engine is the single owner of audio-session activation: JustAudioStreamPlayer runs with handleAudioSessionActivation false; a start that does not own focus issues RequestFocus after Connecting is published (Pitfall G) and resolves only after FocusGranted; FocusDenied reduces like a user pause; EngineState.focusHeld is cleared by every transition that releases focus; only _start requests focus
- [Phase 01]: [01-16]: On a refusal the handler calls release() inside the RequestFocus command, before any other event is reduced, because audio_session 0.2.4 answers every later request true until the stored request is abandoned; a throwing activate() counts as a refusal
- [Phase 01]: [01-16, superseded by quick 261213-tmi]: Until 2026-12-13 a user start while Interrupted gave the waiting request back and asked Android again, so during a call it ended Paused (the gain after a call still resumed without a new request, D-11); the owner reversed this rule
- [Phase 01]: [01-16, owner decision 2026-12-13, quick 261213-tmi]: "Resume after hang-up": a user start while Interrupted (a station tapped in the app or car, playFromMediaId, or headset/Bluetooth/car next or previous) switches to the new station and stays Interrupted. The generation is new; station, context and the clamped startStreamIndex take the pick, and lastWorkingStreamIndex is cleared. The commands are exactly [CancelAllTimers, ClearNowPlaying, StopTransport]; focusHeld stays true, there is no Resolve, Load, RequestFocus or ReleaseFocus, and playing stays true (FGS kept). The call-end gain starts the new station live from its start stream with no focus request (D-11). Play from Idle, Paused or PlaybackError during a call still stays Paused ("Stay paused", CR-02); UserPause and UserStop from Interrupted are unchanged. The reducer row is `_switchWhileInterrupted`
- [Phase 01]: [01-16]: _nextCandidate and _nextStream clear now-playing (IN-11); JustAudioStreamPlayer ignores play() future errors (WR-07), failures arrive through errorStream or the connect timer

### Pending Todos

None yet.

### Blockers/Concerns

- ~~[Before Phase 1]: package ID + app name~~ — resolved 2026-09-25: `bg.izk.radio`, "eRadioto"
- [Before Phase 4]: Owner must decide personal account vs Идев ЕООД (D-U-N-S takes weeks) and crash reporting (none / Sentry)
- [Phase 1]: Needs physical-device verification (Xiaomi + Samsung, Android 15/16/17): 60 min screen-off, Wi-Fi→4G recovery ≤ ~10 s, resume after call, Wi-Fi lock, POST_NOTIFICATIONS-denied controls
- [Phase 1]: Record the unlisted FGS demo video as soon as background playback works (needed for the Play declaration in Phase 4)
- [Phase 1 → 2, owner decision 2026-09-25]: The station lineup has gaps.
  - Радио Витоша has no official stream (excluded, option-c). Re-add it only with a verified official URL.
  - N-JOY has a single stream (cdn.btv.bg), so it has no fallback.
  - No release station uses a .pls/.m3u wrapper; `http://play.global.audio/bgradio128.m3u` is an unverified candidate.
  - No stream is proven cp1251, because the byte probe was not run.
  - Display order to confirm: the owner's N-JOY message listed Хоризонт last, but the plan's order (Хоризонт first) was kept.
- [Phase 2]: Owner hand-curation of stream URLs and native-speaker review of the шльокавица table and search golden tests run alongside development

### Quick Tasks Completed

| # | Description | Date | Commit | Directory |
|---|-------------|------|--------|-----------|
| 261213-tmi | Keep resume after hang-up when a station is tapped mid-call (owner decision; supersedes the 01-16 Interrupted-start rule) | 2026-12-13 | 2831476 | [261213-tmi-keep-resume-after-hang-up-when-a-station](./quick/261213-tmi-keep-resume-after-hang-up-when-a-station/) |

## Deferred Items

Items acknowledged and deferred at milestone close, most recent first:

| Category | Item | Status | Deferred At | Milestone |
|----------|------|--------|-------------|-----------|
| *(none)* | | | | |

## Session Continuity

Last session: 2026-12-13T13:44:28.714Z
Stopped at: Completed 01-16-PLAN.md
Resume file: None
