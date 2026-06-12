import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class PlatformUtils {
  PlatformUtils._();

  static bool? _isTv;

  static bool get isMobile => Platform.isAndroid || Platform.isIOS;
  static bool get isAndroid => Platform.isAndroid;
  static bool get isIOS => Platform.isIOS;

  static Future<bool> get isTv async {
    if (_isTv != null) return _isTv!;
    if (!Platform.isAndroid) {
      _isTv = false;
      return false;
    }
    try {
      const channel = MethodChannel('com.isanf.isanf_tv/platform');
      _isTv = await channel.invokeMethod<bool>('isTv') ?? false;
    } catch (_) {
      _isTv = false;
    }
    return _isTv!;
  }

  static bool get isDesktop =>
      Platform.isWindows || Platform.isMacOS || Platform.isLinux;

  static String get platformName {
    if (Platform.isAndroid) return 'android';
    if (Platform.isIOS) return 'ios';
    if (Platform.isWindows) return 'windows';
    if (Platform.isMacOS) return 'macos';
    if (Platform.isLinux) return 'linux';
    return 'unknown';
  }
}
