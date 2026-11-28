---
status: diagnosed
trigger: "G-01-7 status-bar-icon-missing: While eRadioto plays, no icon appears in the Android status bar at all (not even a white square), on a Hammer Iron 6 with Android 15, release build."
created: 2026-11-28T23:20:00Z
updated: 2026-11-28T23:58:00Z
goal: find_root_cause_only
---

## Current Focus

bug_class: bohrbug (deterministic; reproduces on first try on a stock Android 15 emulator)
hypothesis: CONFIRMED - not an app defect. Stock Android SystemUI (media controls in Quick Settings, Android 11+; verified on Android 15) filters every MediaStyle+MediaSession notification out of the notification list (filter=MediaCoordinator) and renders it as the QS media player; status-bar notification icons come only from the filtered list, so no media app gets a status-bar icon. ic_stat_radio is shown as the brand icon on the media player card.
test: done - repro on stock emulator, permission counterfactual, importance counterfactual, cross-app control (Chrome)
expecting: n/a
next_action: return ROOT CAUSE FOUND (diagnose-only); recommend re-scoping UAT test 7 / 01-07 D6 rather than a code fix

reasoning_checkpoint:
  hypothesis: "The status bar shows no eRadioto icon because Android 11+ SystemUI removes media-session notifications from the notification list (MediaCoordinator filter) and shows them as the QS media player; the status bar only draws icons for notifications left in the list."
  confirming_evidence:
    - "Stock Android 15 emulator, release build: NotificationRecord posted with icon 0x7f07006c (ic_stat_radio), mHidden=false, yet SystemUI NotifCollection marks it filter=MediaCoordinator and the status bar shows only the 2 non-media notifications' icons"
    - "Same filter + no status-bar icon with POST_NOTIFICATIONS granted, with channel importance DEFAULT (3), and for Chrome's own media notification"
    - "Shade screenshot: ic_stat_radio renders as a white radio glyph on the QS media player card"
  falsification_test: "An Android 11+ stock device where another media app (or eRadioto) shows its icon in the status bar while playing would refute 'platform-wide'; on Android 10 or lower the icon SHOULD appear in the status bar - if it does not there, an app-side issue remains."
  fix_rationale: "No code fix: no notification setting reachable by the app (importance, permission, icon) changes the filter. The correct action is to correct the UAT/D6 expectation to 'ic_stat_radio is a white radio (not a square) on the media player card' and keep the status-bar check only for Android <= 10."
  blind_spots: "Not reproduced on the Hammer itself or on an Android <= 10 / 11-12 image (only API 35 available locally); OEM skins (Samsung One UI, Xiaomi HyperOS) may list media notifications and show status-bar icons differently; AOSP MediaCoordinator source not read - behaviour inferred from SystemUI dumps across two apps and three app-side variants."
  candidate_causes:
    - "code: ic_stat_radio stripped by shrinking / invalid vector (eliminated - present and intact in the APK, renders on the media card)"
    - "config: POST_NOTIFICATIONS never declared, notifications permission-denied (eliminated by granted-permission variant)"
    - "config: audio_service hardcodes channel IMPORTANCE_LOW -> silent icon hidden (eliminated by DEFAULT-importance variant and Chrome control)"
    - "environment: Hammer OEM skin hides media/silent status-bar icons (not required - stock Android 15 behaves identically)"
    - "environment: stock SystemUI media-controls filter (CONFIRMED)"
  and_gate: "no - the MediaCoordinator filter alone removes the icon regardless of permission or importance; no second condition is needed (each other branch was toggled independently with no change)."
known_pattern_candidate: none (knowledge-base.md absent; MemPalace not queried - no KB corpus exists yet)

## Symptoms
<!-- prefilled by orchestrator, IMMUTABLE -->

expected: While playing, the status bar shows the white eRadioto radio icon (ic_stat_radio) in a release build (01-07 D6).
actual: "language and lagest font size are ok, havent tested the talkback and there is no status bar icon at all"
errors: None reported
reproduction: Test 7 in UAT (signed release build v0.1.0-rc.4), Hammer Iron 6, Android 15
started: Discovered during UAT 2026-11-28
related: G-01-3 on the same device - no lock-screen media controls for this app OR another music player (that other player shows them on a Motorola Edge 60)

## Eliminated
<!-- APPEND only -->

- hypothesis: ic_stat_radio is stripped or replaced by a placeholder by release resource shrinking (getIdentifier -> 0 or empty drawable)
  evidence: release APK resource table has drawable/ic_stat_radio (0x7f07006c) with the full vector content (aapt2 xmltree); also, a 0 small-icon id would make notify/startForeground throw, yet the owner sees and uses the notification
  timestamp: 2026-11-28T23:31:00Z

