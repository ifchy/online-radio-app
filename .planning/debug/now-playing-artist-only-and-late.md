---
status: diagnosed
trigger: "G-01-6 now-playing-artist-only-and-late: The notification shows only the artist (not artist + title), and no now-playing info appears when playback starts mid-song; it only appears when the next song begins."
created: 2026-11-28T00:00:00Z
updated: 2026-11-28T00:40:00Z
goal: find_root_cause_only
---

## Current Focus

bug_class: Bohrbug, two independent deterministic causes. Symptom 2 is an ordering race, but the odds are so one-sided (server burst-on-connect) that it reproduces on every mid-song start.

reasoning_checkpoint:
  hypothesis: "(1) The notification shows the artist only because mediaItemFor writes the song title only into displaySubtitle. Every Android surface ignores that field here (legacy MediaMetadataCompat.getDescription ignores DISPLAY_SUBTITLE when DISPLAY_TITLE is unset; API 33+ system media controls read TITLE/DISPLAY_TITLE + ARTIST only), so line 2 = ARTIST = artist part only. (2) The current song never shows because Media3 delivers the first ICY StreamTitle while still BUFFERING. The first ICY sample is stamped at the start position and the server bursts it within ~20-50 ms. RadioAudioHandler._onIcyTitle drops pre-ready titles without holding them, and no repeat ever arrives: the server sends zero-length blocks and just_audio applies distinct() twice."
  confirming_evidence:
    - "media_session_mapping.dart:67-69: artist = nowPlaying.artist ?? text; displaySubtitle = text; displayTitle never set. NowPlaying.title is written nowhere."
    - "androidx.media 1.7.0 getDescription bytecode: without DISPLAY_TITLE it uses {TITLE, ARTIST, ALBUM, ...}. audio_service AudioService.java:621-627 builds contentTitle/contentText from that description."
    - "Android media-controls doc: system controls use TITLE, DISPLAY_TITLE, ARTIST (no DISPLAY_SUBTITLE)"
    - "media3 1.4.1 bytecode: onIcyMetadata stamps the first ICY sample at seekTimeUs. MetadataRenderer outputs when pts <= position. doSomeWork renders enabled renderers in STATE_BUFFERING."
    - "Live probe: bgradio128, nrj128, RADIO_1AAC_L, RADIO_ENERGYAAC_L all metaint 16000. block0 (current StreamTitle) arrives 18-54 ms after the headers; blocks 1-2 are zero-length."
    - "radio_audio_handler.dart:587-589 returns before parsing when !_readySeenForGeneration, and nothing is stored."
  falsification_test: "(1) If a MediaItem with artist = 'Артист - Песен' still shows only 'Артист' on the device, H1 is wrong (it would point to OEM truncation). (2) If logging in _onIcyTitle on device shows the first title arriving AFTER the ready snapshot, H2 is wrong."
  fix_rationale: "(1) Put the full line into ARTIST, the one field every surface shows as line 2. (2) Hold the latest pre-ready title for the current generation and publish it on first ready. The stale-title threat is already blocked by stop-before-load disposal plus generation stamps."
  blind_spots: "No on-device log of the actual event order on the Hammer Iron 6. The ordering is inferred from the Media3 bytecode plus live server burst timing. The Hammer skin's rendering of a long artist line is untested."
  candidate_causes:
    - "code: mediaItemFor field mapping (CONFIRMED)"
    - "code: _readySeenForGeneration drop-without-hold (CONFIRMED)"
    - "environment/platform: Android ignores DISPLAY_SUBTITLE (contributing, fixed contract)"
    - "data: Icecast/StreamTheWorld send StreamTitle once on connect then zero-length blocks (contributing, external)"
    - "config: bufferForPlaybackDuration 1000 ms pushes READY later (contributing, not root)"
    - "environment: Hammer Iron 6 OEM skin truncation (ELIMINATED, platform contract fully explains it)"
  and_gate: "yes for symptom 2: drop-without-hold AND first-title-before-READY AND no-repeat-until-change. Only the first is in our control. Yes for symptom 1: artist-only ARTIST field AND Android ignoring DISPLAY_SUBTITLE."

next_action: return ROOT CAUSE FOUND to orchestrator (diagnose-only)

## Symptoms

expected: Now-playing artist and title show in correct Cyrillic in the notification and appear right after playback starts, without waiting for the next song (01-08 D5).
actual: "pass, with a minor issue only artist name is displayed in the notification and the info does not appear if the playing begins midsong and will appear only after a new song begins". Cyrillic decoding itself is correct.
errors: None reported
reproduction: Test 6 in UAT (signed release build v0.1.0-rc.4, Hammer Iron 6 / Android 15)
started: Discovered during UAT 2026-11-28

## Eliminated

