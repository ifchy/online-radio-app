---
status: diagnosed
trigger: "G-01-3 lock-screen-media-controls-missing: Media controls do not appear on the lock screen on a Hammer Iron 6 (Android 15), while the media notification/card controls in the shade work."
created: 2026-11-28T21:18:28Z
updated: 2026-11-28T21:50:00Z
---

## Current Focus

hypothesis: device-side SystemUI gate hides the lock-screen UMO; app meets every prerequisite (see "Current Focus (final)" below for the full reasoning checkpoint)
test: owner runs the adb checks and re-tests on a second phone (listed in Resolution / the diagnosis)
expecting: media_controls_lock_screen = 0, or face bypass on, or vendor skin; eRadioto shows lock-screen controls on a near-stock phone
next_action: diagnosis returned to the caller; no app change proposed
bug_class: Bohrbug (deterministic, device-configuration dependent)

## Symptoms

expected: Lock the screen. Pause, play and stop from the lock screen and the notification. Each works. After Stop the notification disappears.
actual: "control from notification works as expected but there is no contols on the lock screen, it is running on android 15, the phone is hammer iron 6". Owner follow-up: lock-screen notification setting is the least restrictive ("conversations, default and silent"); another music player that showed lock-screen controls on a Motorola Edge 60 shows none on this phone either.
errors: None reported
reproduction: Test 3 in UAT (signed release build v0.1.0-rc.4)
started: Discovered during UAT 2026-11-28

## Eliminated

## Evidence

- timestamp: 2026-11-28T21:18:28Z
  checked: .planning/debug/knowledge-base.md (Phase 0)
  found: no knowledge base exists yet (no prior debug sessions); MemPalace not queried
  implication: no known-pattern candidate

- timestamp: 2026-11-28T21:25:00Z
  checked: android/app/src/main/AndroidManifest.xml (whole file)
  found: AudioService declared with foregroundServiceType="mediaPlayback", exported, MediaBrowserService intent-filter (line ~40-48); MediaButtonReceiver declared (~50-57); FOREGROUND_SERVICE + FOREGROUND_SERVICE_MEDIA_PLAYBACK + WAKE_LOCK declared; no POST_NOTIFICATIONS (exempt for media). MainActivity extends AudioServiceActivity (kotlin/bg/izk/radio/MainActivity.kt). Nothing lock-screen related is (or needs to be) declared; the keyguard media player is drawn by SystemUI, not by the app.
  implication: manifest cannot suppress lock-screen media controls

- timestamp: 2026-11-28T21:25:00Z
  checked: lib/app/bootstrap.dart:85-102 (AudioServiceConfig)
  found: channelId 'bg.izk.radio.playback', channelName localized, icon drawable/ic_stat_radio, androidNotificationOngoing false, androidStopForegroundOnPause true, androidResumeOnClick true. No visibility/importance knobs exist in AudioServiceConfig 0.18.19 (only channel id/name/description, color, icon, badge, clickStartsActivity, ongoing).
  implication: the app cannot set channel importance or notification visibility through audio_service; whatever audio_service hard-codes is what ships

- timestamp: 2026-11-28T21:25:00Z
  checked: ~/.pub-cache/hosted/pub.dev/audio_service-0.18.19/android/src/main/java/com/ryanheise/audioservice/AudioService.java
  found: |
    - getNotificationBuilder() :669-672 sets NotificationCompat.VISIBILITY_PUBLIC on every notification
    - buildNotification() :641-642 uses MediaStyle().setMediaSession(mediaSession.getSessionToken()) (the token SystemUI needs to build the media player); :643-645 compact indices only below API 33
    - createChannel() :687-697 creates the channel with IMPORTANCE_LOW (same as Media3 DefaultMediaNotificationProvider and most players)
    - enterPlayingState() :705-713 calls mediaSession.setActive(true) then startForeground(NOTIFICATION_ID, buildNotification())
    - setState() :531 PlaybackState actions = AUTO_ENABLED_ACTIONS (STOP|PAUSE|PLAY|REWIND|FAST_FORWARD|SET_RATING) | bits of the app's controls; Stop is a CustomAction on API 33+ (:457-466)
    - onCreate() :317 FLAG_HANDLES_QUEUE_COMMANDS, :322 setSessionToken
  implication: notification is public, MediaStyle carries the session token, session is active while playing, PlaybackState carries play/pause/stop - all prerequisites for the Android 13+ SystemUI media player (shade AND keyguard) are met

