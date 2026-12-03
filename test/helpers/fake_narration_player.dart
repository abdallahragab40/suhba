import 'dart:async';

import 'package:suhba/features/narration/domain/narration.dart';
import 'package:suhba/features/narration/domain/narration_player.dart';

/// A player without sound; the test moves it with [tell].
class FakeNarrationPlayer implements NarrationPlayer {
  final _updates = StreamController<PlayerUpdate>.broadcast(sync: true);
  final calls = <String>[];
  Duration position = Duration.zero;
  bool broken = false;

  void tell(PlayerStatus status, Duration at) {
    position = at;
    _updates.add((status: status, position: at));
  }

  Future<void> close() => _updates.close();

  @override
  Stream<PlayerUpdate> get updates => _updates.stream;

  @override
  Future<void> load(
    NarrationTrack track, {
    required String title,
    required String subtitle,
    required Duration position,
    required double speed,
  }) async {
    if (broken) throw StateError('cannot play');
    calls.add('load ${track.id} at ${position.inSeconds}');
    this.position = position;
  }

  @override
  Future<void> play() async {
    calls.add('play');
    tell(PlayerStatus.playing, position);
  }

  @override
  Future<void> pause() async {
    calls.add('pause');
    tell(PlayerStatus.paused, position);
  }

  @override
  Future<void> seek(Duration position) async =>
      tell(PlayerStatus.playing, position);

  @override
  Future<void> setSpeed(double speed) async => calls.add('speed $speed');

  @override
  Future<void> stop() async {
    calls.add('stop');
    // Stopping takes a moment on a device too.
    await null;
    tell(PlayerStatus.stopped, Duration.zero);
  }

  @override
  Future<void> say(NarrationTrack track, Duration from, Duration to) async =>
      calls.add('say ${track.id} to ${to.inMilliseconds}');
}
