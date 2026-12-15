---
status: complete
phase: 01-playback-engine-walking-skeleton
source: [01-01-SUMMARY.md, 01-02-SUMMARY.md, 01-03-SUMMARY.md, 01-04-SUMMARY.md, 01-05-SUMMARY.md, 01-06-SUMMARY.md, 01-07-SUMMARY.md, 01-08-SUMMARY.md, 01-09-SUMMARY.md, 01-10-SUMMARY.md, 01-11-SUMMARY.md, 01-12-SUMMARY.md, 01-13-SUMMARY.md, 01-14-SUMMARY.md, 01-15-SUMMARY.md, 01-16-SUMMARY.md, 01-VERIFICATION.md]
mode: mvp
started: 2026-11-28T18:10:18Z
updated: 2026-12-14T05:30:22Z
---

## Current Test
<!-- OVERWRITE each test - shows where we are -->

[testing complete]

## Tests

<!-- Owner override 2026-11-28: after the user-flow failure in test 3 the owner chose to continue all tests in this session instead of halting. -->
<!-- MVP mode: tests 1-4 are the user-flow walk-through and run first; a failure there halts the flow. Tests 5-17 are technical checks, deferred until the flow passes. The coverage check comes last. -->

### 1. User flow 1: install and open
expected: Install the signed rc.4 release APK (from Actions → release, tag v0.1.0-rc.4; uninstall older builds first) and open it. The app launches, the UI is in Bulgarian on a bg phone, the list shows the 5 stations, with no ТЕСТ entries and no bug icon.
result: pass

### 2. User flow 2: start a station
expected: Tap a station. 'Свързване…' shows briefly, then audio starts within about 3 s. The notification shows the station name, and the mini-player shows that it's playing.
result: pass

### 3. User flow 3: control it without opening the app
expected: Lock the screen. Pause, play and stop from the lock screen and the notification. Each works. After Stop the notification disappears.
result: pass
original_result: issue
reported: "control from notification works as expected but there is no contols on the lock screen, it is running on android 15, the phone is hammer iron 6"
severity: major
retest: "re-tested 2026-12-14 (test 78 + owner device check): lock-screen controls work with face-unlock skip-lock-screen off; notification controls already worked. G-01-3 resolved (device configuration)."

### 4. User flow 4: outcome, listen without babysitting
expected: Start a station, lock the screen, and leave it for 60 minutes (once on Wi-Fi, once on 4G; Xiaomi and Samsung if available). It plays the whole time with no gaps and Android doesn't kill it. Also record the short background-playback video Google Play needs.
result: pass
note: "FGS demo video not yet recorded; owner asked for guidance"