- timestamp: 2026-11-28T21:25:00Z
  checked: lib/features/playback/engine/media_session_mapping.dart:20-52 and radio_audio_handler.dart:621-639
  found: playbackStateFor gives playing:true + processingState loading/ready/buffering while active, controls [pause, stop] or [play, stop], compact [0,1], systemActions {}; handler publishes MediaItem (title = station name, isLive) before PlaybackState on every transition
  implication: session metadata and actions are present; nothing app-side hides or blanks the session

- timestamp: 2026-11-28T21:40:00Z
  checked: 01-UAT.md test 9 (pass) and radio_audio_handler.dart:273-282 (getChildren(recentRootId))
  found: on this same Hammer Iron 6, after Stop "the Android media card's Play restarts the last station". Media resumption is a feature of SystemUI's universal media player (UMO), which only exists when Utils.useQsMediaPlayer() is true (SystemUI util/Utils.java:96-108 and :115-118, android15-release)
  implication: this phone uses the AOSP UMO media carousel, and it already accepts eRadioto's session (shade card plus resumption card). The lock-screen player is the same carousel moved to another host

- timestamp: 2026-11-28T21:45:00Z
  checked: AOSP android15-release SystemUI media sources (fetched to scratchpad) - KeyguardMediaController.kt:188-201, MediaHierarchyManager.kt:126-128, 598-617, 1203-1233, 1301-1307, MediaCarouselController.kt:683-701, 832-863
  found: |
    The lock-screen UMO is shown only when ALL of these hold:
    (a) Settings.Secure.MEDIA_CONTROLS_LOCK_SCREEN is true (default true; "Show media on lock screen"); MediaHierarchyManager:1224 `onLockscreen && allowMediaPlayerOnLockScreen -> LOCATION_LOCKSCREEN`, otherwise QQS; MediaCarouselController.isLockedAndHidden() hides the carousel when it is false
    (b) !bypassController.bypassEnabled (face unlock with "skip lock screen" off); MediaHierarchyManager:1203-1204, KeyguardMediaController:194
    (c) StatusBarState.KEYGUARD and not dozing/AOD
    (d) the LOCKSCREEN MediaHost is visible: showsOnlyActiveMedia = true (KeyguardMediaController:87), i.e. there is active media (playing, or paused under the timeout)
    Only (d) depends on the app, and the shade card proves (d) holds while playing.
  implication: everything SystemUI needs from the app is the same for shade and lock screen; the remaining gates are device settings or skin code

- timestamp: 2026-11-28T21:45:00Z
  checked: AOSP android15-release media pipeline - MediaDataProcessor.kt:323-324, LegacyMediaDataManagerImpl.kt:395, MediaDataFilterImpl.kt:113-114, LegacyMediaDataFilterImpl.kt:118-119 (grep for VISIBILITY_/importance/sensitive/publicMode)
  found: a media notification is admitted when `useQsMediaPlayer && isMediaNotification(sbn)` (MediaStyle + session token). The filter checks only the user/profile. Nothing reads notification visibility or channel importance
  implication: IMPORTANCE_LOW (audio_service) and the owner's lock-screen notification setting ("conversations, default and silent") do not affect the UMO lock-screen player. That setting controls the notification list, not the media player

- timestamp: 2026-11-28T21:45:00Z
  checked: owner's control experiment (UAT G-01-3 notes) plus web research on the device and Android 15 behaviour
  found: another music player that shows lock-screen controls on a Motorola Edge 60 shows none on the Hammer Iron 6. The Hammer Iron 6 5G is a 2025 myPhone rugged phone (MediaTek Dimensity 6300, Android 15, vendor/ODM build). Android 15 reports of missing lock-screen media are fixed by turning on "Show media on lock screen" (Settings > Security & privacy > More security & privacy on Android 15; Settings > Sound > Media on Pixel/older builds)
  implication: the fault follows the phone, not the app. The most likely cause is a device gate: media_controls_lock_screen off (default or toggled), face-unlock bypass, or a vendor SystemUI/keyguard change

## Eliminated

- hypothesis: channel created with IMPORTANCE_LOW hides the media player on the lock screen
  evidence: the AOSP 15 media pipeline never reads importance (MediaDataProcessor:324, filters :113-119). Media3 and most players also use IMPORTANCE_LOW, including the comparison player that works on the Motorola
  timestamp: 2026-11-28T21:45:00Z

- hypothesis: notification visibility PRIVATE/SECRET redacts the media player on the lock screen
  evidence: audio_service AudioService.java:670 hard-codes VISIBILITY_PUBLIC on every notification, and the UMO pipeline does not read visibility
  timestamp: 2026-11-28T21:45:00Z

