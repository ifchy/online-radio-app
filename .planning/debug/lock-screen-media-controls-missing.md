---
status: diagnosed
trigger: "G-01-3 lock-screen-media-controls-missing: Media controls do not appear on the lock screen on a Hammer Iron 6 (Android 15), while the media notification/card controls in the shade work."
created: 2026-11-28T21:18:28Z
updated: 2026-12-14T13:10:00Z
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

## Re-check 2026-12-14

### Current Focus (re-check)

hypothesis: face-unlock bypass (KeyguardBypassController.bypassEnabled=true, observed) hides the lock-screen UMO on this phone; earlier note: the first diagnosis named media_controls_lock_screen as the most likely gate; UAT test 78 shows it is null (default on) and toggling 1/0 changes nothing, so either another device gate applies or something app-side differs from players that do work
test: read-only adb inspection of the attached Hammer Iron 6 (dumpsys notification / media_session / SystemUI dumpables, secure settings), plus audio_service 0.18.19 source and app config
expecting: SystemUI dump shows which KeyguardMediaController/MediaHierarchyManager gate is false; notification dump shows importance/visibility/flags for bg.izk.radio
next_action: optional stock Android 15 emulator differential, then write the reasoning checkpoint and return ROOT CAUSE FOUND
bug_class: Bohrbug (deterministic on this device)

### Evidence (re-check)

- timestamp: 2026-12-14T12:00:00Z
  checked: adb devices on the dev machine
  found: the Hammer Iron 6 is attached over wireless adb (serial 20250907443, mPTech Hammer_Iron_6, Android 15 / SDK 35, fingerprint Hammer/Hammer_Iron_6_EEA/HS2512:15/AP3A.240905.015.A2/1778565886:user/release-keys); also an API 26 emulator
  implication: direct read-only device evidence is available; no device settings will be changed

