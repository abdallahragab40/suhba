import 'package:flutter/foundation.dart';

/// Where uncaught errors go: printed in debug builds and, if the reader
/// agreed, sent as crash reports (`AnalyticsService`).
abstract interface class ErrorReporter {
  /// [fatal] for an error nothing caught.
  void report(
    Object error,
    StackTrace? stackTrace, {
    String? context,
    bool fatal = false,
  });
}

class DebugErrorReporter implements ErrorReporter {
  const DebugErrorReporter();

  @override
  void report(
    Object error,
    StackTrace? stackTrace, {
    String? context,
    bool fatal = false,
  }) {
    if (!kDebugMode) return;
    debugPrint('[${context ?? 'error'}] $error');
    if (stackTrace != null) debugPrintStack(stackTrace: stackTrace);
  }
}
