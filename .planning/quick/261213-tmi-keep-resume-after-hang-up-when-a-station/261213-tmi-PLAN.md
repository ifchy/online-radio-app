---
phase: quick-261213-tmi
plan: 01
type: execute
wave: 1
depends_on: []
files_modified:
  - lib/features/playback/engine/state_machine.dart
  - test/features/playback/engine/state_machine_test.dart
  - test/features/playback/engine/radio_audio_handler_test.dart
  - .planning/STATE.md
  - .planning/phases/01-playback-engine-walking-skeleton/01-VERIFICATION.md
autonomous: true
requirements: [PLAY-05, PLAY-03, PLAY-10]

estimate:
  tokens: 60000
  raw_tokens: 60000
  tasks: 2
  confidence: low

must_haves:
  truths:
    - "A station picked while the radio waits out a phone call (Interrupted) leaves the radio Interrupted on the NEW station. A pick is a tap in the app or car (playFromMediaId) or next/previous from a headset, Bluetooth or the car. The pick bumps the generation and takes the new station, context and clamped startStreamIndex. It clears lastWorkingStreamIndex and emits exactly [CancelAllTimers, ClearNowPlaying, StopTransport]. It issues no Resolve, Load, RequestFocus or ReleaseFocus. focusHeld stays true and playing stays true, so the foreground service is kept. The media item shows the new station with the Interrupted state text (owner decision 2026-12-13, Resume after hang-up)"
    - "When the call ends, gainAfterPause goes through _resumeAfterInterruption and starts the NEW station at the live edge from its own start stream, with exactly one Load and no focus request (D-11)"
    - "A duck in progress when the call came is kept through the switch, as _interrupt keeps it. The gain restores full volume (SetVolume(1.0)) before the new station resolves"
    - "Unchanged: Play from Idle, Paused or PlaybackError during a call is refused and stays Paused (CR-02, Stay paused). UserPause and UserStop from Interrupted, including after a switch, release everything. PLAY-10: focus, noisy and connectivity events in Paused, Idle or Error start nothing"
    - "flutter analyze and flutter test pass"
    - "STATE.md marks the old [01-16] Interrupted-start rule superseded and records the owner decision. 01-VERIFICATION.md describes the new behaviour"
  artifacts:
    - path: lib/features/playback/engine/state_machine.dart
      provides: "_switchWhileInterrupted reducer row; UserPlay routed to it when the status is Interrupted; _start back to ownsFocus = state.focusHeld"
      contains: "_switchWhileInterrupted"
    - path: test/features/playback/engine/state_machine_test.dart
      provides: "Three reducer tests named 'picked while Interrupted' replacing the 6fca3b0 Interrupted-start tests"
      contains: "picked while Interrupted"
    - path: test/features/playback/engine/radio_audio_handler_test.dart
      provides: "Handler test 'picked while Interrupted' parametrized over tap, next and previous, replacing the 6fca3b0 handler Interrupted test"
      contains: "picked while Interrupted"
  key_links:
    - from: "PlaybackStateMachine._reduce UserPlay arm"
      to: "_switchWhileInterrupted"
      via: "switch-expression guard on state.status is Interrupted, placed before the unguarded UserPlay arm"
      pattern: "when state.status is Interrupted"
    - from: "_focusChanged gainAfterPause in Interrupted"
      to: "_resumeAfterInterruption -> _start"
      via: "focusHeld still true, so _start owns focus and emits StartTimer(connect) + Resolve with no RequestFocus"
      pattern: "_resumeAfterInterruption"
    - from: "RadioAudioHandler.playFromMediaId / skipToNext / skipToPrevious"
      to: "UserPlay event"
      via: "unchanged handler code; the reducer decides"
      pattern: "UserPlay\\("
---

<objective>
Reverse the reversible 01-16 planner choice from commit ebdb603 (owner decision 2026-12-13, "Resume after hang-up"). Until now, a user start while Interrupted gave focus back and asked Android again, so during a call it ended Paused. Now a user start while Interrupted switches to the new station and stays Interrupted. It makes no focus request or release and loads nothing. When the call ends, the existing gainAfterPause → `_resumeAfterInterruption` path (D-11) starts the NEW station at the live edge from its start stream. It makes no focus request because focus is still held.

Purpose: if the user picks a station during a call, that station plays when the call ends. It does not sit paused until they press Play again. This keeps the Core Value: playback never stops on its own.

