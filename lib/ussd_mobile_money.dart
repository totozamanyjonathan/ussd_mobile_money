import 'ussd_mobile_money_platform_interface.dart';

class UssdMobileMoney {
  Future<String?> getPlatformVersion() {
    return UssdMobileMoneyPlatform.instance.getPlatformVersion();
  }

  Future<void> launchUssd(String ussdCode) {
    return UssdMobileMoneyPlatform.instance.launchUssd(ussdCode);
  }
}