### 5. Every release station plays
expected: Tap each of the 5 stations in turn: БНР Хоризонт (HLS), Радио 1, БГ Радио (plain http://), Радио Енерджи, N-JOY. Each plays within about 3–5 s, and switching stops the previous one cleanly.
result: pass

### 6. Cyrillic now-playing
expected: While stations play, watch the mini-player, notification, lock screen and a car display if available. Artist and title are readable Cyrillic, with no Àðòèñò-style garbage. The notification title stays the station name. Switching never shows the previous song. Хоризонт (HLS) shows only the station name.
result: pass
original_result: issue
reported: "pass, with a minor issue only artist name is displayed in the notification and the info does not appear if the playing begins midsong and will appear only after a new song begins"
severity: minor
retest: "re-tested 2026-12-14 as test 75 after 01-15: pass. G-01-6 resolved."

### 7. Notification look and language, TalkBack
expected: On a phone set to Bulgarian: 'Свързване…' while connecting and 'На пауза' while paused. The status-bar icon is a white radio, not a square. The channel is called 'Възпроизвеждане' (Settings → Apps → eRadioto → Notifications). With TalkBack on, every control and state change is announced, and nothing is cut off at the largest font size.
result: pass
original_result: issue
reported: "language and lagest font size are ok, havent tested the talkback and there is no status bar icon at all"
severity: major
untested: "TalkBack announcements not tested; re-test later"
retest: "re-tested 2026-12-14: status-bar icon expectation corrected (G-01-7, Android 11+ media card); TalkBack passed as test 80."

### 8. Headset, Bluetooth and car buttons
expected: Play and pause from wired headset buttons, a Bluetooth headset and car Bluetooth. Next/previous from the steering wheel or headset steps through the station list, and the app screen updates to match.
result: skipped
original_result: blocked
blocked_by: physical-device
reason: "Deferred follow-up (owner accepted 2026-12-14, phase closed without headset hardware): dont have any of these at my disposal so i'll leave this test for a later stage"

### 9. Notification permission denied, and resuming after Stop
expected: Turn off the app's notification permission, then play. The media notification and lock-screen controls still appear and work. After Stop, the Android media card's Play restarts the last station.
result: pass
note: "Owner: controls work with notification permission denied. Usually no leftover card after Stop; sometimes the card stays after Stop and its Play resumes correctly. Inconsistent; cross-check with test 10 (dumpsys) whether a service is still running when the card stays."

### 10. Stop leaves nothing running
expected: Press Stop, then run: adb shell dumpsys activity services bg.izk.radio and adb shell dumpsys power | grep -i eradioto. Neither shows a running service or wake lock. Separately: pause, then swipe the app away from recents. The notification disappears.
result: pass

### 11. Recovering from network drops
expected: While playing: (a) turn Wi-Fi off so the phone moves to 4G; (b) turn airplane mode on for 60 s, then off. The notification stays and shows 'Повторно свързване…'. Audio comes back by itself within about 10 s of the network returning, live, not where it stopped. (c) Pause, then toggle Wi-Fi: nothing restarts.
result: pass

### 12. Giving up without draining the battery
expected: (a) Leave airplane mode on for more than 10 min while playing. (b) Block the station for more than 3 min while online (router or firewall). Each time it stops retrying and shows an error notification with Play. dumpsys (as in the Stop test) shows no running service. Play starts it again.
result: pass

### 13. Calls, navigation prompts and other apps
expected: With the screen off: take a normal call longer than 1 min and one longer than 10 min, and a Viber or WhatsApp call. After each, the radio resumes live by itself. A Google Maps voice prompt lowers the volume, then restores it. On Android 7 a stream reload during a prompt can leave it low; that's known bug CR-01, which plan 01-14 will fix. Starting music in another app pauses the radio for good. Ideally capture logcat: no ForegroundServiceStartNotAllowedException or AUDIOFOCUS_REQUEST_FAILED.
result: pass
note: "Owner skipped the Android 7 duck-during-reload part (CR-01 is tracked separately as a verification gap; it can be reproduced in test 17)."

### 14. Unplugging headphones and Bluetooth
expected: Unplug wired headphones, or turn off a Bluetooth headset, while playing. The radio pauses and stays paused, and doesn't switch to the speaker.
result: skipped
original_result: blocked
blocked_by: physical-device
reason: "Deferred follow-up (owner accepted 2026-12-14, phase closed without headset hardware): as i said i dont have any of these (no wired or Bluetooth headphones available)"

### 15. Long pause, then resume live
expected: Pause for 5 minutes, then press Play from the lock screen or the car. It plays what's on air now, not audio from 5 minutes ago.
result: pass
note: "Resumed from the notification card (no lock-screen controls on this device, see G-01-3)."

### 16. Debug build: backup streams and debug panel
expected: Run a debug build (flutter run). 'ТЕСТ: мъртъв основен поток' plays its backup stream at once, and 'ТЕСТ: бавен основен поток' after about 10 s, with 'Свързване…' showing meanwhile. In the bug-icon panel, 'Play #i' plays every stream of every station. Time-to-audio is typically under 3000 ms. Toggling Wi-Fi logs Reconnecting → Connecting → Playing. The first-launch date is the day you installed.
result: pass

### 17. Android 7.0 install
expected: On an API 24 emulator, run flutter run --release. The app starts and a station plays. Optional: start Maps navigation and toggle Wi-Fi during a voice prompt; the volume likely stays low, which confirms CR-01.
result: skipped
reason: "i dont care too much about this old version that will potentially be causing me troubles so im skipping this part"

### 18. [01-01] Tap БГ Радио runs through every Dart layer (HomeScreen -> AudioServiceEngine -> RadioAudioHandler -> StreamPlayer) with publish-before-load, streams.first.url as a progressive source, stale-generation drop, pause/resume/headset click/togglePause/stop transitions, the control sets, and last-station resume after Stop
expected: Tap БГ Радио runs through every Dart layer (HomeScreen -> AudioServiceEngine -> RadioAudioHandler -> StreamPlayer) with publish-before-load, streams.first.url as a progressive source, stale-generation drop, pause/resume/headset click/togglePause/stop transitions, the control sets, and last-station resume after Stop
result: pass
source: automated
coverage_id: 01-01/D1
verification: {"kind"=>"integration", "ref"=>"test/app/tracer_e2e_test.dart#tapping БГ Радио plays it through every layer; notification, headset and facade controls pause, resume at the live edge and stop", "status"=>"pass"}; {"kind"=>"other", "ref"=>"flutter analyze (No issues found!)", "status"=>"pass"}

### 19. [01-01] Manifest declares INTERNET, FOREGROUND_SERVICE_MEDIA_PLAYBACK, the mediaPlayback AudioService, MediaButtonReceiver, eRadioto label and the network security config, and does not declare the notification runtime permission; engine options and the plugin import boundary hold
expected: Manifest declares INTERNET, FOREGROUND_SERVICE_MEDIA_PLAYBACK, the mediaPlayback AudioService, MediaButtonReceiver, eRadioto label and the network security config, and does not declare the notification runtime permission; engine options and the plugin import boundary hold
result: pass
source: automated
coverage_id: 01-01/D2
verification: {"kind"=>"other", "ref"=>"plan 01-01 <verify> manifest grep chain", "status"=>"pass"}; {"kind"=>"other", "ref"=>"plan 01-01 <verify> engine/import-boundary grep chain", "status"=>"pass"}

### 20. [01-03] resolveAppLocale maps bg/bg_BG to Bulgarian and en_US/de/null to English; lookupAppLocalizations returns every phase key with the exact bg and en text
expected: resolveAppLocale maps bg/bg_BG to Bulgarian and en_US/de/null to English; lookupAppLocalizations returns every phase key with the exact bg and en text
result: pass
source: automated
coverage_id: 01-03/D1
verification: {"kind"=>"unit", "ref"=>"test/features/playback/presentation/mini_player_test.dart#localisation (4 tests)", "status"=>"pass"}; {"kind"=>"other", "ref"=>"plan 01-03 Task 1 grep gate (generate: true, D-09 labels, channel name, resolver, generated file, no flutter_gen, no deprecated gen-l10n option)", "status"=>"pass"}

### 21. [01-03] HomeScreen shows the localised AppBar title and per-tile TalkBack hint in bg and en, plays the tapped station from the home list, and has the MiniPlayer at the bottom
expected: HomeScreen shows the localised AppBar title and per-tile TalkBack hint in bg and en, plays the tapped station from the home list, and has the MiniPlayer at the bottom
result: pass
source: automated
coverage_id: 01-03/D2
verification: {"kind"=>"automated_ui", "ref"=>"test/features/playback/presentation/mini_player_test.dart#home screen (4 tests)", "status"=>"pass"}

### 22. [01-03] MiniPlayer shows the exact D-09 label for all 8 PlaybackStatus variants in bg and en, in a live region under a labelled region; builds nothing without a station; Pause/Play call togglePause once, Stop calls stop once and the player disappears; no seek bar, progress or position text (PLAY-11)
expected: MiniPlayer shows the exact D-09 label for all 8 PlaybackStatus variants in bg and en, in a live region under a labelled region; builds nothing without a station; Pause/Play call togglePause once, Stop calls stop once and the player disappears; no seek bar, progress or position text (PLAY-11)
result: pass
source: automated
coverage_id: 01-03/D3
verification: {"kind"=>"automated_ui", "ref"=>"test/features/playback/presentation/mini_player_test.dart#mini-player state label + mini-player controls (28 tests)", "status"=>"pass"}

### 23. [01-03] MiniPlayer passes androidTapTargetGuideline, labeledTapTargetGuideline and textContrastGuideline in Playing, Reconnecting and Paused, and a long name at 2x text scale on a 360 dp phone throws no overflow with both controls still tappable
expected: MiniPlayer passes androidTapTargetGuideline, labeledTapTargetGuideline and textContrastGuideline in Playing, Reconnecting and Paused, and a long name at 2x text scale on a 360 dp phone throws no overflow with both controls still tappable
result: pass
source: automated
coverage_id: 01-03/D4
verification: {"kind"=>"automated_ui", "ref"=>"test/features/playback/presentation/mini_player_test.dart#mini-player accessibility (4 tests)", "status"=>"pass"}

### 24. [01-04] Tolerant PLS/M3U parsing: BOM, CRLF, file1/File2/FILE10 keys, numeric FileN order (File2 before File10), duplicates kept at their first position, #EXTINF skipped, relative entries resolved; isHlsPlaylist needs #EXTM3U first and an #EXT-X- tag
expected: Tolerant PLS/M3U parsing: BOM, CRLF, file1/File2/FILE10 keys, numeric FileN order (File2 before File10), duplicates kept at their first position, #EXTINF skipped, relative entries resolved; isHlsPlaylist needs #EXTM3U first and an #EXT-X- tag
result: pass
source: automated
coverage_id: 01-04/D1
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/resolver/playlist_parsers_test.dart (9 tests)", "status"=>"pass"}

### 25. [01-04] HttpStreamResolver: progressive/hls with no request; PLS order with .m3u8 entries as hls; M3U relative entry against the redirected URL; extension-less HLS sniffed and played on the ORIGINAL URL; HLS served as .m3u; audio/* short-circuit without reading the body; audio/x-mpegurl parsed
expected: HttpStreamResolver: progressive/hls with no request; PLS order with .m3u8 entries as hls; M3U relative entry against the redirected URL; extension-less HLS sniffed and played on the ORIGINAL URL; HLS served as .m3u; audio/* short-circuit without reading the body; audio/x-mpegurl parsed
result: pass
source: automated
coverage_id: 01-04/D2
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/resolver/stream_resolver_test.dart#catalogue kind wins, playlists, audio/* short-circuit", "status"=>"pass"}

### 26. [01-04] Resolver limits and allow-list: 64 KB cap with subscription cancel (tooLarge), 5 s timeout, 5 redirects followed and a 6th rejected, redirect to file: rejected, depth 3 ok and 4 tooDeep, 10-candidate cap, file:/content:/javascript:/intent:/rtsp: dropped, empty and notAPlaylist, httpStatus and network errors
expected: Resolver limits and allow-list: 64 KB cap with subscription cancel (tooLarge), 5 s timeout, 5 redirects followed and a 6th rejected, redirect to file: rejected, depth 3 ok and 4 tooDeep, 10-candidate cap, file:/content:/javascript:/intent:/rtsp: dropped, empty and notAPlaylist, httpStatus and network errors
result: pass
source: automated
coverage_id: 01-04/D3
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/resolver/stream_resolver_test.dart#limits, playlists", "status"=>"pass"}

### 27. [01-04] Resolver cache: no request within 1 h, refetch after 1 h, invalidate() forces a refetch, two concurrent resolves share one request and one cache entry
expected: Resolver cache: no request within 1 h, refetch after 1 h, invalidate() forces a refetch, two concurrent resolves share one request and one cache entry
result: pass
source: automated
coverage_id: 01-04/D4
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/resolver/stream_resolver_test.dart#cache (4 tests)", "status"=>"pass"}

### 28. [01-04] Handler wiring: an m3u station loads the first resolved candidate with its kind; a failed resolve invalidates and ends in PlaybackError(streamUnreachable); an empty playlist ends in PlaybackError(unsupportedFormat); a superseded resolve is never loaded; a player failure invalidates. The tracer (all 8 steps, incl. last-station resume) passes with a resolver whose client fails the test if called
expected: Handler wiring: an m3u station loads the first resolved candidate with its kind; a failed resolve invalidates and ends in PlaybackError(streamUnreachable); an empty playlist ends in PlaybackError(unsupportedFormat); a superseded resolve is never loaded; a player failure invalidates. The tracer (all 8 steps, incl. last-station resume) passes with a resolver whose client fails the test if called
result: pass
source: automated
coverage_id: 01-04/D5
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart (5 tests)", "status"=>"pass"}; {"kind"=>"integration", "ref"=>"test/app/tracer_e2e_test.dart", "status"=>"pass"}

### 29. [01-04] AppHttpClient is HTTPS-only (uppercase HTTPS accepted; http, ftp, relative, empty and host-less rejected with zero requests; a redirect to http is not followed; at most 5 https redirects for GET/HEAD; POST redirects returned unchanged). MediaHttpClient allows http/https and rejects file:/content:/relative/host-less. Both send exactly the eRadioto User-Agent
expected: AppHttpClient is HTTPS-only (uppercase HTTPS accepted; http, ftp, relative, empty and host-less rejected with zero requests; a redirect to http is not followed; at most 5 https redirects for GET/HEAD; POST redirects returned unchanged). MediaHttpClient allows http/https and rejects file:/content:/relative/host-less. Both send exactly the eRadioto User-Agent
result: pass
source: automated
coverage_id: 01-04/D6
verification: {"kind"=>"unit", "ref"=>"test/core/network/http_clients_test.dart (19 tests)", "status"=>"pass"}

### 30. [01-05] Release list is exactly the five owner-verified stations (flagship first), with curated unique ids, at least one stream each, the owner's exact URLs in priority order, Cyrillic and Latin names, БГ Радио's tracer-verified MP3 as primary, and N-JOY's single https MP3 on cdn.btv.bg
expected: Release list is exactly the five owner-verified stations (flagship first), with curated unique ids, at least one stream each, the owner's exact URLs in priority order, Cyrillic and Latin names, БГ Радио's tracer-verified MP3 as primary, and N-JOY's single https MP3 on cdn.btv.bg
result: pass
source: automated
coverage_id: 01-05/D1
verification: {"kind"=>"unit", "ref"=>"test/features/catalog/phase1_stations_test.dart#release list (includeDebug: false)", "status"=>"pass"}

### 31. [01-05] Reduced D-03 coverage matrix: MP3, AAC, HLS and plain http:// in release; no .pls/.m3u (N-JOY's .m3u rejected) and no cp1251 (no probe), each asserted with the owner decision and date; Витоша and the rejected hosts (live.btvradio.bg, stream.bnr.bg) never ship
expected: Reduced D-03 coverage matrix: MP3, AAC, HLS and plain http:// in release; no .pls/.m3u (N-JOY's .m3u rejected) and no cp1251 (no probe), each asserted with the owner decision and date; Витоша and the rejected hosts (live.btvradio.bg, stream.bnr.bg) never ship
result: pass
source: automated
coverage_id: 01-05/D2
verification: {"kind"=>"unit", "ref"=>"test/features/catalog/phase1_stations_test.dart#covers MP3, AAC, HLS and plain http:// (D-03) / has no .pls/.m3u wrapper / marks no stream cp1251 / ships no excluded station", "status"=>"pass"}

### 32. [01-05] Debug list adds exactly debug:dead-primary (.invalid, then Радио 1's first http MP3), debug:slow-primary (192.0.2.1, then БГ Радио's primary) and debug:horizont-hls-sniff (Хоризонт stream 0, kind unknown), included by default in debug/profile
expected: Debug list adds exactly debug:dead-primary (.invalid, then Радио 1's first http MP3), debug:slow-primary (192.0.2.1, then БГ Радио's primary) and debug:horizont-hls-sniff (Хоризонт stream 0, kind unknown), included by default in debug/profile
result: pass
source: automated
coverage_id: 01-05/D3
verification: {"kind"=>"unit", "ref"=>"test/features/catalog/phase1_stations_test.dart#debug list (includeDebug: true)", "status"=>"pass"}

### 33. [01-05] Only station_directory.dart imports debug_stations.dart; dead-primary.invalid appears only in debug_stations.dart; the directory is gated on kReleaseMode
expected: Only station_directory.dart imports debug_stations.dart; dead-primary.invalid appears only in debug_stations.dart; the directory is gated on kReleaseMode
result: pass
source: automated
coverage_id: 01-05/D4
verification: {"kind"=>"unit", "ref"=>"test/features/catalog/phase1_stations_test.dart#source isolation (Pitfall I)", "status"=>"pass"}; {"kind"=>"other", "ref"=>"plan 01-05 Task 2 <verify> grep gate chain", "status"=>"pass"}

### 34. [01-05] StationId parse/value round trip for every Phase 1 id; FormatException for unknown or missing namespace, empty key and characters outside [a-z0-9-]; Station with empty streams throws ArgumentError
expected: StationId parse/value round trip for every Phase 1 id; FormatException for unknown or missing namespace, empty key and characters outside [a-z0-9-]; Station with empty streams throws ArgumentError
result: pass
source: automated
coverage_id: 01-05/D5
verification: {"kind"=>"unit", "ref"=>"test/features/catalog/station_test.dart (10 tests)", "status"=>"pass"}

### 35. [01-05] Full suite green with the new list, including the 8-step tracer (БГ Радио found by text among 8 debug-build stations)
expected: Full suite green with the new list, including the 8-step tracer (БГ Радио found by text among 8 debug-build stations)
result: pass
source: automated
coverage_id: 01-05/D6
verification: {"kind"=>"integration", "ref"=>"flutter test (192 tests, All tests passed!) incl. test/app/tracer_e2e_test.dart", "status"=>"pass"}; {"kind"=>"other", "ref"=>"flutter analyze && dart analyze (No issues found!)", "status"=>"pass"}

### 36. [01-06] windows-1251 mojibake becomes Cyrillic ('Àðòèñò - Ïåñåí' -> 'Артист - Песен', the whole 0xC0..0xFF letter range, Ё/ё); „ “ ” – are kept whether they arrive as C1 characters or double-encoded through cp1252; Mötley Crüe, Beyoncé, Björk, Sigur Rós, ASCII, real Cyrillic and non-Latin-1 Unicode are unchanged; utf8 hint is a no-op and cp1251 hint forces a two-letter repair that auto skips
expected: windows-1251 mojibake becomes Cyrillic ('Àðòèñò - Ïåñåí' -> 'Артист - Песен', the whole 0xC0..0xFF letter range, Ё/ё); „ “ ” – are kept whether they arrive as C1 characters or double-encoded through cp1252; Mötley Crüe, Beyoncé, Björk, Sigur Rós, ASCII, real Cyrillic and non-Latin-1 Unicode are unchanged; utf8 hint is a no-op and cp1251 hint forces a two-letter repair that auto skips
result: pass
source: automated
coverage_id: 01-06/D1
verification: {"kind"=>"unit", "ref"=>"test/core/text/cp1251_test.dart (19 tests)", "status"=>"pass"}; {"kind"=>"other", "ref"=>"Python cp1251/cp1252 codec cross-check of _cp1251High (128/128) and _cp1252Reverse (27/27)", "status"=>"pass"}

### 37. [01-06] sanitizeIcyText strips C0, DEL, C1, U+202A-U+202E and U+2066-U+2069, collapses whitespace and trims, and clamps to 200 code points without leaving a lone surrogate (199 chars + emoji)
expected: sanitizeIcyText strips C0, DEL, C1, U+202A-U+202E and U+2066-U+2069, collapses whitespace and trims, and clamps to 200 code points without leaving a lone surrogate (199 chars + emoji)
result: pass
source: automated
coverage_id: 01-06/D2
verification: {"kind"=>"unit", "ref"=>"test/core/text/sanitize_test.dart (15 tests)", "status"=>"pass"}

### 38. [01-06] parseIcyTitle: 'Artist - Title' split, title only, first-separator split, dangling separators, junk (null, empty, whitespace, '-', station name and Latin name in any case, www./:// URLs, control-only, mojibake station name) -> null, cp1251 repair and punctuation through the parser, bidi and newline stripping, clamp, value equality
expected: parseIcyTitle: 'Artist - Title' split, title only, first-separator split, dangling separators, junk (null, empty, whitespace, '-', station name and Latin name in any case, www./:// URLs, control-only, mojibake station name) -> null, cp1251 repair and punctuation through the parser, bidi and newline stripping, clamp, value equality
result: pass
source: automated
coverage_id: 01-06/D3
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/icy/now_playing_parser_test.dart (28 tests)", "status"=>"pass"}; {"kind"=>"other", "ref"=>"flutter analyze + dart analyze (No issues found!); full suite 163 tests pass", "status"=>"pass"}

### 39. [01-07] FGS table for all 8 PlaybackStatus variants: processingState, playing, control order (pause/play then stop), compact indices [0, 1] when controls exist, empty systemActions; Idle has no controls; Paused, PlaybackError and Idle report not-playing (no FGS); PlaybackError carries kind.name
expected: FGS table for all 8 PlaybackStatus variants: processingState, playing, control order (pause/play then stop), compact indices [0, 1] when controls exist, empty systemActions; Idle has no controls; Paused, PlaybackError and Idle report not-playing (no FGS); PlaybackError carries kind.name
result: pass
source: automated
coverage_id: 01-07/D1
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/media_session_mapping_test.dart#playbackStateFor (the FGS table) (11 tests)", "status"=>"pass"}

### 40. [01-07] mediaItemFor with Bulgarian EngineStrings: the title is always the station name; subtitle/artist are Свързване…, Буфериране…, Повторно свързване…, Прекъснато, На пауза or Грешка for the six non-playing states, and none for Playing and Idle; the id is the station media ID; isLive is true; English strings on an English phone; channel name Възпроизвеждане / Playback
expected: mediaItemFor with Bulgarian EngineStrings: the title is always the station name; subtitle/artist are Свързване…, Буфериране…, Повторно свързване…, Прекъснато, На пауза or Грешка for the six non-playing states, and none for Playing and Idle; the id is the station media ID; isLive is true; English strings on an English phone; channel name Възпроизвеждане / Playback
result: pass
source: automated
coverage_id: 01-07/D2
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/media_session_mapping_test.dart#mediaItemFor (10 tests)", "status"=>"pass"}

### 41. [01-07] The handler republishes the media item only when it changes: Playing -> Buffering -> Playing publishes three items and a repeated Playing snapshot publishes none; Pause shows 'Paused' and an error shows 'Error' under the station name; Stop clears the item; the recent root offers the last station with no subtitle
expected: The handler republishes the media item only when it changes: Playing -> Buffering -> Playing publishes three items and a repeated Playing snapshot publishes none; Pause shows 'Paused' and an error shows 'Error' under the station name; Stop clears the item; the recent root offers the last station with no subtitle
result: pass
source: automated
coverage_id: 01-07/D3
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#media item republishing (3 tests)", "status"=>"pass"}; {"kind"=>"integration", "ref"=>"test/app/tracer_e2e_test.dart (all 8 steps, incl. _lastStation resume)", "status"=>"pass"}

### 42. [01-07] MediaId: all 7 scheme forms round-trip through parse and format; 12 malformed ids ('', 'station/', 'station/xx:bg-radio', 'node/', 'node/unknown', 'foo/bar' and 6 more) throw FormatException
expected: MediaId: all 7 scheme forms round-trip through parse and format; 12 malformed ids ('', 'station/', 'station/xx:bg-radio', 'node/', 'node/unknown', 'foo/bar' and 6 more) throw FormatException
result: pass
source: automated
coverage_id: 01-07/D4
verification: {"kind"=>"unit", "ref"=>"test/features/playback/domain/media_id_test.dart (20 tests)", "status"=>"pass"}

### 43. [01-07] First-launch date (APP-06): the first call stores the clock's UTC time as ISO-8601 under first_launch_at; a later launch returns the original and leaves the string unchanged; local time is stored as UTC; an unreadable value reads as null and is replaced; firstLaunchAtProvider must be overridden; bootstrap awaits ensureFirstLaunchAt before AudioService.init; no legacy SharedPreferences singleton in lib/
expected: First-launch date (APP-06): the first call stores the clock's UTC time as ISO-8601 under first_launch_at; a later launch returns the original and leaves the string unchanged; local time is stored as UTC; an unreadable value reads as null and is replaced; firstLaunchAtProvider must be overridden; bootstrap awaits ensureFirstLaunchAt before AudioService.init; no legacy SharedPreferences singleton in lib/
result: pass
source: automated
coverage_id: 01-07/D5
verification: {"kind"=>"unit", "ref"=>"test/core/settings/settings_repository_test.dart (6 tests)", "status"=>"pass"}; {"kind"=>"other", "ref"=>"plan 01-07 Task 2 grep/awk gate (key, SharedPreferencesAsync, no getInstance, ensureFirstLaunchAt before AudioService.init)", "status"=>"pass"}

### 44. [01-08] A current-generation ICY title after ready becomes the MediaItem subtitle ('Артист - Песен') and artist ('Артист') under the station name, and AudioEngine.nowPlaying emits it; windows-1251 mojibake is repaired with the playing stream's icyCharset (cp1251 repairs 'Rock Àç' to 'Rock Аз', an auto stream leaves it)
expected: A current-generation ICY title after ready becomes the MediaItem subtitle ('Артист - Песен') and artist ('Артист') under the station name, and AudioEngine.nowPlaying emits it; windows-1251 mojibake is repaired with the playing stream's icyCharset (cp1251 repairs 'Rock Àç' to 'Rock Аз', an auto stream leaves it)
result: pass
source: automated
coverage_id: 01-08/D1
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#now playing (ICY, STRM-05 / PLAY-02) (3 tests)", "status"=>"pass"}

### 45. [01-08] mediaItemFor with now playing: Playing with a value shows it (artist = artist ?? text), Playing without one has no subtitle, every non-playing state keeps its state text, and Paused after a title shows 'На пауза'
expected: mediaItemFor with now playing: Playing with a value shows it (artist = artist ?? text), Playing without one has no subtitle, every non-playing state keeps its state text, and Paused after a title shows 'На пауза'
result: pass
source: automated
coverage_id: 01-08/D2
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/media_session_mapping_test.dart#mediaItemFor with now playing (ICY, PLAY-02) (11 tests)", "status"=>"pass"}

### 46. [01-08] Never stale or junk: a switch clears now-playing at once and drops a late title from the old generation; a pre-ready title is ignored; a duplicate publishes one MediaItem; pause, stop and a player failure each clear; '-', empty, null, station-name and URL titles after a real title clear the line and never show 'null'
expected: Never stale or junk: a switch clears now-playing at once and drops a late title from the old generation; a pre-ready title is ignored; a duplicate publishes one MediaItem; pause, stop and a player failure each clear; '-', empty, null, station-name and URL titles after a real title clear the line and never show 'null'
result: pass
source: automated
coverage_id: 01-08/D3
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#never stale, never junk (Pitfall E, Pitfall 6, T-08-03) (11 tests)", "status"=>"pass"}

### 47. [01-08] The mini-player shows the now-playing text under the station name while Playing (a live region, one line with ellipsis), nothing when null, the state label in every other state; accessibility guidelines and 2x text scale pass with the extra line
expected: The mini-player shows the now-playing text under the station name while Playing (a live region, one line with ellipsis), nothing when null, the state label in every other state; accessibility guidelines and 2x text scale pass with the extra line
result: pass
source: automated
coverage_id: 01-08/D4
verification: {"kind"=>"automated_ui", "ref"=>"test/features/playback/presentation/mini_player_test.dart#mini-player now playing (ICY) (11 tests)", "status"=>"pass"}

### 48. [01-09] Pure reducer rows: UserPlay publishes Connecting(stream 0, round 0) with exactly StopTransport, ClearNowPlaying, StartTimer(connect, 10 s), Resolve; candidate then stream rotation with a new generation per load; round 1 from the start stream; exactly two dead-on-arrival rounds then PlaybackError(allStreamsFailed) with CancelAllTimers, InvalidateResolution, ClearNowPlaying, StopTransport, ReleaseFocus; unsupportedFormat for format-only failures; startStreamIndex wrap; out-of-range start -> 0
expected: Pure reducer rows: UserPlay publishes Connecting(stream 0, round 0) with exactly StopTransport, ClearNowPlaying, StartTimer(connect, 10 s), Resolve; candidate then stream rotation with a new generation per load; round 1 from the start stream; exactly two dead-on-arrival rounds then PlaybackError(allStreamsFailed) with CancelAllTimers, InvalidateResolution, ClearNowPlaying, StopTransport, ReleaseFocus; unsupportedFormat for format-only failures; startStreamIndex wrap; out-of-range start -> 0
result: pass
source: automated
coverage_id: 01-09/D1
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#UserPlay starts a station / Connecting rotates through candidates and streams (PLAY-08)", "status"=>"pass"}

### 49. [01-09] Connecting -> Playing cancels the connect timer and records time-to-audio from the user's play (across fallbacks); Playing <-> Buffering; a failure or completed while Playing/Buffering -> Error(streamUnreachable)
expected: Connecting -> Playing cancels the connect timer and records time-to-audio from the user's play (across fallbacks); Playing <-> Buffering; a failure or completed while Playing/Buffering -> Error(streamUnreachable)
result: pass
source: automated
coverage_id: 01-09/D2
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#Connecting reaches Playing / Playing and Buffering", "status"=>"pass"}

### 50. [01-09] PLAY-10/PLAY-11 guards: every stale-generation event is a no-op in Connecting and Playing; pause/stop while connecting cancel all timers and a later resolve result is dropped; only UserPlay and UserResume leave Paused, Idle and Error; resume is a fresh Resolve at the live edge and no command seeks
expected: PLAY-10/PLAY-11 guards: every stale-generation event is a no-op in Connecting and Playing; pause/stop while connecting cancel all timers and a later resolve result is dropped; only UserPlay and UserResume leave Paused, Idle and Error; resume is a fresh Resolve at the live edge and no command seeks
result: pass
source: automated
coverage_id: 01-09/D3
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#stale generations change nothing (PLAY-10) / user commands (PLAY-10, PLAY-11)", "status"=>"pass"}; {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#fallback rotation ... pause/stop while connecting: a resolve result landing afterwards never loads", "status"=>"pass"}

### 51. [01-09] Handler under fakeAsync: playing/loading with 'Connecting…' is published before the resolve; dead primary -> stream 1 at once, then Playing; resolve-failing primary -> stream 1; slow primary -> stream 1 after 10 s; all dead -> exactly 6 loads (3 streams x 2 rounds) then Error with release() and playing false and no later retries; one-stream station -> 2 loads; a late failure, snapshot or first-attempt timer never acts
expected: Handler under fakeAsync: playing/loading with 'Connecting…' is published before the resolve; dead primary -> stream 1 at once, then Playing; resolve-failing primary -> stream 1; slow primary -> stream 1 after 10 s; all dead -> exactly 6 loads (3 streams x 2 rounds) then Error with release() and playing false and no later retries; one-stream station -> 2 loads; a late failure, snapshot or first-attempt timer never acts
result: pass
source: automated
coverage_id: 01-09/D4
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#fallback rotation (PLAY-08, PLAY-10), under fakeAsync (10 tests)", "status"=>"pass"}

### 52. [01-09] Diagnostics (D-07): state, station id, stream and candidate index, URL, kind, round, time-to-audio 2.5 s across a fallback, reconnectAttempt 0 and nextRetryDelay null until 01-10, and an event log capped at 50 entries, newest last; AudioEngine.diagnostics replays the latest
expected: Diagnostics (D-07): state, station id, stream and candidate index, URL, kind, round, time-to-audio 2.5 s across a fallback, reconnectAttempt 0 and nextRetryDelay null until 01-10, and an event log capped at 50 entries, newest last; AudioEngine.diagnostics replays the latest
result: pass
source: automated
coverage_id: 01-09/D5
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#diagnostics: state, the stream in use, time-to-audio and a 50-entry event log, newest last (D-07)", "status"=>"pass"}

### 53. [01-09] Next/previous (PLAY-03): neighbour wraps both ways and is null for single, unknown and one-station lists; skipToNext/skipToPrevious, MediaButton.next/previous via click and the engine facade step through the list with the same context; a single station does nothing; the notification keeps Pause + Stop (D-12); startStreamIndex through engine.play and the extras, invalid extras -> streams[0]
expected: Next/previous (PLAY-03): neighbour wraps both ways and is null for single, unknown and one-station lists; skipToNext/skipToPrevious, MediaButton.next/previous via click and the engine facade step through the list with the same context; a single station does nothing; the notification keeps Pause + Stop (D-12); startStreamIndex through engine.play and the extras, invalid extras -> streams[0]
result: pass
source: automated
coverage_id: 01-09/D6
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#next/previous and the start stream (PLAY-03, D-12) (14 tests)", "status"=>"pass"}

### 54. [01-09] Existing behaviour kept: the 8-step tracer (incl. _lastStation resume after Stop), resolver integration, notification text and ICY now-playing suites
expected: Existing behaviour kept: the 8-step tracer (incl. _lastStation resume after Stop), resolver integration, notification text and ICY now-playing suites
result: pass
source: automated
coverage_id: 01-09/D7
verification: {"kind"=>"integration", "ref"=>"flutter test (356 tests, All tests passed!) incl. test/app/tracer_e2e_test.dart", "status"=>"pass"}; {"kind"=>"other", "ref"=>"flutter pub get && dart run build_runner build -d && flutter analyze && dart analyze (No issues found!, no generated diff)", "status"=>"pass"}

### 55. [01-10] ReconnectPolicy steps 0/1/2/4/8/15/30 s capped, every jittered delay within ±20 %, attempt 0 always 0 s; preset values; RetryBudgetClock online/offline accounting, recovered/resume, reset, withPreset, remaining
expected: ReconnectPolicy steps 0/1/2/4/8/15/30 s capped, every jittered delay within ±20 %, attempt 0 always 0 s; preset values; RetryBudgetClock online/offline accounting, recovered/resume, reset, withPreset, remaining
result: pass
source: automated
coverage_id: 01-10/D1
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/reconnect_policy_test.dart (22 tests)", "status"=>"pass"}

### 56. [01-10] Pure rows: stall 8 s -> Reconnecting(0) with immediate retry and a fresh load under a new generation; drop/completed -> Reconnecting with InvalidateResolution and backoff; retry from lastWorkingStreamIndex then rotation; backoff 0,1,2,4,8,15,30,30 s; stale triggers emit no Load; playbackStateFor(Reconnecting).playing true
expected: Pure rows: stall 8 s -> Reconnecting(0) with immediate retry and a fresh load under a new generation; drop/completed -> Reconnecting with InvalidateResolution and backoff; retry from lastWorkingStreamIndex then rotation; backoff 0,1,2,4,8,15,30,30 s; stale triggers emit no Load; playbackStateFor(Reconnecting).playing true
result: pass
source: automated
coverage_id: 01-10/D2
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#reconnect after a drop or a stall (PLAY-07, PLAY-11)", "status"=>"pass"}

### 57. [01-10] Budget: 3 min standard online -> PlaybackError(streamUnreachable) with CancelAllTimers, StopTransport, ReleaseFocus and playing false; the budget timer spans retries; 30 s stable resets budget and attempt; batterySaver gives up after 1 min; a change mid-outage re-arms the budget timer
expected: Budget: 3 min standard online -> PlaybackError(streamUnreachable) with CancelAllTimers, StopTransport, ReleaseFocus and playing false; the budget timer spans retries; 30 s stable resets budget and attempt; batterySaver gives up after 1 min; a change mid-outage re-arms the budget timer
result: pass
source: automated
coverage_id: 01-10/D3
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#the retry budget setting (D-10)", "status"=>"pass"}; {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#reconnect after a drop (PLAY-07, PLAY-10, PLAY-11), under fakeAsync", "status"=>"pass"}

### 58. [01-10] PLAY-10: pause, stop or another station during Reconnecting or while a retry resolves cancels every timer; no later timer fire or resolve result starts anything (checked 10 fake minutes later)
expected: PLAY-10: pause, stop or another station during Reconnecting or while a retry resolves cancels every timer; no later timer fire or resolve result starts anything (checked 10 fake minutes later)
result: pass
source: automated
coverage_id: 01-10/D4
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#user commands win over a reconnect (PLAY-10)", "status"=>"pass"}; {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#pause/stop during Reconnecting, while a retry is resolving, another station during Reconnecting", "status"=>"pass"}

### 59. [01-10] Handler under fakeAsync: loads at 0, 1, 3, 7, 15, 30, 60, 90, 120, 150 s after a drop, then Error at 3 min with release and no retries; diagnostics reconnectAttempt 2 / nextRetryDelay 2 s while waiting; engine.setRetryBudget reaches the handler
expected: Handler under fakeAsync: loads at 0, 1, 3, 7, 15, 30, 60, 90, 120, 150 s after a drop, then Error at 3 min with release and no retries; diagnostics reconnectAttempt 2 / nextRetryDelay 2 s while waiting; engine.setRetryBudget reaches the handler
result: pass
source: automated
coverage_id: 01-10/D5
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#backoff per attempt ... standard gives up after 3 min online", "status"=>"pass"}; {"kind"=>"integration", "ref"=>"flutter pub get && dart run build_runner build -d && flutter analyze && dart analyze && flutter test (425 tests, All tests passed!)", "status"=>"pass"}

### 60. [01-11] DebugPanel renders every EngineDiagnostics field and the first-launch date in ISO-8601 UTC; events newest first with HH:mm:ss.SSS; all 50 ring-buffer events; null fields as a dash; follows new diagnostics
expected: DebugPanel renders every EngineDiagnostics field and the first-launch date in ISO-8601 UTC; events newest first with HH:mm:ss.SSS; all 50 ring-buffer events; null fields as a dash; follows new diagnostics
result: pass
source: automated
coverage_id: 01-11/D1
verification: {"kind"=>"unit", "ref"=>"test/features/playback/presentation/debug_panel_test.dart#diagnostics (D-07) (5 tests)", "status"=>"pass"}

### 61. [01-11] T-11-01: HomeScreen(showDebugTools: false) has no 'Debug' tooltip, no bug icon and no DebugPanel; true opens the panel in a bottom sheet; the default is !kReleaseMode
expected: T-11-01: HomeScreen(showDebugTools: false) has no 'Debug' tooltip, no bug icon and no DebugPanel; true opens the panel in a bottom sheet; the default is !kReleaseMode
result: pass
source: automated
coverage_id: 01-11/D2
verification: {"kind"=>"unit", "ref"=>"test/features/playback/presentation/debug_panel_test.dart#the debug action on the home screen (T-11-01) (3 tests)", "status"=>"pass"}; {"kind"=>"other", "ref"=>"grep gates: kReleaseMode in home_screen.dart; debug_panel.dart imported only by home_screen.dart", "status"=>"pass"}

### 62. [01-11] Stream switcher: one row per stream (index, kind, codec, bitrate, URL); 'Play #2' gives exactly one play(station, startStreamIndex: 2); no station shows 'No station'; androidTapTargetGuideline and labeledTapTargetGuideline pass
expected: Stream switcher: one row per stream (index, kind, codec, bitrate, URL); 'Play #2' gives exactly one play(station, startStreamIndex: 2); no station shows 'No station'; androidTapTargetGuideline and labeledTapTargetGuideline pass
result: pass
source: automated
coverage_id: 01-11/D3
verification: {"kind"=>"unit", "ref"=>"test/features/playback/presentation/debug_panel_test.dart#the stream switcher (SC1) (4 tests)", "status"=>"pass"}; {"kind"=>"integration", "ref"=>"flutter pub get && dart run build_runner build -d && flutter analyze && dart analyze && flutter test (437 tests, All tests passed!)", "status"=>"pass"}

### 63. [01-12] ConnectivityPortImpl: [wifi] then [mobile] -> one change (online, networkChanged); [wifi] then [none] -> offline; three changes within 500 ms -> one change; flap back to the same state -> nothing; back on the same/another network after offline; isOnline false for [none], true for [mobile]/[wifi]/[wifi, vpn]; isOnline sets the baseline; platform stream listened only while the port is; pending debounce dropped on cancel; FakeConnectivityPort
expected: ConnectivityPortImpl: [wifi] then [mobile] -> one change (online, networkChanged); [wifi] then [none] -> offline; three changes within 500 ms -> one change; flap back to the same state -> nothing; back on the same/another network after offline; isOnline false for [none], true for [mobile]/[wifi]/[wifi, vpn]; isOnline sets the baseline; platform stream listened only while the port is; pending debounce dropped on cancel; FakeConnectivityPort
result: pass
source: automated
coverage_id: 01-12/D1
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/connectivity_port_impl_test.dart (15 tests)", "status"=>"pass"}

### 64. [01-12] Pure rows: offline while Playing records only; drop while offline -> Reconnecting(waitingForNetwork) with no backoff timer and a 10 min budget timer; offline while Reconnecting or a retry Connecting -> waiting, late results dropped; online while waiting -> Connecting from the last working stream with attempt reset and a fresh Resolve/Load; network change deep in the backoff -> retry now, next wait 1 s; online with no change -> nothing; network change while Buffering -> reload now
expected: Pure rows: offline while Playing records only; drop while offline -> Reconnecting(waitingForNetwork) with no backoff timer and a 10 min budget timer; offline while Reconnecting or a retry Connecting -> waiting, late results dropped; online while waiting -> Connecting from the last working stream with attempt reset and a fresh Resolve/Load; network change deep in the backoff -> retry now, next wait 1 s; online with no change -> nothing; network change while Buffering -> reload now
result: pass
source: automated
coverage_id: 01-12/D2
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#connectivity, the flow check and the offline budget (PLAY-07, PLAY-10, D-10)", "status"=>"pass"}

### 65. [01-12] Flow check: a network change while Playing arms a 5 s check; no buffered progress -> immediate reload; progress -> nothing; positions from an older load are not progress; a stale check does nothing; offline at the check -> waiting, not a retry
expected: Flow check: a network change while Playing arms a 5 s check; no buffered progress -> immediate reload; progress -> nothing; positions from an older load are not progress; a stale check does nothing; offline at the check -> waiting, not a retry
result: pass
source: automated
coverage_id: 01-12/D3
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#the flow check after a network change while Playing", "status"=>"pass"}; {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#Wi-Fi to 4G while Playing (stuck / still arriving)", "status"=>"pass"}

### 66. [01-12] Offline budget (D-10, T-12-01): 10 min offline -> PlaybackError(offline) with CancelAllTimers, StopTransport, ReleaseFocus and playing false; an early budget fire re-arms; offline time counts only against the offline budget (2 min online + 8 min offline leaves 1 min online); the budget timer is re-armed when the flag changes mid-outage; handler: no loads during 9 min 59 s offline, error at 10 min, nothing after
expected: Offline budget (D-10, T-12-01): 10 min offline -> PlaybackError(offline) with CancelAllTimers, StopTransport, ReleaseFocus and playing false; an early budget fire re-arms; offline time counts only against the offline budget (2 min online + 8 min offline leaves 1 min online); the budget timer is re-armed when the flag changes mid-outage; handler: no loads during 9 min 59 s offline, error at 10 min, nothing after
result: pass
source: automated
coverage_id: 01-12/D4
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#the offline budget", "status"=>"pass"}; {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#standard offline budget: 10 min offline -> Error(offline)", "status"=>"pass"}

### 67. [01-12] Idempotency (T-12-02): stall timer and network change at the same moment, in either order, give exactly one Resolve (pure) and one extra Load (handler, same fakeAsync tick); online or a network change while Connecting gives no new load
expected: Idempotency (T-12-02): stall timer and network change at the same moment, in either order, give exactly one Resolve (pure) and one extra Load (handler, same fakeAsync tick); online or a network change while Connecting gives no new load
result: pass
source: automated
coverage_id: 01-12/D5
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#idempotency: one outage, one fresh connection", "status"=>"pass"}; {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#idempotency / online while Connecting", "status"=>"pass"}

### 68. [01-12] PLAY-10 (T-12-03): in Paused, Idle (after stop and never played) and PlaybackError every connectivity event gives no commands; pause while waiting for the network cancels the budget timer (still Paused 15 min later); after pause/stop the handler loads nothing on offline/online/network change
expected: PLAY-10 (T-12-03): in Paused, Idle (after stop and never played) and PlaybackError every connectivity event gives no commands; pause while waiting for the network cancels the budget timer (still Paused 15 min later); after pause/stop the handler loads nothing on offline/online/network change
result: pass
source: automated
coverage_id: 01-12/D6
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#after a user pause or stop, and in an error, connectivity starts nothing (PLAY-10)", "status"=>"pass"}; {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#after a user pause/stop, connectivity events start nothing", "status"=>"pass"}; {"kind"=>"integration", "ref"=>"flutter pub get && dart run build_runner build -d && flutter analyze && dart analyze && flutter test (502 tests, All tests passed!)", "status"=>"pass"}

### 69. [01-13] audio_session mapping: begin+pause -> transientLoss, begin+unknown -> permanentLoss, begin+duck -> duckBegin, end+pause -> gainAfterPause, end+duck -> duckEnd, end+unknown ignored; every FocusChange is produced
expected: audio_session mapping: begin+pause -> transientLoss, begin+unknown -> permanentLoss, begin+duck -> duckBegin, end+pause -> gainAfterPause, end+duck -> duckEnd, end+unknown ignored; every FocusChange is produced
result: pass
source: automated
coverage_id: 01-13/D1
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/audio_session_port_impl_test.dart (7 tests)", "status"=>"pass"}

### 70. [01-13] Pure rows: transient loss in Connecting/Playing/Buffering/Reconnecting -> Interrupted with [CancelAllTimers, ClearNowPlaying, StopTransport], no ReleaseFocus, playing true; gain -> Connecting at stream 1 (last working) with a fresh Resolve; a 15-minute call with every timer firing changes nothing, then resumes; connectivity and stale player events ignored while Interrupted; UserPause/UserStop from Interrupted
expected: Pure rows: transient loss in Connecting/Playing/Buffering/Reconnecting -> Interrupted with [CancelAllTimers, ClearNowPlaying, StopTransport], no ReleaseFocus, playing true; gain -> Connecting at stream 1 (last working) with a fresh Resolve; a 15-minute call with every timer firing changes nothing, then resumes; connectivity and stale player events ignored while Interrupted; UserPause/UserStop from Interrupted
result: pass
source: automated
coverage_id: 01-13/D2
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#audio focus and becoming noisy (PLAY-05, PLAY-06, PLAY-10, D-11)", "status"=>"pass"}

### 71. [01-13] Permanent loss and becoming noisy in every active state and Interrupted -> Paused with stopAll; later gain/online change nothing. Duck 0.3 -> 1.0 with no status change; pause while ducked restores 1.0; a call during a duck restores 1.0 on resume
expected: Permanent loss and becoming noisy in every active state and Interrupted -> Paused with stopAll; later gain/online change nothing. Duck 0.3 -> 1.0 with no status change; pause while ducked restores 1.0; a call during a duck restores 1.0 on resume
result: pass
source: automated
coverage_id: 01-13/D3
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#another media app / becoming noisy / navigation prompts", "status"=>"pass"}; {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#calls, navigation prompts, unplugging and other media apps", "status"=>"pass"}

### 72. [01-13] PLAY-10: in Paused, Idle (after stop and never played) and PlaybackError, gainAfterPause, transientLoss, permanentLoss, duckBegin, BecomingNoisy and ConnectivityChanged(online, networkChanged) give no commands (pure); after a user pause/stop and in an error, the handler loads nothing on gain, noisy or online events over 15 fake minutes
expected: PLAY-10: in Paused, Idle (after stop and never played) and PlaybackError, gainAfterPause, transientLoss, permanentLoss, duckBegin, BecomingNoisy and ConnectivityChanged(online, networkChanged) give no commands (pure); after a user pause/stop and in an error, the handler loads nothing on gain, noisy or online events over 15 fake minutes
result: pass
source: automated
coverage_id: 01-13/D4
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/state_machine_test.dart#after a user pause or stop, and in an error, focus, noisy and network events start nothing (PLAY-10)", "status"=>"pass"}; {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#after a user pause/stop, in PlaybackError", "status"=>"pass"}

### 73. [01-13] Invariant table over all 8 PlaybackStatus variants: (playing, Wi-Fi lock, focus) = Connecting/Playing/Buffering/Reconnecting (true, held, held), Interrupted (true, released, held), Paused/PlaybackError (false, released, released), Idle (false, released, released, processingState idle); acquire/release exactly once per enter/leave; post-stop state; onTaskRemoved stops only in Paused/Idle/PlaybackError
expected: Invariant table over all 8 PlaybackStatus variants: (playing, Wi-Fi lock, focus) = Connecting/Playing/Buffering/Reconnecting (true, held, held), Interrupted (true, released, held), Paused/PlaybackError (false, released, released), Idle (false, released, released, processingState idle); acquire/release exactly once per enter/leave; post-stop state; onTaskRemoved stops only in Paused/Idle/PlaybackError
result: pass
source: automated
coverage_id: 01-13/D5
verification: {"kind"=>"unit", "ref"=>"test/features/playback/engine/radio_audio_handler_test.dart#Wi-Fi lock, focus and the foreground service per state (PLAT-03, PLAT-06, PLAY-01)", "status"=>"pass"}; {"kind"=>"unit", "ref"=>"test/features/playback/engine/wifi_lock_channel_test.dart (5 tests incl. no handler registered)", "status"=>"pass"}; {"kind"=>"integration", "ref"=>"test/app/tracer_e2e_test.dart (lock held after the tile tap and Play, released after Pause and Stop)", "status"=>"pass"}; {"kind"=>"integration", "ref"=>"flutter analyze && dart analyze && flutter test (599 tests, All tests passed!); flutter build apk --release (built, channel and lock tag present in the dex)", "status"=>"pass"}

### 74. Coverage check: the user-story outcome
expected: The phase delivers 'listen without having to babysit the app': every user-flow step above passes, and 01-VERIFICATION.md has no open gap except CR-01, which plan 01-14 covers.
result: pass
original_result: issue
reported: "Coverage check (goal-backward, by Claude): the outcome holds on the owner phone for start, background playback, network recovery, budgets, calls and resume (tests 1,2,4,5,9-13,15,16 pass), but is not fully met while G-01-3 (no lock-screen controls), G-01-6 (now-playing shows artist only and misses the song in progress), G-01-7 (no status-bar icon) and verification gap CR-01 stay open. No separate gap: covered by those entries."
severity: major

<!-- Re-test round 2026-12-14 after gap plans 01-14..01-16 (owner chose re-test over restart). Tests 8 and 14 stay blocked (no headset hardware). -->
retest: "re-evaluated 2026-12-14: every user-flow step passes after the re-test round (tests 75-82); G-01-3, G-01-6, G-01-7 and G-01-76 are resolved and CR-01/CR-02 are closed by 01-14/01-16. Only hardware tests 8 and 14 remain blocked (no headset)."

### 75. Re-test G-01-6: now-playing right away, artist and title
expected: Release build. Start Радио 1 or БГ Радио in the middle of a song. Within about a second of audio starting, the notification shade, the lock-screen card (where shown) and the mini-player show 'Artist - Title' in correct Cyrillic under the station name, and the title stays the station name. Switch to Хоризонт (HLS): the previous song disappears at once and Хоризонт shows only the station name.
result: pass

### 76. Re-test CR-02: pressing Play during a call
expected: Release build. (1) Stop eRadioto, start a phone call, tap БГ Радио in the app: no radio audio during the call, 'На пауза' in the mini-player and notification, nothing starts 10 s later or after. (2) Hang up and press Play in the mini-player or notification: it plays within about 3 s. (3) While it plays, take a second call, then hang up: it goes quiet for the call and comes back by itself. (Bluetooth/car PLAY during a call and the 5-min headset resume are part of the hardware checks in tests 8/14; skip them if you have no headset.)
result: pass
original_result: issue
reported: "it is a pass on (1) and (3), but (2) cannot be executed 100%  as there is no notificaion, but using the mini player works as expected"
severity: minor
retest: "passes under the corrected truth of G-01-76: steps (1) and (3) pass and Play from the mini-player after hang-up works; the missing collapsed-shade card is Android behaviour."

### 77. Re-test: switching station during a call (Resume after hang-up)
expected: While a station plays, take a call, tap a different station during the call, then hang up. No audio during the call; the mini-player and notification show the NEW station as 'Прекъснато'; after hang-up the new station plays by itself within about 3 s.
result: pass

### 78. Re-check G-01-3: lock-screen media controls
expected: On the Hammer Iron 6 run adb shell settings get secure media_controls_lock_screen (0 = off) and turn on 'Show media on lock screen'; make sure face unlock doesn't skip the lock screen. If you can, also try a near-stock Android 13-15 phone. Lock-screen pause/play/stop work wherever other players show lock-screen controls. (No code fix is pending; this confirms the device-setting diagnosis.)
result: pass
original_result: issue
reported: "adb shell settings get secure media_controls_lock_screen returned null in the beginning, i set it to 1 and then to 0, both cases there was no notification even though show media on lock screen is turned on"
severity: major
gap: G-01-3 (re-check; no new gap)
resolution: "2026-12-14 owner confirmed: with face-unlock skip-lock-screen off, lock-screen controls appear and work. Device configuration; gap resolved."
retest: "owner device check 2026-12-14: with face-unlock skip-lock-screen off, lock-screen controls appear and work. G-01-3 resolved."

### 79. Android 8.0 (API 26) install, replaces test 17
expected: On an Android 8.0 emulator run flutter run --release and tap БГ Радио: the app installs, launches and plays. After the PR is open, CI job release-apk-checks is green and its log shows minSdkVersion:'26' / targetSdkVersion:'36'.
result: pass

### 80. TalkBack (untested part of test 7)
expected: Phone in Bulgarian, TalkBack on. Every mini-player control (Пауза/Пусни, Стоп) and every station tile is announced with a label, and each state change (Свързване…, Свързано/playing, На пауза, Повторно свързване…, Прекъснато) is spoken.
result: pass

### 81. 60 min screen-off on Xiaomi and Samsung, plus FGS video
expected: On a Xiaomi and a Samsung phone, on Wi-Fi and on 4G: start a station, lock the screen, leave it 60 min. No dropout and Android doesn't kill it. Also record the short background-playback video for the Play Console foreground-service declaration.
result: pass

### 82. Owner review: official streams and release diagnostics
expected: Give a disposition for each: (a) every shipped stream URL is the station's own official, publicly offered stream; (b) the 50-entry in-memory diagnostics log stays in release builds (accept), or gate RadioAudioHandler._log behind !kReleaseMode (fix).
result: pass
note: "Owner disposition 2026-12-14: (a) yes, every shipped stream URL is the station's own official, publicly offered stream; (b) keep the 50-entry in-memory diagnostics log in release builds (accepted)."

## Summary

total: 82
passed: 79
issues: 0
pending: 0
skipped: 3
blocked: 0

## Deferred Follow-Ups

- test: 8
  idea: "Re-test play/pause and next/previous from a wired headset, a Bluetooth headset and car Bluetooth when hardware is available"
  deferred_at: 2026-12-14
- test: 14
  idea: "Re-test unplugging wired headphones and disconnecting Bluetooth while playing (pauses, stays paused, no switch to speaker) when hardware is available"
  deferred_at: 2026-12-14

## Gaps

```yaml
- gap_id: G-01-3
  truth: "Lock the screen. Pause, play and stop from the lock screen and the notification. Each works. After Stop the notification disappears."
  status: resolved
  resolved_by: "owner device check 2026-12-14: with face_unlock_dismisses_keyguard=0 and media_controls_lock_screen restored, lock-screen controls work (device configuration, not an app defect)"
  resolved_at: 2026-12-14
  reason: "User reported: control from notification works as expected but there is no contols on the lock screen, it is running on android 15, the phone is hammer iron 6"
  severity: major
  test: 3
  device: "Hammer Iron 6, Android 15"
  notes: "Owner follow-up: lock-screen notifications are set to the least restrictive option (conversations, default and silent). Another music player that showed lock-screen controls on a Motorola Edge 60 shows none on this phone either, so it is likely a device or skin limitation. Diagnose before fixing; re-test on another phone."
  root_cause: "Not an app defect. On Android 13+ the lock-screen player is SystemUI's universal media player moved to the keyguard. eRadioto provides a public MediaStyle notification with an active session token, PLAY/PAUSE/STOP actions and metadata, and the shade card and resumption card both work on this phone. SystemUI shows the lock-screen player only when Settings.Secure.media_controls_lock_screen is on, face bypass is off and the keyguard is showing. A second player also lacks lock-screen controls on this phone, so a device setting or OEM skin is the likely cause."
  artifacts: []
  missing: []
  disposition: "no code fix; confirm on device"
  recheck: "adb shell settings get secure media_controls_lock_screen (0 means off; enable 'Show media on lock screen'); check face unlock does not skip the lock screen; re-test on a near-stock Android 13-15 phone. Reopen as an app bug if another player shows lock-screen controls on the Hammer and eRadioto does not."
  recheck_result: "2026-12-14 test 78: adb shell settings get secure media_controls_lock_screen returned null in the beginning, i set it to 1 and then to 0, both cases there was no notification even though show media on lock screen is turned on. Not yet re-tested on a near-stock phone."
  owner_note: "2026-12-14: owner believes it is device- or Android-version-specific; lock-screen controls were shown when testing eRadioto on previous phones."
  recheck_root_cause: "2026-12-14 re-diagnosis (live SystemUI dump on the Hammer, read-only): face unlock is enrolled and 'face unlock skips the lock screen' is on by default (face_unlock_dismisses_keyguard unset -> config_faceAuthDismissesKeyguard=true), so KeyguardBypassController.bypassEnabled=true. Android 15 SystemUI then hides the whole lock-screen notification stack ('Override: bypass (keyguard)') and keeps media off the keyguard, for every app; this skin draws the media card inside that stack. media_controls_lock_screen has no effect while bypass is on. Positive control: the same release APK shows lock-screen controls on a stock Android 15 emulator. App notification/session setup unchanged since e38db8f. Contributing: media_controls_lock_screen left at 0 after test 78; waking with the enrolled power-key fingerprint skips the lock screen."
  recheck_disposition: "no code fix; owner confirms with face skip-lock-screen off (adb shell settings put secure face_unlock_dismisses_keyguard 0), media_controls_lock_screen restored (adb shell settings delete secure media_controls_lock_screen), waking without the enrolled finger. Reopen as an app bug only if another player then shows lock-screen controls and eRadioto does not."
  owner_observation: "2026-12-14: after locking and pressing power, the lock-screen controls appear for a moment and then disappear; after turning the screen off and on again they do not appear at all. Consistent with face-unlock bypass hiding the keyguard notification stack once face auth starts."
  debug_session: .planning/debug/lock-screen-media-controls-missing.md
- gap_id: G-01-6
  truth: "Now-playing artist and title show in correct Cyrillic in the notification and appear right after playback starts, without waiting for the next song (01-08 D5)."
  status: resolved
  resolved_by: 01-15-PLAN.md
  resolved_at: 2026-12-14
  reason: "User reported: pass, with a minor issue only artist name is displayed in the notification and the info does not appear if the playing begins midsong and will appear only after a new song begins"
  severity: minor
  test: 6
  notes: "Cyrillic itself is correct. Two symptoms: (1) the notification shows only the artist, not artist + title; (2) a title sent before the first ready snapshot is dropped, matching REVIEW info finding \"ICY title before first ready dropped with no replay\" (01-08 _readySeenForGeneration)."
  root_cause: "Two app bugs. (1) mediaItemFor puts only the artist part in MediaItem.artist and the full 'Artist - Title' in displaySubtitle; Android 13+ media controls (shade, lock screen) and car displays read TITLE/DISPLAY_TITLE and ARTIST, and androidx MediaMetadataCompat.getDescription ignores DISPLAY_SUBTITLE when DISPLAY_TITLE is empty, so the song title is never shown. (2) RadioAudioHandler._onIcyTitle drops any ICY title that arrives before the generation's first ready snapshot. Media3 1.4.1 emits the first StreamTitle while BUFFERING; Icecast sends the current song in the first metadata block (18-54 ms after headers on 4 release streams), then zero-length blocks, so the current song never shows until the next one."
  artifacts:
    - path: "lib/features/playback/engine/media_session_mapping.dart"
      issue: "lines 65-80: artist = nowPlaying.artist ?? nowPlaying.text; full line only in displaySubtitle, which Android does not display"
    - path: "lib/features/playback/engine/radio_audio_handler.dart"
      issue: "lines 586-589: pre-ready titles return early and are not held; flag set in _onSnapshot 557-559, reset on generation change 409-413"
    - path: "test/features/playback/engine/media_session_mapping_test.dart"
      issue: "line 202 asserts the artist-only behaviour"
    - path: "test/features/playback/engine/radio_audio_handler_test.dart"
      issue: "lines 469-497 assert pre-ready titles are dropped"
  missing:
    - "While Playing with now-playing, set MediaItem.artist to the full now-playing text; keep title = station name; optionally displayTitle = station name and displaySubtitle = text"
    - "Hold the latest pre-ready ICY title per generation (e.g. IcyTitle? _pendingIcy), clear it on every generation change, and replay it through parseIcyTitle/_setNowPlaying on the generation's first ready snapshot"
    - "Rewrite the two tests: pre-ready title shown at ready; held title discarded on generation change; older-generation title never shown"
    - "Revise the 01-08 decisions in STATE.md that state pre-ready titles are dropped and artist = artist ?? text"
  debug_session: .planning/debug/now-playing-artist-only-and-late.md
- gap_id: G-01-7
  truth: "While playing, the status bar shows the white eRadioto radio icon (ic_stat_radio) in a release build (01-07 D6)."
  status: resolved
  reason: "User reported: language and lagest font size are ok, havent tested the talkback and there is no status bar icon at all"
  severity: major
  test: 7
  device: "Hammer Iron 6, Android 15"
  notes: "Bulgarian strings and the largest font size are OK. TalkBack is not tested yet. No status-bar icon at all, not even a square. Check whether other media apps show one on this phone (it may be the skin, as with G-01-3), and confirm ic_stat_radio reaches the release build and the notification small icon."
  root_cause: "Expected Android behaviour, not a defect. Since Android 11, SystemUI moves every MediaStyle notification with a session token out of the notification list into the media player card (MediaCoordinator filter), and the status bar only draws icons for notifications still in the list. No media app shows a status-bar icon (reproduced with eRadioto and Chrome on stock API 35). ic_stat_radio survives R8 and is attached to the notification; it shows as the white radio at the media card's top-left. Neither notification permission nor channel importance changes this."
  artifacts: []
  missing: []
  resolved_by: "diagnosis: expectation corrected (01-07 D6 was a pre-Android-11 expectation)"
  resolved_at: 2026-11-28
  corrected_truth: "On Android 11+, the media card in the shade (and on the lock screen where shown) shows the white eRadioto radio, not a square. The status-bar icon is only expected on Android 10 and below."
  debug_session: .planning/debug/status-bar-icon-missing.md
- gap_id: G-01-76
  truth: "After Play is pressed during a call from Stop (focus refused, Paused), the notification shows the station with 'На пауза' and its Play restarts the station after hang-up (CR-02, 01-16)."
  status: resolved
  resolved_by: "diagnosis: expectation corrected (Android SystemUI hides an inactive media card)"
  resolved_at: 2026-12-14
  reason: "User reported: it is a pass on (1) and (3), but (2) cannot be executed 100%  as there is no notificaion, but using the mini player works as expected"
  severity: minor
  test: 76
  notes: "Steps (1) and (3) pass. During/after the refused start there is no notification, so Play from the notification cannot be tested; Play from the mini-player after hang-up works."
  root_cause: "Expected Android behaviour, not an app defect. Stop leaves a SystemUI media-resumption entry (active=false) keyed by package; the refused start's notification inherits it (resume -> active conversion), and SystemUI reactivates a player only on STATE_PLAYING. The refused start publishes only CONNECTING then PAUSED, so the card stays inactive: hidden in the collapsed shade and on the lock screen, visible only in fully expanded Quick Settings. The app and audio_service do post the notification (startForeground on Connecting playing:true, STOP_FOREGROUND_DETACH on Paused). Test 3 differs because that session reached PLAYING."
  artifacts: []
  missing: []
  disposition: "no code fix; expectation corrected (as with G-01-7). Rejected workarounds: report PLAYING once during the call (contradicts owner decision 'Stay paused', misleads BT/car UIs); separate non-media notification (needs POST_NOTIFICATIONS)."
  corrected_truth: "After a refused start that follows Stop, Android keeps eRadioto's media card inactive because the session has not played: not shown in the collapsed shade or on the lock screen; may appear in fully expanded Quick Settings as 'БГ Радио / На пауза' with Play. After hang-up, Play from the mini-player (or that card, or headset/Bluetooth PLAY) starts within about 3 s."
  recheck: "Optional: repeat step (1), fully expand Quick Settings (second swipe) and look for the 'На пауза' card; adb shell dumpsys notification --noredact | grep -A5 bg.izk.radio shows the notification exists."
  debug_session: .planning/debug/no-notification-after-refused-play.md
```