- hypothesis: MediaStyle has no session token, so SystemUI cannot build a media player
  evidence: AudioService.java:641-642 setMediaSession(token). The shade UMO card and the resumption card both appear on this phone (UAT tests 3 and 9), which requires a token
  timestamp: 2026-11-28T21:45:00Z

- hypothesis: media session is inactive or PlaybackState lacks play/pause/stop actions
  evidence: AudioService.java:705-713 setActive(true) on entering playing; :531 actions = AUTO_ENABLED_ACTIONS (PLAY|PAUSE|STOP...) | control bits; Stop is a CustomAction on API 33+ (:457-466). The shade controls work, and the lock-screen player renders the same controls from the same session
  timestamp: 2026-11-28T21:45:00Z

- hypothesis: the app (manifest/MainActivity) must opt in to lock-screen display (showWhenLocked, etc.)
  evidence: the keyguard media player is drawn by SystemUI (KeyguardMediaController/MediaHierarchyManager), not by an app window. No app flag gates it
  timestamp: 2026-11-28T21:45:00Z

- hypothesis: the device lacks the AOSP UMO (useQsMediaPlayer false), so the media notification is a plain notification hidden on the lock screen
  evidence: UAT test 9 shows the media-resumption card after Stop on this phone. Resumption needs useQsMediaPlayer (SystemUI Utils.java:115-118)
  timestamp: 2026-11-28T21:45:00Z

## Current Focus (final)

bug_class: Bohrbug (deterministic, device-configuration dependent; not intermittent)
reasoning_checkpoint:
  hypothesis: "Lock-screen media controls are missing because a device-side SystemUI gate (media_controls_lock_screen off, face-unlock bypass, or vendor keyguard code) keeps the UMO from moving to LOCATION_LOCKSCREEN; eRadioto's session already meets every app-side prerequisite"
  confirming_evidence:
    - "The shade UMO card and the resumption card work for eRadioto on the same phone (UAT 3, 9), so the session, token, actions and active state are valid"
    - "AOSP 15 lock-screen placement depends only on MEDIA_CONTROLS_LOCK_SCREEN, bypass, keyguard state and active media (MediaHierarchyManager:1203-1233)"
    - "A second, unrelated player that shows lock-screen controls on a Motorola Edge 60 shows none on this phone"
  falsification_test: "On the Hammer: if `adb shell settings get secure media_controls_lock_screen` is null/1, bypass is off, and another player DOES show lock-screen controls while eRadioto does not, the hypothesis is wrong. Alternatively, if eRadioto shows no lock-screen controls on a stock-ish Android 13-15 phone (Pixel/Motorola/Samsung) with the setting on"
  fix_rationale: "No app fix applies. The resolution is a device setting change or accepting a skin limitation, plus a re-test on a second phone"
  blind_spots: "No device access: the Hammer's secure settings, face-unlock state and SystemUI build are unobserved. The identity of the comparison player is unknown. eRadioto has not yet been seen on another phone's lock screen"
  candidate_causes:
    - "code: audio_service channel importance / visibility / token / session activity / actions (all eliminated by source + shade evidence)"
    - "config (device): Settings.Secure.media_controls_lock_screen = 0 ('Show media on lock screen' off, possibly as a vendor default)"
    - "config (device): face unlock enrolled with 'skip lock screen' (KeyguardBypassController.bypassEnabled)"
    - "environment: myPhone/MediaTek vendor SystemUI or keyguard build that drops the LOCKSCREEN media host"
  and_gate: "no - any one device gate is enough to hide the lock-screen player; no app-side condition is needed (the comparison player fails too)"
next_action: return diagnosis to the caller (find_root_cause_only)

## Resolution

root_cause: "Not in app code. The lock-screen media player is a SystemUI surface (the Android 13+ UMO) that eRadioto already feeds correctly (public MediaStyle notification with session token, active session, play/pause/stop actions; the shade and resumption cards work on the same phone). It is hidden by a device-side gate on the Hammer Iron 6: most likely 'Show media on lock screen' (Settings.Secure.media_controls_lock_screen) is off, or face-unlock bypass is on, or the myPhone/MediaTek SystemUI build has removed or overridden the lock-screen media host. The owner's control experiment (another player loses lock-screen controls on this phone only) supports this."
confidence: "high that the cause is device-side, not app code; which device gate applies is unconfirmed (no device access)"
fix: "(diagnosis only) none in app code"
verification:
files_changed: []
