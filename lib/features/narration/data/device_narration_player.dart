import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';
import 'package:suhba/features/narration/domain/narration.dart';
import 'package:suhba/features/narration/domain/narration_player.dart';

/// [NarrationPlayer] on the device, with controls on the lock screen. The
/// audio service starts with the first track, not with the app.
class DeviceNarrationPlayer implements NarrationPlayer {
  // Lives as long as the app.
  // ignore: close_sinks
  final _updates = StreamController<PlayerUpdate>.broadcast();
  Future<_NarrationHandler>? _starting;
  AudioPlayer? _voice;

  @override
  Stream<PlayerUpdate> get updates => _updates.stream;

  Future<_NarrationHandler> _handler() => _starting ??= _start();

  Future<_NarrationHandler> _start() async {
    final session = await AudioSession.instance;
    // Speech: a notification pauses the reading instead of talking over it.
    await session.configure(const AudioSessionConfiguration.speech());
    return AudioService.init(
      builder: () => _NarrationHandler(_updates.add),
      config: const AudioServiceConfig(
        androidNotificationChannelId: 'com.abdallahragab.suhba.narration',
        androidNotificationChannelName: 'الاستماع',
        androidNotificationIcon: 'drawable/ic_stat_suhba',
        androidNotificationOngoing: true,
      ),
    );
  }

  @override
  Future<void> load(
    NarrationTrack track, {
    required String title,
    required String subtitle,
    required Duration position,
    required double speed,
  }) async {
    final handler = await _handler();
    await handler.load(track, title, subtitle, position, speed);
  }

  @override
  Future<void> play() async => (await _handler()).play();

  @override
  Future<void> pause() async => (await _handler()).pause();

  @override
  Future<void> seek(Duration position) async =>
      (await _handler()).seek(position);

  @override
  Future<void> setSpeed(double speed) async =>
      (await _handler()).setSpeed(speed);

  @override
  Future<void> stop() async => (await _handler()).stop();

  @override
  Future<void> say(NarrationTrack track, Duration from, Duration to) async {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());
    final voice = _voice ??= AudioPlayer();
    await voice.setAsset(track.asset);
    await voice.setClip(start: from, end: to);
    await voice.play();
    await voice.stop();
  }
}

class _NarrationHandler extends BaseAudioHandler {
  _NarrationHandler(this._report) {
    _player.playbackEventStream.listen(
      (_) => _publish(),
      onError: (Object _, StackTrace _) => unawaited(stop()),
    );
    _player.playingStream.listen((_) => _publish());
    _player.positionStream.listen((_) => _tell());
  }

  final void Function(PlayerUpdate) _report;
  final _player = AudioPlayer();
  NarrationTrack? _track;

  Future<void> load(
    NarrationTrack track,
    String title,
    String subtitle,
    Duration position,
    double speed,
  ) async {
    // Quiet while the source changes: its events are not this track's.
    _track = null;
    await _player.pause();
    mediaItem.add(
      MediaItem(
        id: track.id,
        title: title,
        album: subtitle,
        duration: track.duration,
      ),
    );
    await _player.setAsset(track.asset, initialPosition: position);
    await _player.setSpeed(speed);
    _track = track;
  }

  void _tell() {
    if (_track == null) return;
    _report((
      status: _player.processingState == ProcessingState.completed
          ? PlayerStatus.ended
          : _player.playing
          ? PlayerStatus.playing
          : PlayerStatus.paused,
      position: _player.position,
    ));
  }

  /// Keeps the lock screen in step with the player.
  void _publish() {
    playbackState.add(
      PlaybackState(
        controls: [
          MediaControl.skipToPrevious,
          _player.playing ? MediaControl.pause : MediaControl.play,
          MediaControl.skipToNext,
        ],
        androidCompactActionIndices: const [0, 1, 2],
        systemActions: const {MediaAction.seek},
        processingState: switch (_player.processingState) {
          ProcessingState.idle => AudioProcessingState.idle,
          ProcessingState.loading => AudioProcessingState.loading,
          ProcessingState.buffering => AudioProcessingState.buffering,
          ProcessingState.ready => AudioProcessingState.ready,
          ProcessingState.completed => AudioProcessingState.completed,
        },
        playing: _player.playing,
        updatePosition: _player.position,
        speed: _player.speed,
      ),
    );
    _tell();
  }

  @override
  Future<void> play() async {
    // just_audio completes play() when the track ends: do not wait for that.
    unawaited(_player.play());
  }

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> seek(Duration position) => _player.seek(position);

  @override
  Future<void> setSpeed(double speed) => _player.setSpeed(speed);

  /// Skipping moves by a line, as it does in the app.
  @override
  Future<void> skipToNext() => _skip(1);

  @override
  Future<void> skipToPrevious() => _skip(-1);

  Future<void> _skip(int lines) async {
    final track = _track;
    if (track == null) return;
    final target = track.lineFrom(_player.position, lines);
    if (target != null) await seek(target);
  }

  @override
  Future<void> stop() async {
    _track = null;
    await _player.stop();
    await super.stop();
    _report((status: PlayerStatus.stopped, position: Duration.zero));
  }

  @override
  Future<void> onTaskRemoved() => stop();
}
