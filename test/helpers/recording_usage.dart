import 'package:suhba/core/analytics/analytics_service.dart';

/// Records what would be sent, in order.
class RecordingUsage implements UsageBackend {
  RecordingUsage({this.fails = false});

  final bool fails;
  final log = <String>[];

  Future<void> _add(String entry) async {
    if (fails) throw StateError('No Firebase');
    log.add(entry);
  }

  @override
  Future<void> start() => _add('start');

  @override
  Future<void> stop() => _add('stop');

  @override
  Future<void> screen(String name) => _add('screen $name');

  @override
  Future<void> event(String name, Map<String, String> params) =>
      _add('event $name $params');

  @override
  Future<void> error(
    String error,
    StackTrace? stackTrace, {
    required String reason,
    required bool fatal,
  }) => _add('error $error $reason${fatal ? ' fatal' : ''}');
}
