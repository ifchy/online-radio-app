---
phase: 01-playback-engine-walking-skeleton
plan: 14
subsystem: playback-engine, android-build, ci
tags: [audio-focus, ducking, cr-01, minsdk, plat-01, gap-closure]
status: complete
requires:
  - phase: 01-playback-engine-walking-skeleton
    provides: "01-13 focus/duck reducer rows (EngineState.ducked, _focusChanged, _restoreVolumeOnRelease)"
provides:
  - "_focusChanged: gainAfterPause while ducked outside Interrupted ends the duck with exactly SetVolume(1.0) (CR-01)"
  - "minSdk = 26 in android/app/build.gradle.kts, asserted exactly by ci.yml and release.yml badging gates"
  - "Planning contract (01-02, 01-07, SKELETON, research STACK) states minSdk 26 and the G-01-7 status-bar expectation"
affects: [01-15, phase-04-release]
tech-stack:
  added: []
  patterns: ["New behaviour = one reducer row + pure reducer test + fakeAsync handler test (01-09 pattern)"]
key-files:
  created: []
  modified:
    - lib/features/playback/engine/state_machine.dart
    - lib/features/playback/engine/audio_session_port_impl.dart
    - test/features/playback/engine/state_machine_test.dart
    - test/features/playback/engine/radio_audio_handler_test.dart
    - android/app/build.gradle.kts
    - .github/workflows/ci.yml
    - .github/workflows/release.yml
    - docs/RELEASE-SIGNING.md
    - .planning/phases/01-playback-engine-walking-skeleton/01-02-PLAN.md
    - .planning/phases/01-playback-engine-walking-skeleton/01-07-PLAN.md
    - .planning/phases/01-playback-engine-walking-skeleton/SKELETON.md
    - .planning/research/STACK.md
decisions:
  - "[01-14]: gainAfterPause outside Interrupted ends a duck in progress (SetVolume(1.0) only) and is otherwise ignored; CR-01 defence in depth for devices where Android leaves ducking to the app"
  - "[01-14]: minSdk 26 (Android 8.0) in Gradle, CI and release gates (owner decision 2026-11-29); the stack floor stays 24 in plugin descriptions"
  - "[01-14]: The REVIEW CR-01 engine-owned activation refactor (handleAudioSessionActivation: false, RequestFocus, FocusDenied) is not taken; it becomes its own plan only if Android 17 hardening or a device report needs it"
metrics:
  duration: 5 min
  completed: 2026-11-30
  tasks: 3
  files: 12
actuals:
  tokens: 5600
  tasks: 3
  commits: 4
plan_head_before: 348f2406f8c33eb8ff391a301e3a655b05883e0a
---

# Phase 1 Plan 14: Android 8.0+ only, and a navigation prompt never leaves the radio quiet Summary

minSdk raised to 26 in Gradle and both workflow badging gates. A new reducer row now ends a duck when its end arrives as `gainAfterPause` after a reload. Together these close CR-01: a navigation prompt that overlaps a stall, fallback or next/previous no longer leaves the radio at 30 %.

## Tasks

| Task | Name | Commit(s) | Files |
|------|------|-----------|-------|
| 1 (tracer, TDD) | Reproduce CR-01, then end the duck on gainAfterPause | RED `3041a73`, GREEN `616a321` | state_machine.dart, audio_session_port_impl.dart, state_machine_test.dart, radio_audio_handler_test.dart |
| 2 | minSdk 26 in build, CI and release workflow | `43007f7` | android/app/build.gradle.kts, ci.yml, release.yml, docs/RELEASE-SIGNING.md |
| 3 | Planning contract says minSdk 26 and the G-01-7 status-bar expectation | `816efe4` | 01-02-PLAN.md, 01-07-PLAN.md, SKELETON.md, research/STACK.md |

## TDD Gate Compliance (Task 1)

- **RED `3041a73`** (`test(01-14): reproduce CR-01, duck end after a reload is ignored`): 7 new "(CR-01)" tests, **6 failing** on the old reducer.
  - Reducer: 5 failing (4 parametrized active states + the reload sequence; `Expected: [SetVolume(1.0)] Actual: []`). The no-duck test passed, as the plan expected.
  - Handler: 1 failing (`Expected: [0.3, 1.0] Actual: [0.3]`).
- **GREEN `616a321`** (`fix(01-14): end a duck on gainAfterPause after a reload (CR-01)`):
  - `flutter test test/features/playback/engine/state_machine_test.dart --plain-name "CR-01"` gives `+6: All tests passed!`
  - `flutter test test/features/playback/engine/radio_audio_handler_test.dart --plain-name "CR-01"` gives `+1: All tests passed!`
- REFACTOR: none needed.
- Regression checks:
  - `--plain-name "start nothing"` gives `+27: All tests passed!` (PLAY-10 rows unchanged).
  - 'a call during a duck…' and 'pausing while ducked restores…' pass unchanged.
  - `flutter test test/features/playback/engine` gives `+434: All tests passed!`