- hypothesis: the status-bar icon is hidden because POST_NOTIFICATIONS is never declared/granted (media notification posted only via the exemption)
  evidence: variant build with POST_NOTIFICATIONS declared and granted shows the same filter=MediaCoordinator and no status-bar icon on the same emulator
  timestamp: 2026-11-28T23:46:00Z

- hypothesis: the system setting "hide silent notifications in status bar" hides the IMPORTANCE_LOW notification
  evidence: emulator dumpsys notification hideSilentStatusBar=false, yet no icon; SystemUI log shows the entry is removed by MediaCoordinator (a media filter), not by a silent-icon filter; the other two notifications in the status bar are not media
  timestamp: 2026-11-28T23:46:00Z

- hypothesis: the vector drawable is invalid as a small icon (fails to inflate, so SystemUI drops the icon)
  evidence: SystemUI's media carousel loaded appIcon=Icon(RESOURCE id=0x7f07006c) for the player card with no icon error in the dump; the xmltree shows a well-formed single-path vector; the entry is removed upstream by a list filter, before any status-bar icon would be rendered; the shade screenshot shows the glyph rendering correctly on the media card
  timestamp: 2026-11-28T23:46:00Z

- hypothesis: audio_service's hardcoded IMPORTANCE_LOW channel (AudioService.java:691) makes SystemUI treat the notification as silent and hide its status-bar icon
  evidence: variant with the channel pre-created at IMPORTANCE_DEFAULT (record importance=3) is still filtered by MediaCoordinator with no status-bar icon; Chrome's own media channel is also importance 2 and is filtered identically
  timestamp: 2026-11-28T23:55:00Z

- hypothesis: Hammer Iron 6 OEM skin specifically hides media/silent status-bar icons (OEM-only behaviour)
  evidence: not needed to explain the symptom - identical result on stock Google Android 15 emulator for eRadioto AND Chrome. (An OEM skin may additionally hide icons, but stock AOSP behaviour alone fully accounts for it.)
  timestamp: 2026-11-28T23:55:00Z

## Evidence
<!-- APPEND only -->

- timestamp: 2026-11-28T23:20:00Z
  checked: .planning/debug/ for knowledge-base.md
  found: directory empty; no knowledge base; Phase 0 has no prior pattern to test
  implication: proceed with open investigation

- timestamp: 2026-11-28T23:24:00Z
  checked: lib/app/bootstrap.dart:81-95 AudioServiceConfig
  found: androidNotificationIcon 'drawable/ic_stat_radio' (line 88), channel id 'bg.izk.radio.playback', name from EngineStrings, ongoing false, stopForegroundOnPause true. No notificationColor, no channel description/importance knob (audio_service exposes none).
  implication: icon name matches the file res/drawable/ic_stat_radio.xml; config format 'type/name' matches audio_service getResourceId split.

- timestamp: 2026-11-28T23:24:00Z
  checked: android/app/src/main/res/drawable/ic_stat_radio.xml, res/raw/keep.xml
  found: 24dp vector, viewport 960, single path fill #FFFFFFFF (Material Symbols radio). keep.xml tools:keep="@drawable/audio_service_*,@drawable/ic_stat_radio".
  implication: source resource exists and is listed for keep; must confirm it survives in the release APK.

- timestamp: 2026-11-28T23:25:00Z
  checked: ~/.pub-cache/hosted/pub.dev/audio_service-0.18.19/android/src/main/java/com/ryanheise/audioservice/AudioService.java
  found: getResourceId (415-419) = getResources().getIdentifier(name, type, pkg). getNotificationBuilder (661-678) calls setSmallIcon(getResourceId(config.androidNotificationIcon)) on every build. createChannel (687-697) creates the channel ONLY if absent, with hardcoded NotificationManager.IMPORTANCE_LOW (line 691); no API to change it. builder: VISIBILITY_PUBLIC, setShowWhen(false), MediaStyle with session token.
  implication: (a) if the icon were stripped, getIdentifier returns 0 and setSmallIcon(0) makes notify/startForeground throw "no valid small icon" -> no notification at all. The owner SEES the notification and uses its controls (UAT test 3), so the posted notification has a valid small-icon id. (b) channel importance is LOW (silent) and cannot be raised from Dart.

- timestamp: 2026-11-28T23:26:00Z
  checked: android/app/src/main/AndroidManifest.xml:9-10, android/app/build.gradle.kts
  found: POST_NOTIFICATIONS is intentionally NOT declared ("media-session notifications are exempt"). targetSdk 36, minSdk 24. Release uses default Flutter resource shrinking.
  implication: on Android 13+ a target-33+ app that never requests POST_NOTIFICATIONS has notifications denied; the media notification only appears through the media-session exemption. Whether SystemUI then shows a status-bar icon for it is an open question (second branch, config category).

