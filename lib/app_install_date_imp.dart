import 'dart:async';

import 'package:flutter/services.dart';

/// Flutter plugin to get the installation date of the application.
///
/// Example:
/// ```dart
/// try {
///   final installDate = await AppInstallDate().installDate;
///   print(installDate);
/// } on FailedToGetInstallDateException catch (e) {
///   print('Failed: $e');
/// }
/// ```
class AppInstallDate {
  const AppInstallDate._();

  factory AppInstallDate() => _instance;

  static const AppInstallDate _instance = AppInstallDate._();

  static const MethodChannel _channel = MethodChannel('app_install_date');

  /// Returns the installation date of the application.
  ///
  /// - **Android**: uses `PackageManager.firstInstallTime`.
  /// - **iOS / macOS**: uses the bundle directory creation date, which is the
  ///   standard approach for determining install date on Apple platforms.
  ///   Note: this date resets on a clean reinstall but persists across updates.
  Future<DateTime> get installDate async {
    final int? installDateInMs = await _channel.invokeMethod<int>('getInstallDate');
    if (installDateInMs == null) {
      throw const FailedToGetInstallDateException('Install time received from platform is null');
    }
    return DateTime.fromMillisecondsSinceEpoch(installDateInMs);
  }
}

/// Thrown when the platform fails to return a valid install date.
class FailedToGetInstallDateException implements Exception {
  const FailedToGetInstallDateException(this.reason);

  final String reason;

  @override
  String toString() => 'FailedToGetInstallDateException: $reason';
}
