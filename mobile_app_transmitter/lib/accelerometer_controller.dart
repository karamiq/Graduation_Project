import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class AccelerometerController {
  static const Duration _ignoreDuration = Duration(milliseconds: 20);

  AccelerometerEvent? event;
  DateTime? _lastUpdateTime;
  int? lastInterval;

  StreamSubscription<AccelerometerEvent>? _subscription;

  void start(VoidCallback onUpdate, VoidCallback onError) {
    _subscription = accelerometerEventStream().listen(
      (AccelerometerEvent e) {
        final now = e.timestamp;

        event = e;

        if (_lastUpdateTime != null) {
          final interval = now.difference(_lastUpdateTime!);
          if (interval > _ignoreDuration) {
            lastInterval = interval.inMilliseconds;
          }
        }
        _lastUpdateTime = now;
        onUpdate();
      },
      onError: (_) => onError(),
      cancelOnError: true,
    );
  }

  void dispose() {
    _subscription?.cancel();
  }
}
