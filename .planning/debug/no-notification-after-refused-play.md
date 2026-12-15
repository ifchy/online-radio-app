---
status: diagnosed
trigger: "UAT test 76: after Play pressed during a call from Stop (focus refused, Paused), no media notification exists, so step (2) cannot be executed from the notification; mini-player works"
created: 2026-12-14T00:00:00Z
updated: 2026-12-14T01:00:00Z
goal: find_root_cause_only
symptoms_prefilled: true
gap_id: G-01-76
---

## Current Focus

hypothesis: CONFIRMED (from source; not yet observed on the device). eRadioto does post its MediaStyle notification for the refused start. Android's SystemUI media pipeline gives the new player the `active=false` of the media-resumption card that the earlier Stop left behind. It flips a player to active only after the session reaches STATE_PLAYING, and the refused start goes STATE_CONNECTING -> STATE_PAUSED and never plays. So the card stays inactive, and inactive players are hidden in the collapsed shade (QQS) and on the lock screen.
test: done (AOSP android15-release source + audio_service 0.18.19 source + app code trace)
expecting: n/a
next_action: return ROOT CAUSE FOUND to the orchestrator; optional owner device check below confirms it

bug_class: Bohrbug (deterministic: SystemUI does not count STATE_CONNECTING as playing, so there is no race)

reasoning_checkpoint:
  hypothesis: "The card is missing from the collapsed shade because SystemUI's MediaDataManager migrates the resume entry left by Stop (keyed by package, active=false) to the new notification's key and copies its active=false (LegacyMediaDataManagerImpl.kt:409-414, 928; MediaDataProcessor.kt:340, 874). MediaTimeoutListener sets active=true only when isPlayingState(state) is true, i.e. STATE_PLAYING (NotificationMediaManager.java:69-78, 240-243; MediaTimeoutListener processState). The refused start publishes only STATE_CONNECTING (audio_service maps loading to CONNECTING) and then STATE_PAUSED. Inactive media is hidden by the QQS host (QuickQSPanelController.java:81 showsOnlyActiveMedia=true) and the keyguard host (KeyguardMediaController.kt:87). Only the fully expanded QS (QSPanelController.java:130, false) shows it."
  confirming_evidence:
    - "radio_audio_handler.dart _apply/_publishStatus publish Connecting (loading, playing:true) before RequestFocus. A refusal reduces through _focusDenied -> _pause to Paused (ready, playing:false). There is no Playing in between."
    - "audio_service AudioService.java:559-563, 705-728: playing:true -> enterPlayingState -> startForeground(NOTIFICATION_ID, MediaStyle with session token). Then playing:false -> stopForeground(STOP_FOREGROUND_DETACH), and the notification stays. getPlaybackState: loading -> STATE_CONNECTING; ready && !playing -> STATE_PAUSED."
    - "AOSP android15-release LegacyMediaDataManagerImpl.kt:409-414 (Resume -> active conversion moves oldData), :928 `val active = mediaEntries[key]?.active ?: true`, and convertToResumePlayer (:1513-1545) sets active=false on Stop. The refactored MediaDataProcessor.kt:340/:874 is identical."
    - "NotificationMediaManager.isPlayingState excludes STATE_CONNECTING, STATE_BUFFERING and STATE_PAUSED, so the 10-50 ms of CONNECTING can never activate the player."
    - "UAT test 9 (this phone): a resumption card exists after Stop, and 'usually no leftover card after Stop'. The inactive resume card is likewise invisible in the collapsed shade, which matches the same active-only rule."
    - "Differential: test 3 (pause after real playback keeps the card) is consistent with the rule. That session reached STATE_PLAYING, so active=true holds for PAUSED_MEDIA_TIMEOUT (10 min)."
  falsification_test: "On the phone, repeat step (1), then expand Quick Settings fully (second swipe). Hypothesis predicts an eRadioto card 'БГ Радио / На пауза' with Play there but not in the first pull-down. Differential: after Stop, dismiss the eRadioto card in expanded QS (or turn off media resumption), then do step (1). The prediction is that the paused card DOES appear in the collapsed shade (new entry = LOADING, active=true). If expanded QS shows nothing AND `adb shell dumpsys notification --noredact` has no bg.izk.radio notification, the hypothesis is wrong: the notification was never posted (e.g. a startForeground failure), so read logcat."
  fix_rationale: "No app code change is warranted. The card's visibility is a SystemUI policy keyed to 'has this session played since its resume card was created'. The only app-side lever is to report STATE_PLAYING during the call, which contradicts the owner's 'Stay paused' decision (CR-02) and Android semantics. The defect is in the test expectation (G-01-76 truth), not the code."
  blind_spots: "Not observed on the Hammer Iron 6 (no device access). Its SystemUI is a vendor build that may differ from AOSP, although G-01-3 found it uses the AOSP UMO carousel. It is not confirmed that a resume entry existed at test time (test 9 says it usually does). It is not confirmed that the owner looked only at the first pull-down."
  candidate_causes:
    - "code (app engine): Paused-after-refusal never publishes a notification-creating state. ELIMINATED: Connecting with playing:true is published first."
    - "code (plugin audio_service): a quick playing->paused cancels or skips the notification. ELIMINATED: STOP_FOREGROUND_DETACH plus updateNotification; it is cancelled only on idle."
    - "environment (Android 12+ FGS start restriction): startForeground throws during a call. UNLIKELY: the start comes from a visible activity (exempt); the falsification test covers it."
    - "environment (platform SystemUI policy): a never-played session inherits inactive state from the resume card and is hidden in QQS and keyguard. CONFIRMED in AOSP source."
  and_gate: "yes. Two conditions must both hold: (a) a SystemUI media-resumption entry for bg.izk.radio exists (created by the test's 'Stop eRadioto' step, with resumption on, as on this phone per UAT 9); AND (b) the session never reaches STATE_PLAYING (the CR-02 'Stay paused' path: CONNECTING -> PAUSED). Without (a) the new entry is LOADING with active=true and the card shows; without (b) the PLAYING state flips active=true."

