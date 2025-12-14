import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'ussd_mobile_money_platform_interface.dart';

/// An implementation of [UssdMobileMoneyPlatform] that uses method channels.
class MethodChannelUssdMobileMoney extends UssdMobileMoneyPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('ussd_mobile_money');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }

  @override
  Future<void> launchUssd(String ussdCode) async {
    await methodChannel.invokeMethod<void>('launchUssd', {
      'ussdCode': ussdCode,
    });
  }
}
