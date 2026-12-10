import 'package:suhba/features/narration/domain/narration.dart';

enum PlayerStatus {
  playing,
  paused,

  /// The track played to its end.
  ended,

  /// Playback was closed, e.g. from the lock screen.
  stopped,
}

typedef PlayerUpdate = ({PlayerStatus status, Duration position});

/// Plays one track at a time, also while the app is in the background.
abstract interface class NarrationPlayer {
  Stream<PlayerUpdate> get updates;

  /// Loads [track] at [position]. [title] and [subtitle] are shown on the
  /// lock screen.
  Future<void> load(
    NarrationTrack track, {
    required String title,
    required String subtitle,
    required Duration position,
    required double speed,
  });
  Future<void> play();
  Future<void> pause();
  Future<void> seek(Duration position);
  Future<void> setSpeed(double speed);
  Future<void> stop();

  /// Plays one piece of [track] by itself, without controls or [updates].
  Future<void> say(NarrationTrack track, Duration from, Duration to);
}