## Symptoms

expected: (UAT test 76, release build, Hammer Iron 6, Android 15) (1) Stop eRadioto, start a phone call, tap БГ Радио in the app: no radio audio during the call, 'На пауза' in the mini-player AND notification, nothing starts later. (2) Hang up and press Play in the mini-player or notification: plays within ~3 s. (3) While playing, take a second call, hang up: resumes by itself.
actual: "it is a pass on (1) and (3), but (2) cannot be executed 100% as there is no notificaion, but using the mini player works as expected"
errors: None reported
reproduction: Test 76 in UAT
started: Discovered during UAT re-test round 2026-12-14, after gap plan 01-16 (engine-owned audio focus, owner decision "Stay paused").

## Eliminated

- hypothesis: The engine's refused-start path never publishes a state that makes audio_service create the notification (Idle -> Paused directly, playing never true).
  evidence: state_machine.dart _start (911-955) returns Connecting and the RequestFocus command. radio_audio_handler.dart _apply (406-427) publishes the media item and then PlaybackState(loading, playing:true) BEFORE any command runs. FocusDenied -> _pause gives Paused afterwards. audio_service receives playing:true.
  timestamp: 2026-12-14T00:20:00Z

- hypothesis: audio_service 0.18.19 removes or skips the notification when playing flips true -> false within milliseconds, or when the previous state was idle after Stop.
  evidence: AudioService.java setState (503-567). playing:true calls enterPlayingState, which calls startForeground(NOTIFICATION_ID, buildNotification()) at once and sets notificationCreated=true. playing:false calls exitPlayingState, which calls ServiceCompat.stopForeground(STOP_FOREGROUND_DETACH), and the notification is retained. The changed controls then call updateNotification -> notify(). The notification is cancelled only in deactivateMediaSession (stop on idle / onDestroy). The service stays bound by the plugin's MediaBrowserCompat while the activity lives, so stopSelf() after Stop does not destroy it and AudioService.instance stays non-null. This is the same Java path as a normal pause, which keeps the card visible on this phone (UAT 3).
  timestamp: 2026-12-14T00:25:00Z

- hypothesis: Android 12+ foreground-service start restrictions forbid the FGS during a call, so there is never a notification.
  evidence: The start is triggered by a tap in the visible app activity, which is a standard FGS-start exemption. audio_service starts the FGS on playing:true (Connecting), not on Paused. No mediaPlayback-specific runtime prerequisite exists on Android 15. Not fully excluded without device logs; the falsification test (dumpsys notification) covers it.
  timestamp: 2026-12-14T00:30:00Z

