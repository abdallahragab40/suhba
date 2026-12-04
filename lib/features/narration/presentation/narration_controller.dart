import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/narration/domain/narration.dart';
import 'package:suhba/features/narration/domain/narration_player.dart';
import 'package:suhba/shared/content/providers.dart';

/// The tracks bundled with the app, by [NarrationTrack.id].
final narrationIndexProvider = FutureProvider<Map<String, NarrationTrack>>(
  (ref) async => parseNarrationIndex(
    await ref
        .watch(assetBundleProvider)
        .loadString('assets/narration/index.json'),
  ),
);

/// Overridden at start-up with the device's player.
final narrationPlayerProvider = Provider<NarrationPlayer>(
  (ref) => throw UnimplementedError('no narration player'),
);

/// What is being listened to; null when nothing is.
final narrationProvider =
    NotifierProvider<NarrationController, NarrationState?>(
      NarrationController.new,
    );

@immutable
class NarrationState {
  const NarrationState({
    required this.track,
    required this.title,
    required this.playing,
    required this.position,
    required this.speed,
  });

  final NarrationTrack track;
  final String title;
  final bool playing;
  final Duration position;
  final double speed;

  /// The line being read.
  NarrationPart get part => track.parts[track.partAt(position)];

  NarrationState copyWith({bool? playing, Duration? position, double? speed}) =>
      NarrationState(
        track: track,
        title: title,
        playing: playing ?? this.playing,
        position: position ?? this.position,
        speed: speed ?? this.speed,
      );
}

/// Starts, stops and remembers listening: a track reopens where it was left.
class NarrationController extends Notifier<NarrationState?> {
  static const speeds = [0.75, 1.0, 1.25, 1.5];

  /// How often the place is saved while listening.
  static const _saveEvery = Duration(seconds: 10);

  StreamSubscription<PlayerUpdate>? _updates;
  Duration _saved = Duration.zero;

  /// A track starts only after the last one has closed, so the closing
  /// cannot be taken for the new one's.
  Future<void> _stopping = Future.value();

  /// The player is created with the first track: most launches never listen.
  NarrationPlayer get _player => ref.read(narrationPlayerProvider);
  SettingsStore get _settings => ref.read(settingsStoreProvider);

  @override
  NarrationState? build() {
    ref.onDispose(() => _updates?.cancel());
    return null;
  }

  /// Starts [track] where it was left. False if it cannot be played.
  Future<bool> start(
    NarrationTrack track, {
    required String title,
    required String subtitle,
  }) async {
    _savePlace();
    await _stopping;
    var from = _places()[track.id] ?? Duration.zero;
    // Left at its very end, it was heard.
    if (track.duration - from < const Duration(seconds: 3)) {
      from = Duration.zero;
    }
    final speed = _settings.getDouble(SettingsKeys.narrationSpeed) ?? 1;
    try {
      _updates ??= _player.updates.listen(_onUpdate);
      state = NarrationState(
        track: track,
        title: title,
        playing: true,
        position: from,
        speed: speed,
      );
      _saved = from;
      await _player.load(
        track,
        title: title,
        subtitle: subtitle,
        position: from,
        speed: speed,
      );
      // Another track, or none, may have been chosen while this one loaded.
      if (state?.track.id == track.id) await _player.play();
      return true;
    } on Object catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'narration',
        ),
      );
      if (state?.track.id == track.id) state = null;
      return false;
    }
  }

  void toggle() {
    final now = state;
    if (now == null) return;
    unawaited(now.playing ? _player.pause() : _player.play());
  }

  /// Says the first line of [track]: a Companion's name.
  Future<void> sayName(NarrationTrack track) async {
    if (state?.playing ?? false) await _player.pause();
    try {
      await _player.say(track, Duration.zero, track.parts[1].start);
    } on Object catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'narration',
        ),
      );
    }
  }

  void seek(Duration position) {
    final now = state;
    if (now == null) return;
    state = now.copyWith(position: position);
    unawaited(_player.seek(position));
  }

  /// Moves by [lines] lines of the text.
  void skip(int lines) {
    final now = state;
    final target = now?.track.lineFrom(now.position, lines);
    if (target != null) seek(target);
  }

  void setSpeed(double speed) {
    final now = state;
    if (now == null) return;
    state = now.copyWith(speed: speed);
    unawaited(_settings.setDouble(SettingsKeys.narrationSpeed, speed));
    unawaited(_player.setSpeed(speed));
  }

  void close() {
    _savePlace();
    state = null;
    _stopping = _player.stop();
  }

  void _onUpdate(PlayerUpdate update) {
    final now = state;
    if (now == null) return;
    switch (update.status) {
      case PlayerStatus.ended:
        _writePlace(now.track.id, null);
        state = null;
        _stopping = _player.stop();
      case PlayerStatus.stopped:
        _savePlace();
        state = null;
      case PlayerStatus.playing || PlayerStatus.paused:
        state = now.copyWith(
          playing: update.status == PlayerStatus.playing,
          position: update.position,
        );
        if (now.playing && update.status == PlayerStatus.paused ||
            (update.position - _saved).abs() >= _saveEvery) {
          _savePlace();
        }
    }
  }

  void _savePlace() {
    final now = state;
    if (now == null) return;
    _saved = now.position;
    _writePlace(now.track.id, now.position);
  }

  Map<String, Duration> _places() {
    final saved = _settings.getString(SettingsKeys.narrationPlaces);
    if (saved == null) return {};
    try {
      return {
        for (final MapEntry(:key, :value)
            in (jsonDecode(saved) as Map<String, dynamic>).entries)
          key: Duration(seconds: value as int),
      };
    } on Object {
      return {}; // Unreadable: start from the beginning.
    }
  }

  void _writePlace(String id, Duration? position) {
    final places = _places()..remove(id);
    if (position != null && position.inSeconds > 0) places[id] = position;
    unawaited(
      _settings.setString(
        SettingsKeys.narrationPlaces,
        jsonEncode({
          for (final MapEntry(:key, :value) in places.entries)
            key: value.inSeconds,
        }),
      ),
    );
  }
}
