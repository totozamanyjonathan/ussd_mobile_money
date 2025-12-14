import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'ussd_mobile_money_method_channel.dart';

abstract class UssdMobileMoneyPlatform extends PlatformInterface {
  /// Constructs a UssdMobileMoneyPlatform.
  UssdMobileMoneyPlatform() : super(token: _token);

  static final Object _token = Object();

  static UssdMobileMoneyPlatform _instance = MethodChannelUssdMobileMoney();

  /// The default instance of [UssdMobileMoneyPlatform] to use.
  ///
  /// Defaults to [MethodChannelUssdMobileMoney].
  static UssdMobileMoneyPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [UssdMobileMoneyPlatform] when
  /// they register themselves.
  static set instance(UssdMobileMoneyPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<void> launchUssd(String ussdCode) {
    throw UnimplementedError('launchUssd() has not been implemented.');
  }
}