- hypothesis: A ClearNowPlaying issued on the Connecting->Playing (first ready) transition wipes a correctly accepted first title
  evidence: state_machine.dart:941-962 issues only CancelTimer(connect), RecordTimeToAudio and the optional budget/stable timers. There is no ClearNowPlaying and no generation bump.
  timestamp: 2026-11-28T00:26:00Z

- hypothesis: Cross-load dedupe hides the first title (just_audio's distinct() keeps the previous load's IcyMetadata)
  evidence: JustAudioStreamPlayer.load calls stop() first (just_audio_stream_player.dart:85-86). just_audio's _IdleAudioPlayer emits icyMetadata: null (just_audio.dart:4049-4062), so a new load's first title differs from the last value.
  timestamp: 2026-11-28T00:26:00Z

- hypothesis: The OEM skin (Hammer Iron 6) truncates or hides the song title
  evidence: The platform contract alone explains it. The legacy getDescription and the API 33+ system controls both show only TITLE + ARTIST, and ARTIST holds only the artist part.
  timestamp: 2026-11-28T00:30:00Z

- hypothesis: The 01-08 assumption "Media3 renders ICY at the playback position, which does not advance before READY, so titles arrive after READY"
  evidence: Falsified by the media3 1.4.1 bytecode. The first ICY sample is stamped at seekTimeUs (= start position), so pts <= position holds at once. MetadataRenderer.render runs in STATE_BUFFERING.
  timestamp: 2026-11-28T00:22:00Z

## Evidence

- timestamp: 2026-11-28T00:00:00Z
  checked: .planning/debug/ knowledge base
  found: No .planning/debug directory existed; no knowledge-base.md, no prior sessions.
  implication: No known-pattern candidate.

- timestamp: 2026-11-28T00:05:00Z
  checked: lib/features/playback/engine/media_session_mapping.dart:65-80
  found: While Playing with a NowPlaying, title = station.name, artist = nowPlaying.artist ?? nowPlaying.text ('Артист'), displaySubtitle = nowPlaying.text ('Артист - Песен'), displayTitle never set. NowPlaying.title ('Песен') is written to no field.
  implication: The song title only reaches the session inside displaySubtitle.

- timestamp: 2026-11-28T00:08:00Z
  checked: audio_service 0.18.19 AudioService.java:123-145 (createMediaMetadata) and :612-627 (buildNotification)
  found: MediaItem fields map 1:1 to METADATA_KEY_TITLE/ARTIST/DISPLAY_SUBTITLE (displayTitle only if non-null). The notification sets contentTitle = description.getTitle(), contentText = description.getSubtitle(), subText = description.getDescription(), where description = mediaMetadata.getDescription().
  implication: The notification text is whatever androidx.media builds as the description.

- timestamp: 2026-11-28T00:10:00Z
  checked: androidx.media 1.7.0 MediaMetadataCompat.getDescription() bytecode (javap on the cached aar)
  found: If DISPLAY_TITLE is empty, DISPLAY_SUBTITLE/DISPLAY_DESCRIPTION are ignored and text[0..2] are filled from PREFERRED_DESCRIPTION_ORDER = {TITLE, ARTIST, ALBUM, ALBUM_ARTIST, WRITER, AUTHOR, COMPOSER}. Here: [station name, 'Артист', null].
  implication: The legacy notification shows station name / artist only. displaySubtitle is dead because displayTitle is null.

- timestamp: 2026-11-28T00:12:00Z
  checked: developer.android.com/media/implement/surfaces/mobile (Android 13+ system media controls)
  found: System media controls (notification shade and lock screen on API 33+, this device is Android 15) read METADATA_KEY_TITLE / DISPLAY_TITLE for line 1 and METADATA_KEY_ARTIST for line 2. DISPLAY_SUBTITLE is not used.
  implication: On the owner's Android 15 phone, line 2 = ARTIST = 'Артист'. Setting displayTitle/displaySubtitle alone would fix only the pre-13 legacy path, not API 33+.

- timestamp: 2026-11-28T00:15:00Z
  checked: lib/features/playback/engine/radio_audio_handler.dart:156-160, 406-413, 556-570, 586-596
  found: _onIcyTitle returns early when !_readySeenForGeneration (587-589). The title is not stored anywhere. _readySeenForGeneration is set only in _onSnapshot on a current-generation ready snapshot (557-559) and reset on generation change (409-413).
  implication: Any title delivered before the first ready is lost.

- timestamp: 2026-11-28T00:18:00Z
  checked: just_audio 0.10.6 android AudioPlayer.java:244-252 (onMetadata) and :902-920 (collectIcyMetadata); lib/just_audio.dart:285-286, 533-534, 2120-2143
  found: onMetadata stores the IcyInfo and broadcasts it immediately, whatever the processing state. The Dart side pipes event.icyMetadata through distinct() twice; IcyMetadata == compares info+headers. Later events (incl. READY) carry the same icyMetadata, so it is suppressed. There is no replay.
  implication: A title dropped once is never re-delivered until the value changes, i.e. until the next song.