- timestamp: 2026-11-28T23:31:00Z
  checked: local `flutter build apk --release` at HEAD (git diff v0.1.0-rc.4..HEAD touches only .planning/, so code == rc.4; CI release.yml line 99 runs the same command). aapt2 dump resources / xmltree / badging (build-tools 36.0.0).
  found: resource 0x7f07006d-adjacent `0x7f07006c drawable/ic_stat_radio -> res/kP.xml type=XML`, 1236 bytes; xmltree shows the full <vector 24dp, viewport 960> with the fillColor #ffffffff path (not a shrinker placeholder). audio_service_pause/play_arrow/stop PNGs also present. Merged manifest permissions: INTERNET, WAKE_LOCK, FOREGROUND_SERVICE, FOREGROUND_SERVICE_MEDIA_PLAYBACK, ACCESS_NETWORK_STATE, DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION; NO POST_NOTIFICATIONS. targetSdk 36.
  implication: ic_stat_radio reaches the release build intact; keep.xml works. Merged manifest confirms POST_NOTIFICATIONS is never declared by any dependency either.

- timestamp: 2026-11-28T23:36:00Z
  checked: DIFFERENTIAL on stock Google Android 15 emulator (AVD Medium_Phone_API_35, google/sdk_gphone64_arm64 AE3A.240806.036, run -read-only), local release APK installed, БГ Радио tapped
  found: media session PLAYING; NotificationRecord pkg=bg.izk.radio id=1124 importance=2 (LOW, mImportanceExplanation=app, requestedImportance=3, naturalImportance=2), channel bg.izk.radio.playback, flags NO_CLEAR|FOREGROUND_SERVICE, MediaStyle with android.mediaSession token, icon=Icon(RESOURCE id=0x7f07006c) (= ic_stat_radio), mHidden=false. System setting hideSilentStatusBar=false. Screenshot: mini-player shows БГ Радио playing, status bar shows time + system icons ONLY - no radio icon.
  implication (superseded in part by the next entries): the symptom REPRODUCES on stock Android 15 with default settings, so it is not (only) a Hammer/OEM skin behaviour. The icon resource is correctly attached to the notification, so the suppression happens in SystemUI's status-bar icon filtering. Candidates: (a) notification permission never granted (POST_NOTIFICATIONS not declared) -> exempt media notification is shown but its status-bar icon is not; (b) stock SystemUI never shows status-bar icons for media-session notifications on Android 13+ (they move to the QS media carousel); (c) LOW importance treated as silent.

- timestamp: 2026-11-28T23:40:00Z
  checked: emulator `cmd appops get bg.izk.radio`, `dumpsys package bg.izk.radio`, `dumpsys notification` AppSettings
  found: POST_NOTIFICATION appop = ignore (denied); POST_NOTIFICATIONS absent from requested permissions; channel bg.izk.radio.playback mImportance=2 mUserLockedFields=0 (not user-modified).
  implication: during the repro the app's notifications are permission-denied; the media notification is posted only via the media-session exemption. Channel importance is untouched by the user.

- timestamp: 2026-11-28T23:41:00Z
  checked: `dumpsys activity service com.android.systemui` (NotifCollection, ShadeListBuilder log, MediaCarousel, NotificationIconContainer)
  found: NotifCollection has 3 notifications; ONLY `0|bg.izk.radio|1124` carries `filter=MediaCoordinator`; ShadeListBuilder log "(Build 17) MODIFIED (DETACHED) {0|bg.izk.radio|1124} / Filter changed: null -> MediaCoordinator", build complete with 2 top-level entries (android NoScreenLockIssue + gms token) - these are exactly the two icons in the status bar (warning triangle, shield). The same notification is rendered as a QS/shade media-carousel player: MediaData(app=eRadioto, appIcon=Icon(RESOURCE id=0x7f07006c), song=БГ Радио, isPlaying=true, active=true). HighPriority/PEEK logs: "PEEK suppressed: importance < HIGH" (heads-up correctly suppressed).
  implication: stock Android 15 SystemUI removes the media-session notification from the notification list and shows it as the media player instead; the status-bar notification icons are derived from the filtered list, so a media notification gets NO status-bar icon. ic_stat_radio IS used - as the app icon on the media player card. Remaining question: is the filter independent of the denied permission (expected yes: MediaCoordinator keys on Notification.isMediaNotification() only).

