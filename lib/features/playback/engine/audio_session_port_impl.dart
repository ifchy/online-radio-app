import 'package:audio_session/audio_session.dart';

import 'ports.dart';

/// The engine's audio session through audio_session.
///
/// - [activate] requests focus with `setActive(true)` and returns Android's
///   answer. It is the only focus request in the app: just_audio runs with
///   session activation off, so a refused request is seen by the engine and
///   given back at once (CR-02).
/// - [release] abandons the focus the engine requested with [activate]
///   (Pitfall F).
/// - [focusChanges] and [becomingNoisy] come from
///   `AudioSession.instance.interruptionEventStream` and
///   `becomingNoisyEventStream`. just_audio is built with
///   `handleInterruptions: false`, so the engine is their single owner
///   (ARCHITECTURE Anti-Pattern 3).
///
/// The app's minSdk is 26 (Android 8.0). bootstrap configures the music()
/// recipe, which sets no will-pause-when-ducked value, so Android ducks the
/// player itself and normally sends no duck callback. Duck events reach the
/// app only where the framework leaves ducking to it, and handling them
/// with a volume change therefore never ducks twice.
class AudioSessionPortImpl implements AudioSessionPort {
  AudioSessionPortImpl();

  static Future<AudioSession> get _session => AudioSession.instance;

  @override
  Future<bool> activate() async {
    final session = await _session;
    return session.setActive(true);
  }

  @override
  Future<void> release() async {
    final session = await _session;
    await session.setActive(false);
  }

  @override
  Stream<FocusChange> get focusChanges async* {
    final session = await _session;
    await for (final event in session.interruptionEventStream) {
      final change = focusChangeFor(event);
      if (change != null) yield change;
    }
  }

  @override
  Stream<void> get becomingNoisy async* {
    final session = await _session;
    yield* session.becomingNoisyEventStream;
  }
}

/// Maps an audio_session interruption event to the engine's [FocusChange]
/// (RESEARCH Pattern 1 mapping table, audio_session 0.2.4 core.dart:254-281).
///
/// | Android focus change          | event                | FocusChange    |
/// |-------------------------------|----------------------|----------------|
/// | LOSS_TRANSIENT (a phone call) | begin, pause         | transientLoss  |
/// | LOSS (another media app)      | begin, unknown       | permanentLoss  |
/// | LOSS_TRANSIENT_CAN_DUCK       | begin, duck          | duckBegin      |
/// | GAIN after a pause-type loss  | end, pause           | gainAfterPause |
/// | GAIN after a duck             | end, duck            | duckEnd        |
///
/// After a re-activation between a duck and its gain, the gain arrives as
/// (end, pause) and maps to gainAfterPause, which the reducer treats as the
/// duck's end while ducked (CR-01).
///
/// An end of an `unknown` interruption is ignored: after AUDIOFOCUS_LOSS
/// Android says the app "won't ever receive an AUDIOFOCUS_GAIN", and the
/// engine never resumes after a permanent loss.
FocusChange? focusChangeFor(AudioInterruptionEvent event) =>
    switch ((event.begin, event.type)) {
      (true, AudioInterruptionType.pause) => FocusChange.transientLoss,
      (true, AudioInterruptionType.unknown) => FocusChange.permanentLoss,
      (true, AudioInterruptionType.duck) => FocusChange.duckBegin,
      (false, AudioInterruptionType.pause) => FocusChange.gainAfterPause,
      (false, AudioInterruptionType.duck) => FocusChange.duckEnd,
      (false, AudioInterruptionType.unknown) => null,
    };