- timestamp: 2026-12-14T12:10:00Z
  checked: adb shell settings get secure ... on the Hammer (read-only)
  found: media_controls_lock_screen=0 (left at 0 by the owner's last toggle in test 78), lock_screen_show_notifications=1, lock_screen_allow_private_notifications=1, lock_screen_show_silent_notifications=1, lock_screen_show_only_unseen_notifications=0, face_unlock_dismisses_keyguard=null (resource default applies). SystemUI is /system_ext/priv-app/MtkSystemUI versionName 15.1.250620 plus overlays com.pri.systemui.overlay and com.mediatek.systemuiresoverlay
  implication: lock-screen notification settings are permissive; the media setting is currently OFF and must be restored after testing; SystemUI is a MediaTek/ODM fork of AOSP 15 (package names com.android.systemui.media.controls.* match AOSP)

- timestamp: 2026-12-14T12:12:00Z
  checked: adb shell dumpsys media_session; dumpsys power; dumpsys window policy
  found: no active session (nothing playing), wakefulness Asleep, keyguard showing. Last MediaButtonReceiver = bg.izk.radio/com.ryanheise.audioservice.MediaButtonReceiver; last audio playback uid 10306 = bg.izk.radio
  implication: live playing state cannot be observed now; SystemUI's static gates can

- timestamp: 2026-12-14T12:15:00Z
  checked: adb shell dumpsys activity service com.android.systemui/.SystemUIService (KeyguardMediaController, DeviceEntryFaceAuthRepositoryImpl, MediaCarouselController, MediaDataManager dumpables)
  found: |
    KeyguardMediaController: visible=false, useSplitShade=false, bypassController.bypassEnabled=true, lastUsedStatusBarState=KEYGUARD
    DeviceEntryFaceAuthRepositoryImpl: lockscreenBypassEnabled: true; FaceManager sensor ID 4, Strength 0 (convenience), Type 1; mFaceEnrolled: true; isFaceEnabledAndEnrolled=true
    MediaDataManager/MediaCarouselController: eRadioto is in the carousel as a resumption entry (app=eRadioto, song=Радио 1, artist=RICHARD MARX - ANGELIA, resumption=true, active=false); carousel location 2, "only active true"
  implication: SystemUI itself reports the keyguard face-unlock bypass as ENABLED on this phone. In AOSP 15 KeyguardMediaController.refreshMediaPosition requires !bypassController.bypassEnabled for the lock-screen media player, and MediaHierarchyManager treats the keyguard as "not on lockscreen" when bypass is on. This gate is independent of the app and of media_controls_lock_screen, which explains why null/1/0 made no difference and why another player also shows nothing

- timestamp: 2026-12-14T12:25:00Z
  checked: adb shell cmd overlay lookup (resource values) + settings list secure + dumpsys face
  found: android:bool/config_faceAuthDismissesKeyguard = true (AOSP default is also true, core/res config.xml:5709); com.android.systemui:integer/config_face_unlock_bypass_override = 0 (no override); face_unlock_dismisses_keyguard unset; lockscreen.options=enable_facelock; FaceProvider sensor 4 has 1 enrolled template (accept 296 / reject 659); fingerprint sensor 5 (BIOMETRIC_STRONG) used for most unlocks
  implication: face unlock is enrolled and "face unlock skips the lock screen" is ON by default (no one ever wrote the setting). This is exactly KeyguardBypassController.bypassEnabled (AOSP 15 KeyguardBypassController.kt:106-114, 147-151)

- timestamp: 2026-12-14T12:30:00Z
  checked: AOSP android15-release KeyguardMediaController.kt:188-201, MediaHierarchyManager.kt:1204-1224, NotificationWakeUpCoordinator.kt:487-496 (fetched to scratchpad)
  found: |
    stock AOSP hides lock-screen media in three places when bypassEnabled is true:
    - KeyguardMediaController.visible requires isBypassNotEnabled
    - MediaHierarchyManager: onLockscreen = !bypassEnabled && KEYGUARD, so the UMO never goes to LOCATION_LOCKSCREEN
    - NotificationWakeUpCoordinator.overrideDozeAmountIfBypass(): on KEYGUARD with bypass, setHardDozeAmountOverride(dozing = true, "Override: bypass (keyguard)"), i.e. the whole notification stack (whose first child is the MediaContainerView) is drawn as dozed/hidden on the lock screen
  implication: with face bypass on, AOSP 15 shows neither notifications nor the media player on the lock screen; only the icons. This matches the owner's words "there was no notification"

- timestamp: 2026-12-14T12:35:00Z
  checked: SystemUI dump NotificationWakeUpCoordinator + NotificationStackScrollLayout sections (Hammer, read-only)
  found: hardDozeAmountOverride: 1.0, hardDozeAmountOverrideSource: "Override: bypass (keyguard)", mNotificationsVisible: false; NSSL mDozeAmount=1.0, hideAmount=1.0; NSSL child 0 = MediaContainerView (gone), child 1 = an AccuWeather notification row at visibility 4 (INVISIBLE), alpha 0.0
  implication: the device is actively applying the bypass override that hides the notification stack on the keyguard. Not specific to eRadioto: the AccuWeather notification is hidden the same way

- timestamp: 2026-12-14T12:40:00Z
  checked: SystemUI log buffers (dumpsys ... SystemUIService buffers): KeyguardMediaControllerLog, MediaView, MediaTimeout, MediaCarouselCtlrLog, BiometricUnlockLogger, DozeLog (retained 12-13 13:41 .. 12-14 06:49 EET)
  found: |
    - eRadioto played at 05:26, 05:29, 05:33, 05:42:46-05:47:11, 05:47:24-05:55:56, 06:36:36-06:40:43 (MediaTimeout CONNECTING -> PLAYING -> NONE), each time added to the carousel as active: true
    - the owner had the lock screen on (screen on, keyguard showing) while eRadioto was PLAYING at 05:43:09-05:43:12, 05:43:52-05:43:54, 05:45:29-05:45:32, 05:46:55-05:46:57 and 05:47:32-05:47:40; MediaView logged "location (setCurrentState): -1 -> 2" (2 = LOCATION_LOCKSCREEN) at 666 x 313 at 05:47:32.857, i.e. SystemUI built eRadioto's player for the lock-screen host
    - this MtkSystemUI build differs from stock: KeyguardMediaControllerLog shows visible=true with bypassNotEnabled=false (06:39:55 KEYGUARD, and in SHADE at 06:36:36 / 06:40:23), and location 2 is also used while unlocked. The skin draws its media card through the notification-stack MediaContainerView in both shade and keyguard. On the keyguard that container sits inside the stack that the bypass override hides (previous evidence)
    - BiometricUnlockLogger: every face pass logs bypass=true (12-13 13:41 onwards); several wakes were power-key fingerprint MODE_WAKE_AND_UNLOCK (04:58, 05:03, 05:12, 05:29:06, 05:43:50, 06:02, 06:15, 06:40:23), which skip the lock screen entirely
  implication: eRadioto's session reached SystemUI and was placed for the lock-screen host; what hides it is the keyguard notification stack being forced into the doze/hidden state by face bypass. The fingerprint-on-power-key wake-and-unlock is a second confounder for tests (the lock screen is never shown)

- timestamp: 2026-12-14T12:45:00Z
  checked: git log -p lib/app/bootstrap.dart, pubspec.yaml, android/app/src/main/AndroidManifest.xml (coordinator request: any app change since early builds)
  found: AudioServiceConfig has had the same channel id 'bg.izk.radio.playback', androidNotificationOngoing false, androidStopForegroundOnPause true and androidResumeOnClick true since e38db8f (walking skeleton); later commits only localised the channel name (d9886c2) and added the icon (d9886c2/675acdc). audio_service ^0.18.19 / just_audio ^0.10.6 / audio_session ^0.2.4 unchanged since e38db8f. Manifest service/receiver/permissions unchanged since e38db8f. audio_service hard-codes IMPORTANCE_LOW + VISIBILITY_PUBLIC (no config knob)
  implication: nothing in the app's notification/session setup has changed since the builds that showed lock-screen controls on the owner's earlier phones

- timestamp: 2026-12-14T12:50:00Z
  checked: adb devices after the APK pull attempt
  found: the Hammer went offline over wireless adb (both transports "offline"); vendor MtkSystemUI.apk could not be pulled for disassembly; no settings were changed on the device
  implication: remaining confirmation must be done by the owner (commands in the diagnosis)

- timestamp: 2026-12-14T13:05:00Z
  checked: stock Android 15 emulator differential (AVD Medium_Phone_API_35, google/sdk_gphone64_arm64 AE3A.240806.036, no face unlock), same release APK the owner used (build/app/outputs/flutter-apk/app-release.apk, built 2026-12-14 06:18, versionCode 1, target 36)
  found: |
    tapped Радио 1 -> media_session bg.izk.radio active=true, PLAYING(3), actions=3669711, custom action Stop (identical to the Hammer's MediaTimeout log)
    KEYCODE_SLEEP then KEYCODE_WAKEUP with the keyguard enabled -> isKeyguardShowing=true; KeyguardMediaController visible=true, bypassController.bypassEnabled=false, MediaContainerView VISIBLE 42,0-1038,483; carousel location 2; hardDozeAmountOverrideSource n/a
    screenshot: the lock screen shows the eRadioto player (radio icon, "Радио 1", "DURAN DURAN - NOTORIOUS", Pause button, Stop square) above the other notifications
  implication: positive control. The current app build produces lock-screen media controls on stock Android 15 when face bypass is not active. The only relevant difference on the Hammer is bypassEnabled=true (plus the vendor skin hosting the card in the notification stack)

### Eliminated (re-check)

- hypothesis: Settings.Secure.media_controls_lock_screen off is what hides the lock-screen player on the Hammer
  evidence: owner saw no change with null (default on), 1 or 0 (test 78); SystemUI placed the player at LOCATION_LOCKSCREEN at 05:47:32 while PLAYING, so the setting allowed it then. It is now 0 (left by the owner) and must be restored, but it is not the root cause
  timestamp: 2026-12-14T12:40:00Z

- hypothesis: something app-side changed since the builds that showed lock-screen controls (channel importance, AudioServiceConfig, plugin versions, manifest)
  evidence: git log -p shows AudioServiceConfig channel id and flags, plugin versions and manifest service/receiver entries unchanged since e38db8f; audio_service hard-codes IMPORTANCE_LOW + VISIBILITY_PUBLIC; the same APK shows lock-screen controls on stock Android 15
  timestamp: 2026-12-14T13:05:00Z

- hypothesis: SystemUI on the Hammer rejects or never builds eRadioto's player (session/token/actions/active state)
  evidence: MediaCarouselCtlrLog "add player ... active: true" for every playback; MediaView "location -1 -> 2, 666 x 313" on the keyguard at 05:47:32; the shade card works (UAT 3)
  timestamp: 2026-12-14T12:40:00Z

### Current Focus (re-check, final)

bug_class: Bohrbug (deterministic, device-configuration dependent)
reasoning_checkpoint:
  hypothesis: "On the Hammer Iron 6 the lock-screen media player (and every lock-screen notification) is hidden because face unlock is enrolled and 'face unlock skips the lock screen' is on by default (face_unlock_dismisses_keyguard unset -> config_faceAuthDismissesKeyguard=true), so KeyguardBypassController.bypassEnabled=true. AOSP 15 then forces the keyguard notification stack into the dozed/hidden state (NotificationWakeUpCoordinator 'Override: bypass (keyguard)'), and this skin draws the media card inside that stack's MediaContainerView"
  confirming_evidence:
    - "Live SystemUI dump on the Hammer: KeyguardMediaController bypassController.bypassEnabled=true; DeviceEntryFaceAuthRepositoryImpl lockscreenBypassEnabled=true, mFaceEnrolled=true; NotificationWakeUpCoordinator hardDozeAmountOverrideSource='Override: bypass (keyguard)', mNotificationsVisible=false; an AccuWeather notification row is INVISIBLE/alpha 0 the same way"
    - "Resource lookup on the Hammer: config_faceAuthDismissesKeyguard=true, config_face_unlock_bypass_override=0; setting face_unlock_dismisses_keyguard never written"
    - "AOSP android15-release source: NotificationWakeUpCoordinator.overrideDozeAmountIfBypass() :487-496; KeyguardMediaController.refreshMediaPosition :194-201; MediaHierarchyManager.calculateLocation :1204-1224"
    - "BiometricUnlockLogger logs bypass=true on every face pass from 12-13 13:41 on"
    - "Control: another music player also has no lock-screen controls on this phone; the same eRadioto APK shows full lock-screen controls on stock Android 15 (emulator screenshot)"
    - "Owner's own words in test 78: 'there was no notification' on the lock screen, i.e. the whole notification stack is hidden, not just media"
  falsification_test: "With face_unlock_dismisses_keyguard=0 (or the face model removed) and media_controls_lock_screen=1, SystemUI dump shows bypassEnabled=false and no 'bypass (keyguard)' override. If the lock screen (woken without the enrolled finger) then shows other apps' notifications and another player's controls but still no eRadioto player, the hypothesis is wrong and it is an app bug"
  fix_rationale: "No app change can override keyguard bypass: the hiding happens in SystemUI after eRadioto's player has been built and placed for the lock-screen host. The remedy is a device setting (turn off 'Skip lock screen' for face unlock, or don't enrol face) plus restoring media_controls_lock_screen"
  blind_spots: "The MtkSystemUI APK could not be disassembled (device dropped off adb), so the vendor's exact KeyguardMediaController/MediaHierarchyManager changes are inferred from logs (visible=true with bypass on; location 2 also in SHADE). Not yet observed on the Hammer with bypass off. The owner may not find a 'Skip lock screen' toggle in this skin's Settings UI (adb command provided)"
  candidate_causes:
    - "config (device): face unlock enrolled + face_unlock_dismisses_keyguard default true -> bypass hides the keyguard notification stack and media (CONFIRMED by live dump)"
    - "config (device): media_controls_lock_screen=0 (currently set; left by test 78) - independent gate, must be reset; not the original cause"
    - "environment (device/test procedure): fingerprint sensor in the power key -> MODE_WAKE_AND_UNLOCK skips the lock screen entirely when woken with an enrolled finger (logged 8 times this morning)"
    - "environment: vendor MtkSystemUI fork hosts the media card in the notification-stack MediaContainerView (location 2 also in SHADE)"
    - "code (app): AudioServiceConfig / channel importance / visibility / session (eliminated: unchanged since e38db8f, works on stock Android 15)"
  and_gate: "no for the original symptom - bypass alone is sufficient (it hides the entire keyguard notification stack for every app). For the re-test, two other conditions must also be cleared or they will reproduce the symptom independently: media_controls_lock_screen must be back to 1/unset, and the phone must be woken without an enrolled finger on the power key"
next_action: return ROOT CAUSE FOUND to the caller; owner confirms with the adb steps below

### Resolution (re-check)

root_cause: "Device configuration, not app code. On the Hammer Iron 6 a face-unlock model is enrolled and 'face unlock skips the lock screen' is on by default (Settings.Secure.face_unlock_dismisses_keyguard unset -> framework config_faceAuthDismissesKeyguard=true), so SystemUI's KeyguardBypassController.bypassEnabled=true. With bypass on, Android 15 SystemUI forces the lock-screen notification stack into its dozed/hidden state (NotificationWakeUpCoordinator 'Override: bypass (keyguard)'; observed live) and keeps media off the keyguard. This MediaTek skin draws the media card inside that notification stack, so on the lock screen there is neither eRadioto's player nor any other notification, for every app. media_controls_lock_screen does not matter while bypass is on, which is why null/1/0 changed nothing. Earlier phones (and stock Android 15) show eRadioto's lock-screen controls because bypass is not active there; the app's notification/session setup has not changed since the walking skeleton."
contributing: "media_controls_lock_screen is currently 0 (left by test 78) and would hide the player even with bypass off; waking the phone with an enrolled finger on the power-key sensor (MODE_WAKE_AND_UNLOCK) skips the lock screen entirely, which can make a re-test look like a failure"
confidence: "high: bypass state and the 'bypass (keyguard)' override observed directly in SystemUI on the device, matching AOSP 15 source; positive control on stock Android 15 with the same APK; negative control (another player) on the Hammer. Not yet observed with bypass turned off on the Hammer"
fix: "(diagnosis only) none in app code"
verification: ""
files_changed: []