- timestamp: 2026-11-28T23:46:00Z
  checked: COUNTERFACTUAL (single variable) - scratchpad copy of HEAD via `git archive` with ONLY `<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>` added (diff = 1 line; repo untouched), flutter build apk --release, fresh install, `pm grant ... POST_NOTIFICATIONS` (dumpsys: granted=true), play БГ Радио
  found: media session PLAYING, NotificationRecord importance=2 same as before; SystemUI NotifCollection entry still `filter=MediaCoordinator`, ShadeListBuilder "(Build 31) Filter changed: null -> MediaCoordinator"; screenshot: status bar shows only the other notifications' icons, no radio icon.
  implication: granting the notification permission changes nothing. The missing status-bar icon is caused solely by SystemUI's media filter, not by the permission design (APP-07 "do not add POST_NOTIFICATIONS" stays valid).

- timestamp: 2026-11-28T23:50:00Z
  checked: CROSS-APP control on the same emulator - Google Chrome (POST_NOTIFICATIONS granted via pm grant) playing https://cdn.btv.bg/radio/njoy.mp3
  found: Chrome media session PLAYING; NotificationRecord pkg=com.android.chrome channel=media importance=2, MediaStyle, its own small icon; SystemUI NotifCollection: `[3] 0|com.android.chrome|... filter=MediaCoordinator` alongside `[2] 0|bg.izk.radio|... filter=MediaCoordinator`; screenshot: status bar shows only non-media notification icons, no Chrome icon.
  implication: a first-party Google media app gets exactly the same treatment. On stock Android 13+ no app's media-session notification has a status-bar icon; this is platform behaviour, not an eRadioto/audio_service defect. Google's own media channel also uses IMPORTANCE_LOW, so audio_service's LOW choice is the industry norm.

- timestamp: 2026-11-28T23:53:00Z
  checked: where ic_stat_radio renders on stock Android 15 - pulled down the shade while eRadioto played (screenshot)
  found: the QS media player card shows the white ic_stat_radio radio glyph at its top-left (app/brand icon), title БГ Радио, Pause button, Stop custom action (a square glyph by design), output chip "This phone".
  implication: the icon is correct and visible where Android 11+ shows media apps. The D6 property "white radio, not a square" can be checked on the media card on Android 11+, and in the status bar only on Android 10 and lower.

- timestamp: 2026-11-28T23:55:00Z
  checked: COUNTERFACTUAL for the channel-importance trade-off - scratchpad variant whose MainActivity.configureFlutterEngine pre-creates channel bg.izk.radio.playback at IMPORTANCE_DEFAULT (sound null) before audio_service runs (audio_service only creates the channel if absent); POST_NOTIFICATIONS declared + granted; fresh install, play БГ Радио
  found: channel mImportance=3; NotificationRecord importance=3; SystemUI still `0|bg.izk.radio|1124 filter=MediaCoordinator`; screenshot: status bar shows only non-media icons, no radio icon.
  implication: raising importance does NOT bring the status-bar icon back on Android 13+; it would only add heads-up/sound risk on OEM skins and older Android. No fix lever exists in the app for stock Android 13+.

- timestamp: 2026-11-28T23:56:00Z
  checked: web search on the Android 11 media-controls change (androidpolice / 9to5google / Android developers media-controls guidance)
  found: since Android 11, MediaStyle notifications with a MediaSession token render as the Quick Settings media player instead of a notification in the stack; setSmallIcon() supplies the brand icon on that player.
  implication: matches the observed MediaCoordinator filter; the status-bar-icon expectation in 01-07 D6 / UAT test 7 is a pre-Android-11 expectation.

- timestamp: 2026-11-28T23:57:00Z
  checked: cleanup
  found: emulator killed (ran -read-only, so AVD state not persisted); scratchpad copy holds both experimental variants; repo `git status` shows only ?? .planning/debug/; local release output is under gitignored build/.
  implication: no source modified, nothing staged or committed.

## Resolution
<!-- OVERWRITE as understanding evolves -->

root_cause: Not an app-code defect. Since Android 11 (verified on stock Google Android 15, API 35), SystemUI moves every MediaStyle notification that carries a MediaSession token out of the notification list and into the Quick Settings media player (SystemUI log "Filter changed: null -> MediaCoordinator"). Status-bar notification icons are drawn only for notifications that stay in the list, so no media app (eRadioto or Chrome) gets a status-bar icon. ic_stat_radio reaches the release build intact, is attached to the notification (icon id 0x7f07006c), and renders as the white radio brand icon on the media player card. The UAT test 7 / 01-07 D6 expectation ("the status bar shows a white radio") is a pre-Android-11 expectation.
fix: none in code (diagnose-only). Re-scope the D6/UAT-7 truth: on Android 11+ check that the media player card in the shade shows the white radio (not a square); check the status-bar icon only on Android <= 10 (e.g. the API 24 emulator from UAT test 17).
verification: diagnosis verified by stock-emulator repro + 3 counterfactuals (permission granted, importance DEFAULT, Chrome control), all with filter=MediaCoordinator and no status-bar icon
files_changed: []
specialist_hint: general (Android platform / SystemUI behaviour)
