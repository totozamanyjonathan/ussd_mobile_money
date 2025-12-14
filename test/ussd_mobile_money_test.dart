import 'package:flutter_test/flutter_test.dart';
import 'package:ussd_mobile_money/ussd_mobile_money.dart';
import 'package:ussd_mobile_money/ussd_mobile_money_platform_interface.dart';
import 'package:ussd_mobile_money/ussd_mobile_money_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockUssdMobileMoneyPlatform
    with MockPlatformInterfaceMixin
    implements UssdMobileMoneyPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<void> launchUssd(String ussdCode) {
    // TODO: implement launchUssd
    throw UnimplementedError();
  }
}

void main() {
  final UssdMobileMoneyPlatform initialPlatform =
      UssdMobileMoneyPlatform.instance;

  test('$MethodChannelUssdMobileMoney is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelUssdMobileMoney>());
  });

  test('getPlatformVersion', () async {
    UssdMobileMoney ussdMobileMoneyPlugin = UssdMobileMoney();
    MockUssdMobileMoneyPlatform fakePlatform = MockUssdMobileMoneyPlatform();
    UssdMobileMoneyPlatform.instance = fakePlatform;

    expect(await ussdMobileMoneyPlugin.getPlatformVersion(), '42');
  });
}