## Evidence

- timestamp: 2026-12-14T00:10:00Z
  checked: Knowledge base (.planning/debug/knowledge-base.md) and existing debug sessions
  found: No knowledge-base.md exists. Related sessions: lock-screen-media-controls-missing.md (G-01-3), status-bar-icon-missing.md (G-01-7). G-01-7 established that on Android 11+ the "notification" of a media app IS the SystemUI media card (MediaStyle + session token is filtered out of the notification list).
  implication: For the owner, "no notification" = no SystemUI media card in the shade. Card visibility follows SystemUI MediaDataManager rules, not only whether audio_service posted a notification.

- timestamp: 2026-12-14T00:12:00Z
  checked: state_machine.dart _start (911-955), _focusDenied (1029-1030), _pause (1058-1071); radio_audio_handler.dart _apply/_publishStatus (406-427, 657-667), RequestFocus arm (481-501)
  found: A Play from Idle (after Stop) during a call reduces to Connecting with commands [CancelAllTimers, StopTransport, ClearNowPlaying, RequestFocus(g)]. _apply publishes mediaItem("БГ Радио","Свързване…") then PlaybackState(loading, playing:true, [pause,stop]) BEFORE the commands run. RequestFocus awaits activate() -> false (call holds focus) -> FocusDenied queued, release() called. FocusDenied -> _pause -> Paused: mediaItem("БГ Радио","На пауза") then PlaybackState(ready, playing:false, [play,stop]). Total time with playing:true = one or two platform-channel round trips (~10-50 ms).
  implication: The session is CONNECTING for tens of ms and then PAUSED. It never reaches STATE_PLAYING/BUFFERING.

- timestamp: 2026-12-14T00:15:00Z
  checked: audio_service 0.18.19 Dart (_observePlaybackState 1126-1140, _observeMediaItem 1029-1095) and Android AudioService.java (setState 503-567, enterPlayingState 705-713, exitPlayingState/exitForegroundState 715-724, stop 355-358, deactivateMediaSession 746-752), AudioServicePlugin.java setState (867-931)
  found: Every PlaybackState is forwarded in order (await for, no distinct/throttle). Java setState: !wasPlaying && playing -> enterPlayingState() = startForegroundService + mediaSession.setActive(true) + startForeground(NOTIFICATION_ID, buildNotification()), notificationCreated = true. wasPlaying && !playing -> exitPlayingState() -> (androidStopForegroundOnPause true in bootstrap.dart:92) stopForeground(STOP_FOREGROUND_DETACH): notification stays as a detached, non-FGS notification; then controls changed -> updateNotification() -> notify(). Stop (processingState idle) -> stop() -> mediaSession.setActive(false) + cancel(NOTIFICATION_ID) + stopSelf(); notificationCreated is NOT reset. getPlaybackState(): loading -> STATE_CONNECTING, ready && !playing -> STATE_PAUSED.
  implication: On the app/plugin side the Paused-after-refusal path does post a MediaStyle notification with a session token (via the brief FGS start) and keeps it after the pause. This is the same Java path as a normal pause after playing, which test 3 shows keeps the card visible on this phone. The plugin does not skip the notification. The difference must be in how SystemUI treats a session that never reached a playing state.

- timestamp: 2026-12-14T00:35:00Z
  checked: AOSP android15-release SystemUI LegacyMediaDataManagerImpl.kt (onNotificationAdded 394-419, findExistingEntry 484-493, setInactive 566-592, loadMediaDataInBg 900-960, onNotificationRemoved 1435-1448, convertToResumePlayer 1513-1560, LOADING 115-134)
  found: On Stop the notification is removed and convertToResumePlayer re-keys the entry under the package name with active=false, resumption=true. When the app posts a new media notification, findExistingEntry returns the package key, and "Resume -> active conversion; move to new key" moves that same oldData to the new key. loadMediaDataInBg then builds the MediaData with `val active = mediaEntries[key]?.active ?: true`, i.e. false. A brand-new entry (no resume card) starts from LOADING with active = true. setInactive's KDoc: "make the player not active anymore, hiding it from QQS and Keyguard". The refactored MediaDataProcessor.kt (the other Android 15 pipeline) has the same code at :340 and :874.
  implication: After Stop, the refused start's card is born inactive. It becomes active only if something calls setInactive(key, timedOut=false).

