import 'dart:async';
import 'package:flutter/foundation.dart';

class Debouncer {
  /// The delay duration before the callback is executed.
  final int milliseconds;
  
  Timer? _timer;

  Debouncer({required this.milliseconds});

  /// Runs the [action] after the specified [milliseconds] delay.
  /// If [run] is called again before the timer finishes, the previous
  /// timer is cancelled and a new one starts.
  void run(VoidCallback action) {
    if (_timer?.isActive ?? false) {
      _timer?.cancel();
    }
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  /// Manually cancel the debouncer if the view is disposed.
  void dispose() {
    _timer?.cancel();
  }
}