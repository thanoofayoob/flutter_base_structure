import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

class AppLogger {
  final _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 80,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  void log(dynamic message) {
    if (kDebugMode) {
      _logger.d(message);
    }
  }

  void info(dynamic message) {
    if (kDebugMode) {
      _logger.i(message);
    }
  }

  void warning(dynamic message) {
    if (kDebugMode) {
      _logger.w(message);
    }
  }

  void error(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      _logger.e(message, error: error, stackTrace: stackTrace);
    }
  }
}