Output: one reducer row with its routing and rewritten doc comments. The four 6fca3b0 Interrupted-start tests are rewritten RED-first (commit `test(01-16): …`, then `fix(01-16): …`). STATE.md and 01-VERIFICATION.md are updated to match.
</objective>

<execution_context>
@/Users/alabala/Documents/projects/personal/online-radio-app/.claude/gsd-core/workflows/execute-plan.md
@/Users/alabala/Documents/projects/personal/online-radio-app/.claude/gsd-core/templates/summary.md
</execution_context>

<context>
@.planning/STATE.md
@.claude/CLAUDE.md
@lib/features/playback/engine/state_machine.dart
@.planning/phases/01-playback-engine-walking-skeleton/01-16-SUMMARY.md

<interfaces>
Extracted from the codebase; use these directly, no need to re-explore.

state_machine.dart (line numbers as of HEAD 4eeea8b):
- Class doc bullets, lines 693-694 ("UserPlay from any state: a new session …") and 726-734 ("Audio focus requests (01-16, CR-02) …"). Both describe the old behaviour.
- `_reduce`, line 792: the UserPlay arm calls `_start(state, station, context:, startStreamIndex:, now:)`.
- `_start`, lines 877-942: doc 877-891. The locals are `start` (clamp: in range, else 0) and `generation`. Lines 906-907 hold `final interrupted = state.status is Interrupted;` and `final ownsFocus = state.focusHeld && (afterGain || !interrupted);`. Line 937 holds `if (interrupted && !afterGain) const ReleaseFocus(),` before `RequestFocus(generation)`.
- `_focusChanged` doc, lines 1469-1485. Lines 1478-1481 give a parenthetical example of a start while waiting out a call. After this change that start no longer releases, so the example must go (IN-14).
- `_interrupt`, lines 1517-1540: `state.copyWith(status: PlaybackStatus.interrupted(station:), generation: +1, candidates: const [], candidateIndex: 0, connectStartedAt: null, budget: state.budget.reset(), attempt: 0, flowCheckBaseline: null)` with commands `const [CancelAllTimers(), ClearNowPlaying(), StopTransport()]`. It leaves `ducked` and `focusHeld` untouched.
- `_resumeAfterInterruption`, lines 1542-1562: calls `_start(..., startStreamIndex: state.lastWorkingStreamIndex ?? state.startStreamIndex, lastWorkingStreamIndex: state.lastWorkingStreamIndex, afterGain: true)`. It then applies `copyWith(everPlayed: state.everPlayed, ducked: false)` and prepends `SetVolume(1.0)` if ducked.
- `EngineState.copyWith` uses the `_unset` sentinel for `lastWorkingStreamIndex`, `connectStartedAt`, `lastBuffered` and `flowCheckBaseline`. Passing `null` explicitly clears them.
- `transition()` wraps `_reduce` in `_forgetFocusOnRelease` and `_restoreVolumeOnRelease`. Both act only when the commands contain ReleaseFocus, so the new row is untouched by them.

The `_start` callers after this change: UserPlay from any non-Interrupted state; `_resume` from Paused or PlaybackError (focusHeld is false there); and `_resumeAfterInterruption` (Interrupted, focusHeld true). For every remaining caller, `ownsFocus = state.focusHeld` behaves the same as today's expression.

radio_audio_handler.dart (read only, NOT modified):
- `playFromMediaId` (line 216) and `_skip` (line 260, used by skipToNext and skipToPrevious) dispatch `UserPlay(station, context:)`. `_skip` takes the neighbour of `_state.station` in `_state.context`.
- `play()` dispatches UserResume unless Idle. UserResume in Interrupted is `_unchanged`, which is correct.
- `_apply` publishes the station, then the media item (only when the status changed; freezed `Interrupted(station: a) != Interrupted(station: b)`), then PlaybackState, all before the commands run.
- media_session_mapping: Interrupted maps to (AudioProcessingState.buffering, playing: true). `mediaItemFor` sets the title to the station name and `displaySubtitle` to `strings.interrupted` ('Interrupted' with the test `_english` strings).