- timestamp: 2026-11-28T00:22:00Z
  checked: media3-exoplayer 1.4.1 bytecode: ProgressiveMediaPeriod$ExtractingLoadable.onIcyMetadata, MetadataRenderer.render/outputMetadata, ExoPlayerImplInternal.doSomeWork
  found: (a) The FIRST ICY sample is stamped at seekTimeUs (start position, 0 for a live load), not at its buffer position (seenIcyMetadata ? max(largestQueued, seek) : seekTimeUs). (b) MetadataRenderer outputs pending metadata when presentationTimeUs <= current position. (c) doSomeWork returns early only for STATE_IDLE(1)/STATE_ENDED(4). In STATE_BUFFERING, with the period prepared, it calls render(rendererPositionUs) on every enabled renderer. startRenderers happens only on the move to READY.
  implication: The first StreamTitle is delivered to onMetadata as soon as the first metadata block (after icy-metaint audio bytes) is extracted, while still BUFFERING. READY needs bufferForPlaybackDuration = 1000 ms (just_audio_stream_player.dart:22) plus renderer readiness. Whenever the metaint bytes arrive faster than READY, the title precedes READY and is dropped.

- timestamp: 2026-11-28T00:24:00Z
  checked: media3 IcyDataSource.readMetadata bytecode
  found: A zero-length metadata block (length byte 0) returns true without calling the listener.
  implication: Unchanged-title blocks never re-deliver the current title.

- timestamp: 2026-11-28T00:26:00Z
  checked: state_machine.dart:925-995 (_playerStateChanged), :765-770 (_stopEverything); just_audio.dart:4049-4062 (_IdleAudioPlayer emits icyMetadata: null)
  found: Connecting->Playing on ready issues no ClearNowPlaying and keeps the generation. Stop-before-load (just_audio_stream_player.dart:85-86) disposes the native player, and the idle platform resets Dart-side icyMetadata to null.
  implication: Neither a late clear nor a cross-load dedupe hides an accepted title. The only drop point is the pre-ready guard. The guard's threat (a stale native title replayed into a new load) is already blocked by stop-before-load.

- timestamp: 2026-11-28T00:34:00Z
  checked: Live probe of the release streams (python, Icy-MetaData: 1): bgradio128, nrj128 (MP3 128k), RADIO_1AAC_L, RADIO_ENERGYAAC_L (StreamTheWorld HE-AAC 48k)
  found: All icy-metaint 16000. Servers burst on connect: block0 (1.0 s of audio at 128k, 2.67 s at 48k) arrives 18-54 ms after the response headers and already carries the current song (e.g. "StreamTitle='THE WEATHER GIRLS - IT'S RAINING MEN';"). Blocks 1 and 2 arrive within ~110 ms and are zero-length (metalen=0).
  implication: The current song's title reaches Media3 within tens of ms of connect, long before decoder init + 1 s buffer give READY. It is then never repeated until the song changes. This reproduces "appears only after a new song begins" exactly. It also reproduces "artist only": the line splits into artist 'THE WEATHER GIRLS' (shown) and title 'IT'S RAINING MEN' (not shown).

- timestamp: 2026-11-28T00:36:00Z
  checked: test/features/playback/engine/radio_audio_handler_test.dart:469-497 and test/features/playback/engine/media_session_mapping_test.dart:192-205
  found: The handler test 'an ICY title that arrives before the load is ready is ignored' asserts the drop (nowPlaying null after ready). The mapping test asserts item.artist == 'Артист' with displaySubtitle 'Артист - Песен'.
  implication: Both defects are locked in by the unit tests. Gate gap: no test models what Android actually displays, or Media3's pre-READY ICY delivery.

## Resolution

root_cause: "(1) mediaItemFor (media_session_mapping.dart:67-69) puts only the artist part into MediaItem.artist and the full 'Artist - Title' line only into displaySubtitle with no displayTitle. Android shows line 2 from METADATA_KEY_ARTIST (API 33+ system media controls; legacy notification via MediaMetadataCompat.getDescription, which ignores DISPLAY_SUBTITLE when DISPLAY_TITLE is unset), so the song title is never visible.; (2) RadioAudioHandler._onIcyTitle (radio_audio_handler.dart:586-589) drops every title that arrives before the generation's first ready snapshot without holding it. Media3 1.4.1 delivers the first ICY StreamTitle while still BUFFERING: it stamps the first ICY sample at the start position and renders it during STATE_BUFFERING, and the servers burst it within ~20-50 ms of connect. Servers then send zero-length metadata blocks and just_audio dedupes with distinct(), so the current song is never re-delivered and the first visible title is the next song's."
fix:
verification:
files_changed: []