- timestamp: 2026-12-14T00:40:00Z
  checked: AOSP android15-release MediaTimeoutListener.kt (onMediaDataLoaded migration, PlaybackStateListener.processState) and NotificationMediaManager.java:69-78, 240-243
  found: Only processState with isPlaying()==true calls timeoutCallback(key, false) -> setInactive(key, false) -> active=true. isPlayingState(state) = !PAUSED_MEDIA_STATES(NONE, STOPPED, PAUSED, ERROR) && !CONNECTING_MEDIA_STATES(CONNECTING, BUFFERING), so effectively STATE_PLAYING only. A non-playing state just schedules PAUSED_MEDIA_TIMEOUT (10 min).
  implication: The refused start (STATE_CONNECTING then STATE_PAUSED) can never activate the card, whatever the timing. This is deterministic. Pressing Play later from the mini-player reaches STATE_PLAYING, which activates the card, consistent with "using the mini player works".

- timestamp: 2026-12-14T00:45:00Z
  checked: AOSP android15-release QuickQSPanelController.java:81, QSPanelController.java:130, KeyguardMediaController.kt:87, MediaHost.kt:205-212, LegacyMediaDataFilterImpl.kt:318-338
  found: The QQS host (collapsed shade, first pull-down) and the keyguard host set showsOnlyActiveMedia = true, so they are visible only if hasActiveMediaOrRecommendation() (any entry with active=true). The expanded QS host sets showsOnlyActiveMedia = false (hasAnyMedia: inactive players included).
  implication: The inactive paused card is not drawn in the collapsed shade or on the lock screen. At most it appears in the fully expanded Quick Settings.

- timestamp: 2026-12-14T00:50:00Z
  checked: 01-UAT.md tests 3 and 9; lock-screen-media-controls-missing.md (G-01-3) notes
  found: Test 9 (same phone): after Stop a resumption card exists ("the Android media card's Play restarts the last station"), and "Usually no leftover card after Stop; sometimes the card stays". G-01-3 found that this phone uses the AOSP UMO carousel (useQsMediaPlayer), with resumption enabled. Test 3: a pause after real playback keeps the card, and its Play works.
  implication: Condition (a) of the AND-gate (a resume entry exists after Stop) holds on this phone. "No leftover card after Stop" in the shade is the same active-only rule hiding the inactive resume card. The differential between test 3 (visible) and test 76 (not visible) is exactly whether the session reached STATE_PLAYING.

## Resolution

root_cause: "Not an app defect. Android SystemUI (AOSP Android 13-15 media-controls pipeline) policy applies, triggered by two conditions together. (a) 'Stop eRadioto' leaves a media-resumption entry for bg.izk.radio with active=false. When the refused start posts its notification (audio_service does post it: Connecting with playing:true runs startForeground, and Paused detaches it with STOP_FOREGROUND_DETACH), SystemUI migrates that resume entry to the new key and the player inherits active=false (LegacyMediaDataManagerImpl.kt:409-414, 928; MediaDataProcessor.kt:340, 874). (b) The CR-02 'Stay paused' start publishes only STATE_CONNECTING then STATE_PAUSED. SystemUI re-activates a player only on STATE_PLAYING (MediaTimeoutListener + NotificationMediaManager.isPlayingState excludes CONNECTING/BUFFERING/PAUSED), so the card stays inactive. Inactive players are hidden from the collapsed shade (QQS, showsOnlyActiveMedia=true) and the lock screen, and are shown only in fully expanded Quick Settings."
defect_or_expected: "Expected platform behaviour; the defect is in the test expectation. The G-01-76 truth ('the notification shows the station with На пауза') assumes a collapsed-shade card that Android never draws for a session that has not played since its resumption card was created. The functional goal holds: nothing plays during the call, and Play after hang-up works from the mini-player (and, by the same source, from the expanded-QS card and a headset/Bluetooth PLAY)."
fix: "(diagnose-only) No code change recommended. Correct the G-01-76 truth and the UAT 76 step (2) wording. Optionally the owner runs a 1-minute device confirmation: expand QS fully, and/or the dismiss-resume-card differential, and/or dumpsys."
verification: "Source-level only (AOSP android15-release, audio_service 0.18.19, app code). Device confirmation pending (see falsification_test)."
files_changed: []