Tests to rewrite (the four that failed at RED 6fca3b0):
- state_machine_test.dart, group 'the engine asks for audio focus before a start (CR-02, PLAY-05, owner decision 2026-12-13)' (starts line 2298). Its helpers are `stopAll` (the four stop commands), `waiting()`, `playingOn1()` (`_three` playing on stream 1, so lastWorkingStreamIndex is 1), `interrupted([from])` and `answered(...)`. The three tests to replace are at lines 2475-2492 (plain), 2494-2502 (refused) and 2504-2524 (ducked). There is no `interruptCommands` const in this group; write the three-command list inline or add a group-local const.
- File-level reducer test helpers: `_run`, `_started`, `_playing`, `_failCurrent`, `_three` (streams `_s0`, `_s1`, `_s2`), `_single` (stream `_only`), `_timeout`, `_t0`. `playbackStateFor` is imported from media_session_mapping.dart.
- radio_audio_handler_test.dart, group 'audio focus belongs to the engine: Play during a phone call stays paused (CR-02, PLAY-05, owner decision 2026-12-13), under fakeAsync' (starts line 2380). It defines stations `a` (2 streams) and `b` (1 stream, url https://cr02.example/b.mp3) and `resolver` (a FakeStreamResolver with `resolveCalls`). Its helpers are `handlerWith()`, `ready(async)`, `focus(async, change)`, `playingA(async)` (a playing, focus granted, `handler.playContext = PlayContext.list([a.id, b.id])`) and `refused(async)`. The test to replace is at lines 2646-2667.
- FakeAudioSessionPort (test/support/fakes.dart) has `grantFocus`, `activateCalls`, `androidRequests`, `releaseCalls`, `holdsFocus` and `requestCached`. A transientLoss does not clear the stored request, so `holdsFocus` stays true through a call. A stored request answers `activate()` true without asking Android, so assert `activateCalls` and `releaseCalls`, not only `androidRequests`.
- FakeStreamPlayer has `loads`, `lastLoad.uri`, `lastLoad.generation` and `stopCalls`. FakeWifiLockPort has `held`.
- PlayContext has no `==`. Assert context with `same(instance)`.
</interfaces>
</context>

<tasks>

<task type="tracer" tdd="true">
  <name>Task 1: A station picked while Interrupted waits out the call and starts after hang-up (RED, then GREEN)</name>
  <files>test/features/playback/engine/state_machine_test.dart, test/features/playback/engine/radio_audio_handler_test.dart, lib/features/playback/engine/state_machine.dart</files>
  <read_first>
    - lib/features/playback/engine/state_machine.dart lines 686-1000 and 1469-1594 (class doc, _reduce, _start, _focusGranted, _resume, _focusChanged, _interrupt, _resumeAfterInterruption)
    - test/features/playback/engine/state_machine_test.dart lines 1-95 (helpers) and 2296-2654 (CR-02 group, including the three tests to replace)
    - test/features/playback/engine/radio_audio_handler_test.dart lines 2380-2470 (CR-02 group setup and helpers) and 2600-2670 (entry points and the test to replace)
    - `git show ebdb603 -- lib/features/playback/engine/state_machine.dart` (the change being reversed)
  </read_first>
  <behavior>
    Reducer (state_machine_test.dart, CR-02 group). Replace the three 6fca3b0 Interrupted-start tests in place. Every new test name contains the unbroken token "picked while Interrupted" on one source line and ends with "(owner decision 2026-12-13, CR-02, D-11)" or a close variant:
    - R1 'a station picked while Interrupted switches to it and stays Interrupted, with focus kept and not requested …'. Setup: s = interrupted() (on _three, lastWorkingStreamIndex 1, focusHeld true, everPlayed true). Create ctx = PlayContext.list([_single.id, _three.id]) and run t = _run(s, UserPlay(_single, context: ctx)). Expect:
      - t.next.status == PlaybackStatus.interrupted(station: _single); t.next.station == _single; t.next.context is same(ctx).
      - t.next.generation == s.generation + 1.
      - t.next.startStreamIndex 0, t.next.streamIndex 0, t.next.lastWorkingStreamIndex isNull, t.next.everPlayed isFalse, t.next.candidates isEmpty.
      - t.next.focusHeld isTrue; t.next.ducked isFalse.
      - t.commands equals exactly [CancelAllTimers(), ClearNowPlaying(), StopTransport()]; no Resolve, Load, StartTimer, RequestFocus or ReleaseFocus in it.
      - playbackStateFor(t.next.status).playing isTrue.
      - FocusGranted(t.next.generation) and FocusDenied(t.next.generation) on t.next give same(t.next) and no commands (no request is outstanding).
      - An out-of-range pick is clamped: _run(s, UserPlay(_single, startStreamIndex: 7)).next has startStreamIndex 0 and streamIndex 0.
    - R2 'a station picked while Interrupted starts after hang-up from its own start stream, with one Resolve and no focus request …'. Setup: s = interrupted() (lastWorking 1), then picked = _run(s, UserPlay(_three, startStreamIndex: 2)).next.
      - The old generation's events change nothing: PlayerStateChanged(s.generation, ready, playing: true), TimerFired(TimerKind.connect, s.generation) and PlayerFailed(s.generation, 0) each give same(picked) and no commands.
      - Gain: g = _run(picked, FocusChanged(gainAfterPause)). Expect g.next.status == PlaybackStatus.connecting(station: _three, streamIndex: 2, round: 0). Expect g.commands == [CancelAllTimers(), StopTransport(), ClearNowPlaying(), StartTimer(TimerKind.connect, _timeout, g.next.generation), Resolve(_s2, g.next.generation)]. This proves lastWorkingStreamIndex 1 was forgotten (not Resolve(_s1)). Expect no RequestFocus or ReleaseFocus, g.next.focusHeld isTrue and g.next.everPlayed isFalse.
      - Unchanged rows still hold after a switch: _run(picked, UserPause()) gives Paused(station: _three) with commands stopAll and focusHeld false; _run(picked, UserStop()) gives Idle with stopAll.
    - R3 'a station picked while Interrupted and ducked keeps the duck like the call did; the gain restores full volume before the new station resolves …'. Setup: ducked = _run(playingOn1(), FocusChanged(duckBegin)).next; t = _run(interrupted(ducked), UserPlay(_single)).
      - Expect t.next.ducked isTrue and t.commands == [CancelAllTimers(), ClearNowPlaying(), StopTransport()] (no SetVolume).
      - Then gain = _run(t.next, FocusChanged(gainAfterPause)). Expect gain.next.ducked isFalse and gain.commands == [SetVolume(1.0), CancelAllTimers(), StopTransport(), ClearNowPlaying(), StartTimer(TimerKind.connect, _timeout, gain.next.generation), Resolve(_only, gain.next.generation)].
    Handler (radio_audio_handler_test.dart, CR-02 group). Replace the 6fca3b0 Interrupted test in place with a loop over three entry points that all reach station b from Interrupted on a (list [a, b] wraps both ways): 'tapped in the app or the car' → h.playFromMediaId(_mediaId(b)); 'headset, Bluetooth or car next' → h.skipToNext(); 'headset, Bluetooth or car previous' → h.skipToPrevious(). Test name: 'a station picked while Interrupted ($label) during a call stays Interrupted on the new station with no focus request, then plays after hang-up with one load (owner decision 2026-12-13, CR-02, D-11)'. Inside fakeAsync:
    - Setup: handler = playingA(async); focus(async, transientLoss); expect PlaybackStatus.interrupted(station: a).
    - Set session.grantFocus = false (the call holds focus, so any request reaching Android would be refused). Capture activations = session.activateCalls, releases = session.releaseCalls, requests = session.androidRequests, resolves = resolver.resolveCalls.length, stops = player.stopCalls.
    - Run unawaited(pick(handler)) and flush.
    - Expect handler.status == PlaybackStatus.interrupted(station: b); player.loads hasLength(1); resolver.resolveCalls hasLength(resolves).
    - Expect session.activateCalls == activations, session.releaseCalls == releases and session.holdsFocus isTrue.
    - Expect handler.playbackState.value.playing isTrue and processingState AudioProcessingState.buffering.
    - Expect handler.mediaItem.value?.id == _mediaId(b), title == b.name and displaySubtitle == 'Interrupted'; wifiLock.held isFalse.
    - async.elapse(10 minutes): still Interrupted(station: b) and loads still 1.
    - focus(async, gainAfterPause): expect player.loads hasLength(2) and player.lastLoad.uri == b.streams.first.url. Expect session.activateCalls == activations, session.releaseCalls == releases and session.androidRequests == requests.
    - ready(async): expect handler.status isA&lt;Playing&gt;() having station b; session.holdsFocus isTrue.
  </behavior>
  <action>
RED (commit 1). Per the owner decision 2026-12-13 ("Resume after hang-up", which reverses the reversible 01-16 choice from ebdb603), rewrite the four 6fca3b0 tests exactly as in `<behavior>`. Replace them in place: the three reducer tests at state_machine_test.dart lines 2475-2524, and the handler test at radio_audio_handler_test.dart lines 2646-2667. Delete the old tests entirely; their names and bodies must not survive. Keep the token "picked while Interrupted" unbroken on one source line in each new test name, so grep and `--plain-name` find all four. Do not add helpers that stay unused; `flutter analyze` must be clean on the RED commit. Then run both commands below. Each must FAIL, and the failures must be the Interrupted/Connecting/Paused status and command assertions, not compile errors:
- `flutter test test/features/playback/engine/state_machine_test.dart --plain-name "picked while Interrupted"`
- `flutter test test/features/playback/engine/radio_audio_handler_test.dart --plain-name "picked while Interrupted"`
Run `flutter analyze` (must pass). Commit only the two test files with the message `test(01-16): a station picked during a call waits and resumes after hang-up`. The body lists the reducer and handler cases and states that they fail on this commit. End the body with the line `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.

GREEN (commit 2), in lib/features/playback/engine/state_machine.dart only:
1. Add a private static helper that clamps a start index for a station (in range, else 0), using the same rule as the current `start` local in `_start`. Use it in `_start` and in the new row, so the two cannot disagree (T-tmi-01).
2. Add the reducer row `Transition _switchWhileInterrupted(EngineState state, Station station, {required PlayContext context, required int startStreamIndex})`. Per the owner decision, it returns `state.copyWith(...)` with:
   - `status: PlaybackStatus.interrupted(station: station)`, `station: station`, `context: context`, `generation: state.generation + 1`.
   - `streamIndex` and `startStreamIndex` set to the clamped start.
   - `candidateIndex: 0`, `candidates: const []`, `round: 0`.
   - `lastWorkingStreamIndex: null`, `everPlayed: false`, `onlyFormatFailures: true`, `connectStartedAt: null`.
   - `budget: state.budget.reset()`, `attempt: 0`, `lastBuffered: null`, `flowCheckBaseline: null`.
   It leaves `ducked` and `focusHeld` untouched, consistent with `_interrupt`. Its commands are exactly CancelAllTimers, ClearNowPlaying, StopTransport, in that order. Hoist that list into one static const shared with `_interrupt` (for example `_interruptCommands`), so the two rows cannot drift. Discretion choice, to be documented in the doc comment: everPlayed is false because the pick has never played. If it never plays after hang-up, it is given up after two rounds (PLAY-08) like any fresh user start, instead of reconnecting.
3. In `_reduce`, add a guarded arm before the existing UserPlay arm. It matches the UserPlay pattern with `when state.status is Interrupted` and calls `_switchWhileInterrupted`. The existing unguarded UserPlay arm stays as the fallthrough, so the switch stays exhaustive.
4. Revert `_start`'s focus logic to `final ownsFocus = state.focusHeld;`. Remove the `interrupted` local, the boolean named parameter that ebdb603 added (`afterGain`), and the ReleaseFocus element inserted before RequestFocus. The non-owning branch is RequestFocus(generation) alone again. In `_resumeAfterInterruption`, drop the corresponding named argument. Behaviour for every remaining caller is unchanged (see `<interfaces>`). This is planner discretion: the parameter would be dead, because no user start reaches `_start` from Interrupted any more.
<!-- planner-discipline-allow: afterGain -->
5. Rewrite the doc comments that describe the old behaviour. Do not mention the removed parameter's name anywhere in comments.
   - Class doc, UserPlay bullet: UserPlay from any state except Interrupted is a new session at the live edge with every old timer cancelled. UserPlay while Interrupted switches to the pick and stays Interrupted.
   - Class doc, focus-requests bullet: replace the sentences about a user start while Interrupted. The new text: a user start while Interrupted (a station tapped, playFromMediaId, or headset/Bluetooth/car next or previous) neither releases nor requests focus. It switches the waiting station under a new generation and stays Interrupted (playing true, foreground service kept). The gain after the call starts the pick with the focus it still holds. Cite owner decision 2026-12-13 "Resume after hang-up", D-11 and CR-02. Keep the CR-02 refusal and "Stay paused" sentences as they are.
   - `_start` doc: remove the old release-then-request sentences. State that a start owns focus when it is held. State that no user start reaches `_start` from Interrupted (see `_switchWhileInterrupted`), and that the call-end gain reaches it with focus still held, so it requests nothing (D-11).
   - `_focusChanged` doc: remove the parenthetical example (IN-14) that cites a start while waiting out a call; keep "the row stays as defence in depth".
   - `_interrupt` doc: add that a user start switches the station and leaves the status Interrupted.
   - `_resumeAfterInterruption` doc: it starts from the stream that last worked, or from the pick's start stream after a station switch (lastWorkingStreamIndex is cleared by the switch). Focus is still held, so `_start` requests nothing (D-11, CR-02).
   - New `_switchWhileInterrupted` doc: what it keeps (ducked, focusHeld), what it clears, why there is no Load (nothing may play over the call, CR-02), and the everPlayed choice.
6. Run the two `--plain-name "picked while Interrupted"` commands (now green), `--plain-name "CR-02"` and `--plain-name "D-11"` on both test files, then the full gates in `<verify>`. Commit only state_machine.dart with the message `fix(01-16): a station picked while Interrupted stays Interrupted and starts after hang-up`. The body explains the owner decision 2026-12-13 reversing ebdb603, the new row and its commands, focus kept with no request, the gain starting the pick (D-11), and `_start` simplified. End the body with the line `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.

Do NOT change radio_audio_handler.dart, fakes.dart, media_session_mapping.dart, `_pause`, `_stop`, `_resume`, `_focusGranted` or `_focusDenied`. Play from Idle, Paused or Error during a call must still end Paused (CR-02 "Stay paused"), and the existing tests for it must stay green unmodified.
  </action>
  <verify>
    <automated>cd /Users/alabala/Documents/projects/personal/online-radio-app && flutter test test/features/playback/engine/state_machine_test.dart --plain-name "picked while Interrupted" && flutter test test/features/playback/engine/radio_audio_handler_test.dart --plain-name "picked while Interrupted" && flutter test test/features/playback/engine/state_machine_test.dart --plain-name "CR-02" && flutter test test/features/playback/engine/radio_audio_handler_test.dart --plain-name "CR-02" && flutter analyze && flutter test && grep -qF '_switchWhileInterrupted' lib/features/playback/engine/state_machine.dart && grep -qF 'when state.status is Interrupted' lib/features/playback/engine/state_machine.dart && ! grep -qF 'afterGain' lib/features/playback/engine/state_machine.dart && ! grep -rqF 'waiting request back' lib test && ! grep -qF 'request back first' lib/features/playback/engine/state_machine.dart && ! grep -qF 'for example a start from Interrupted' lib/features/playback/engine/state_machine.dart && test "$(grep -cF 'picked while Interrupted' test/features/playback/engine/state_machine_test.dart)" -ge 3 && grep -qF 'picked while Interrupted' test/features/playback/engine/radio_audio_handler_test.dart && L="$(git log -2 --format=%s)" && test "$(printf '%s\n' "$L" | sed -n 2p | cut -c1-14)" = "test(01-16): a" && test "$(printf '%s\n' "$L" | sed -n 1p | cut -c1-13)" = "fix(01-16): a"</automated>
  </verify>
  <done>
- The RED commit `test(01-16): …` touches only the two test files, and the new "picked while Interrupted" tests failed on it while `flutter analyze` was clean.
- The GREEN commit `fix(01-16): …` touches only state_machine.dart.
- A station picked while Interrupted leaves the radio Interrupted on the new station with [CancelAllTimers, ClearNowPlaying, StopTransport]: focus kept, no request or release, no load, playing true, and a media item showing the new station with 'Interrupted'.
- The gain after the call loads the new station once from its start stream, with no focus request.
- A duck survives the switch and is restored by the gain.
- Play during a call from Idle, Paused or Error still stays Paused.
- The old Interrupted-start tests and the stale doc text are gone. `flutter analyze` and the full `flutter test` pass.
  </done>
</task>

<task type="auto">
  <name>Task 2: Record the owner decision in STATE.md and align 01-VERIFICATION.md with the code</name>
  <files>.planning/STATE.md, .planning/phases/01-playback-engine-walking-skeleton/01-VERIFICATION.md</files>
  <read_first>
    - .planning/STATE.md lines 136-145 (the [01-14, superseded by 01-16] precedent at line 138 and the [01-16] bullets; the Interrupted-start bullet is line 144)
    - .planning/phases/01-playback-engine-walking-skeleton/01-VERIFICATION.md lines 34-45 (frontmatter human_verification), 138-145 (truth rows 43-46), 260-266 (anti-patterns) and 288-300 (Human Verification Required list)
  </read_first>
  <action>
Use Edit (scoped replacements), never a whole-file Write, on both files.

STATE.md (Decisions list):
1. Rewrite the line-144 bullet so it starts with `- [Phase 01]: [01-16, superseded by quick 261213-tmi]:`, following the line-138 precedent. The text says that until 2026-12-13 a user start while Interrupted returned focus and asked Android again, so during a call it ended Paused, and that the owner reversed it.
2. Directly after it, add a new bullet starting with `- [Phase 01]: [01-16, owner decision 2026-12-13, quick 261213-tmi]: "Resume after hang-up":`. It says:
   - A user start while Interrupted (a station tapped in the app or car, playFromMediaId, or headset/Bluetooth/car next or previous) switches to the new station and stays Interrupted. The generation is new; station, context and the clamped startStreamIndex take the pick, and lastWorkingStreamIndex is cleared. The commands are exactly [CancelAllTimers, ClearNowPlaying, StopTransport]. focusHeld stays true, there is no Resolve, Load, RequestFocus or ReleaseFocus, and playing stays true (FGS kept).
   - The call-end gain starts the new station live from its start stream with no focus request (D-11).
   - Play from Idle, Paused or PlaybackError during a call still stays Paused ("Stay paused", CR-02). UserPause and UserStop from Interrupted are unchanged.
   - The reducer row is `_switchWhileInterrupted`.
Do not touch the frontmatter, progress, or any other bullet. The quick-task bookkeeping is the orchestrator's job.

01-VERIFICATION.md:
3. Frontmatter `human_verification`, first entry (CR-02 device check), `expected` string: replace sub-item (5), where the new station shows the Paused label and plays on Play. The new text: "(5) no audio during the call; the mini-player and notification show the new station as 'Прекъснато'; after hang-up the new station plays by itself within about 3 s". Leave its `test` text and the other sub-items as they are.
4. Frontmatter `human_verification`: delete the whole second entry, the owner's keep-or-revert confirmation of the 01-16 Task 2 discretion rule, with its `test`, `expected` and `why_human` lines. The owner has decided. Keep the YAML indentation and list structure valid.
5. Truth row 45: in the Evidence cell, replace the clause naming the removed `_start` parameter. New wording: `_resumeAfterInterruption` reaches `_start` with focusHeld still true, so it owns focus and requests nothing.
6. Truth row 46: rewrite the truth as "01-16 + quick 261213-tmi (owner decision 2026-12-13, Resume after hang-up): a station picked while Interrupted (tap, playFromMediaId, headset/BT/car next or previous) plays nothing over the call and keeps the radio Interrupted on the new station, with focus held and no request; after hang-up the gain starts the new station live from its start stream with one load and no request". Keep the status "✓ VERIFIED". Rewrite the evidence so it cites:
   - `_reduce` routing UserPlay in Interrupted to `_switchWhileInterrupted` with [CancelAllTimers, ClearNowPlaying, StopTransport];
   - the three reducer and three parametrized handler "picked while Interrupted" tests passing (loads stay 1 during the call, activateCalls and releaseCalls unchanged, 2 loads after the gain);
   - the RED/GREEN commit hashes from Task 1 (`git log -3 --format='%h %s'`).
7. Anti-patterns row for IN-14 (state_machine.dart, CR-01 row): set the Impact cell to say the stale doc example was removed by quick 261213-tmi, and that the CR-01 row stays as defence in depth.
8. "Human Verification Required" list, item 2 (Owner decision: confirm or revert): keep the number and mark it resolved. Strike the old text through, then add "Resolved 2026-12-13 by the owner: reversed (quick 261213-tmi); a station picked during a call now waits and starts after hang-up." Leave the item numbering, `status`, `score` and every other row as they are.

Commit both files with the message `docs(01-16): owner decision "Resume after hang-up" supersedes the Interrupted-start rule`. End the body with the line `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.
  </action>
  <verify>
    <automated>cd /Users/alabala/Documents/projects/personal/online-radio-app && grep -qF '[01-16, superseded by quick 261213-tmi]' .planning/STATE.md && grep -qF '[01-16, owner decision 2026-12-13, quick 261213-tmi]' .planning/STATE.md && grep -qF 'Resume after hang-up' .planning/STATE.md && grep -qF '_switchWhileInterrupted' .planning/STATE.md && grep -qF '[01-14, superseded by 01-16]' .planning/STATE.md && V=.planning/phases/01-playback-engine-walking-skeleton/01-VERIFICATION.md && HV="$(node .claude/gsd-core/bin/gsd-tools.cjs query frontmatter.get "$V" --field human_verification)" && printf '%s' "$HV" | grep -qF 'tap a different station' && ! printf '%s' "$HV" | grep -qF 'planner-discretion rule from 01-16' && ! grep -qF 'after hang-up the new station shows' "$V" && ! grep -qF 'afterGain' "$V" && grep -qF 'picked while Interrupted' "$V" && grep -qF '261213-tmi' "$V" && D="$(git log -1 --format=%s)" && test "$(printf '%s' "$D" | cut -c1-12)" = "docs(01-16):"</automated>
  </verify>
  <done>
- STATE.md marks the old [01-16] Interrupted-start bullet superseded and records the owner decision "Resume after hang-up", naming `_switchWhileInterrupted`.
- In 01-VERIFICATION.md:
  - the frontmatter still parses;
  - the CR-02 device-check expectation (5) says the new station shows 'Прекъснато' during the call and plays by itself after hang-up;
  - the keep-or-revert owner item is gone from the frontmatter and marked resolved in the body;
  - truth rows 45 and 46 describe the new code;
  - IN-14 notes that the stale example was removed.
- One `docs(01-16): …` commit.
  </done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

| Boundary | Description |
|----------|-------------|
| Car / launcher / other app → RadioAudioHandler.playFromMediaId | The media id and the `startStreamIndex` extra come from outside the app and can now be stored in an Interrupted state until the call ends |
| Android audio focus (telephony) → reducer | A phone call owns focus; the engine must not play over it |

## STRIDE Threat Register

| Threat ID | Category | Component | Severity | Disposition | Mitigation Plan |
|-----------|----------|-----------|----------|-------------|-----------------|
| T-tmi-01 | Tampering / DoS | `_switchWhileInterrupted` storing `startStreamIndex` from car extras | medium | mitigate | Clamp with the same static helper `_start` uses (out of range → 0) before storing streamIndex/startStreamIndex, so `EngineState.currentStream` can never index out of range during or after the call; reducer test R1 asserts startStreamIndex 7 → 0 |
| T-tmi-02 | Elevation (policy) / Information | Playback over a phone call | high | mitigate | The new row emits no Resolve, Load, StartTimer or RequestFocus; only the call-end gainAfterPause starts the pick. Handler test asserts loads stay 1 for 10 fake minutes with `grantFocus = false`, and reducer R1 asserts FocusGranted/FocusDenied of the new generation change nothing |
| T-tmi-03 | DoS (battery) | Interrupted keeps the FGS (playing true) through the call | low | accept | Unchanged from 01-13/01-16 (WR-02, owner decision); the switch neither lengthens Interrupted nor holds the Wi-Fi lock (Interrupted is outside `wantsWifiLock`); UserPause/UserStop/permanentLoss/noisy still release everything |
| T-tmi-04 | Tampering (stale events) | Old station's late player/timer events after a switch | medium | mitigate | The switch bumps the generation; reducer R2 asserts the old generation's PlayerStateChanged, TimerFired(connect) and PlayerFailed change nothing (PLAY-10) |
</threat_model>

<verification>
- `flutter analyze` reports no issues and the full `flutter test` suite passes after Task 1.
- On the RED commit the "picked while Interrupted" tests fail on behaviour assertions, and they pass on the GREEN commit.
- Existing CR-02 tests (Play from Idle/Paused/Error during a call stays Paused, the double press, the throwing request, Pitfall G order) and the D-11 call/resume tests pass unmodified.
- `git log -4 --format=%s` shows, newest first: `docs(01-16): …`, `fix(01-16): …`, `test(01-16): …`.
</verification>

<success_criteria>
- A station tapped, or chosen with next/previous, during a phone call shows as the Interrupted station. Nothing plays and focus is untouched; after hang-up that station starts by itself within the normal connect time.
- The owner's "Stay paused" decision for Play from Idle, Paused or Error during a call is untouched.
- STATE.md and 01-VERIFICATION.md match the code.
</success_criteria>

<output>
Create `.planning/quick/261213-tmi-keep-resume-after-hang-up-when-a-station/261213-tmi-SUMMARY.md` when done. Include the RED/GREEN/docs commit hashes, the RED failure evidence, and the note that the `_start` parameter from ebdb603 was removed as planner discretion.
</output>
