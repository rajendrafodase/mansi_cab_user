import 'package:flutter/foundation.dart';

class Logger {
  static LogMode _logMode = LogMode.debug;

  static Function(String) _printer = print;

  static void init(LogMode mode, {Function(String)? customPrinter}) {
    Logger._logMode = mode;
    if (customPrinter != null) {
      _printer = customPrinter;
    }
  }

  static void log(dynamic data, {StackTrace? stackTrace}) {
    if (_logMode == LogMode.debug) {
      if (kDebugMode) {
        // print("Message: $data$stackTrace");
        _printer("com.st-driver: $data");
      }
    }
  }
}

enum LogMode { debug, live }