- The tracer feedback gate (auto mode) re-ran the verify lines end-to-end. All were green, so execution moved on to Task 2.

## Release APK badging (Task 2)

`flutter build apk --release` (debug-signed locally, because there is no android/key.properties; this is expected) built `build/app/outputs/flutter-apk/app-release.apk (50.6MB)`. Then `aapt2 dump badging` (build-tools 36.0.0) printed:

```
package: name='bg.izk.radio' versionCode='1' versionName='1.0.0' platformBuildVersionName='16' platformBuildVersionCode='36' compileSdkVersion='36' compileSdkVersionCodename='16'
minSdkVersion:'26'
targetSdkVersion:'36'
```

Task 2 acceptance:
- Verify line 1 (Gradle, workflows and owner guide carry 26; no `:'24'` left in the workflows) exits 0.
- The release.yml secrets-diff gate exits 0.
- `git show --stat` lists exactly the 4 planned files.

## CR-01 closure evidence

1. **The release APK cannot install below Android 8.0.** `aapt2 dump badging` of the release APK built in Task 2 prints `minSdkVersion:'26'` and `targetSdkVersion:'36'` (full lines above). Package managers refuse it on API 24/25, the only levels where Android routinely hands ducking to the app.
2. **The music() recipe leaves will-pause-when-ducked unset.**
   - `lib/app/bootstrap.dart:46` reads `await session.configure(const AudioSessionConfiguration.music());`.
   - In audio_session 0.2.4 `lib/src/core.dart:547-557`, `AudioSessionConfiguration.music()` sets `avAudioSessionCategory`, `avAudioSessionMode`, `androidAudioAttributes` (music/media) and `androidAudioFocusGainType: gain`. It sets **no** `androidWillPauseWhenDucked`. Only `speech()` (`core.dart:561-571`) sets `androidWillPauseWhenDucked: true`.
   - `AndroidAudioManager.kt:359-361` reads `if (request["willPauseWhenDucked"] != null) { builder.setWillPauseWhenDucked(...) }`, so the focus request keeps the platform default (no pause when ducked).
   - On API 26+ the system therefore ducks the player itself without calling `onAudioFocusChange` (developer.android.com/media/optimize/audio-focus, 01-RESEARCH.md Pattern 1).
3. **No code in lib/ overrides that flag.** `grep -rnE '^[^/]*androidWillPauseWhenDucked' lib/` returns no matches (exit 1). The whole Task 1 grep gate exits 0.
4. **Defence in depth.** `_focusChanged`'s gainAfterPause arm now has three cases:
   - In Interrupted: `_resumeAfterInterruption` (D-11, unchanged).
   - Otherwise, when ducked: `Transition(state.copyWith(ducked: false), const [SetVolume(1.0)])`.
   - Otherwise: `_unchanged`.

   It is covered by the "(CR-01)" tests:
   - The reducer sequence: playing, then duckBegin, then PlayerFailed (Reconnecting, zero backoff), then TimerFired(backoff) (Connecting, fresh Resolve, still ducked), then gainAfterPause gives `[SetVolume(1.0)]`, ducked false, no Load/Resolve.
   - The handler test: volumes `[0.3, 1.0]`, status Playing, `player.loads` length 2, no extra stop, `session.releaseCalls` 0.

## Verification

- `flutter analyze`: No issues found.
- `dart analyze`: No issues found.
- `flutter test` (full suite): `+606: All tests passed!`
- Task 3:
  - `frontmatter.validate --schema plan` is valid for 01-02-PLAN.md and 01-07-PLAN.md.
  - The Task 3 grep gate exits 0.
  - `minSdk 24` remains in 01-02-PLAN.md only in body lines 246 and 253 (frontmatter ends at line 71), which are the historical record.

## Deviations from Plan

None. The plan was executed exactly as written. The only extra was cosmetic: the RELEASE-SIGNING.md section 7 comment was rewrapped across two lines.

## Pending human checks (end-of-phase UAT)

- An API 26 (Android 8.0) emulator: `flutter run --release`, tap БГ Радио; the app installs, launches and plays. This replaces UAT test 17, "Android 7.0 install".
- After the PR is open: the CI job release-apk-checks is green and its log shows `minSdkVersion:'26'` / `targetSdkVersion:'36'`.

## Follow-ups for the owner

- **Regenerate .claude/CLAUDE.md's stack section** from .planning/research/STACK.md. It still says "min 24" in the verdict and SDK tables. This plan deliberately did not edit CLAUDE.md.

## Known Stubs

None.

## Self-Check: PASSED

- All 12 modified files exist.
- Commits 3041a73, 616a321, 43007f7 and 816efe4 are present in `git log`.
