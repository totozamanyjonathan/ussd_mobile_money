# ussd_mobile_money

A Flutter plugin to launch USSD codes (mobile money/payment flows) from Dart.

This plugin provides a simple API to execute USSD codes via platform-specific
implementations using a method channel. It also includes a reusable UI
`USSDButtonWidget` for quick integration in your Flutter apps.

## Features
- Launch USSD codes from Dart: `launchUssd(String ussdCode)`
- Query platform version: `getPlatformVersion()`
- A customizable `USSDButtonWidget` for in-app actions

## Installation
Add the plugin to your app's `pubspec.yaml` (use the latest published
version or a local path during development):

dependencies:
	ussd_mobile_money: ^<latest_version>

See the `example/` folder for a working sample app.

## Quick Usage
Import and call the API from your Flutter code:

```dart
import 'package:ussd_mobile_money/ussd_mobile_money.dart';

final ussd = UssdMobileMoney();

// Launch a USSD code (example: check balance or trigger payment)
await ussd.launchUssd('*123#');

// Get platform version
final version = await ussd.getPlatformVersion();
print('Platform version: $version');
```

### Using the provided button widget
```dart
import 'package:flutter/material.dart';
import 'package:ussd_mobile_money/ussd_mobile_money.dart';
import 'package:ussd_mobile_money/widgets/ussd_button_widget.dart';

USSDButtonWidget(
	title: 'Pay with USSD',
	color: Colors.green,
	onTap: () async {
		await UssdMobileMoney().launchUssd('*123#');
	},
)
```

`USSDButtonWidget` constructor:
- `onTap`: required callback when the button is pressed
- `title`: displayed text
- `color`: background color

## Platform integration
This package uses a method channel named `ussd_mobile_money`. The platform
interface is exposed by `UssdMobileMoneyPlatform` (defaults to a
`MethodChannelUssdMobileMoney` implementation). Platform authors should
implement and register their own `UssdMobileMoneyPlatform` subclass and
implement at least the `launchUssd` and `getPlatformVersion` methods.

Native method names invoked from Dart:
- `getPlatformVersion` -> returns a `String?`
- `launchUssd` -> payload: `{ 'ussdCode': String }

See `lib/ussd_mobile_money_platform_interface.dart` and
`lib/ussd_mobile_money_method_channel.dart` for the platform API surface.

## Example
Open the `example/` folder in this repository to run a sample app demonstrating
how to call the API and use the widget.

## Contributing
Contributions welcome — please open issues or PRs. Follow the existing
project style and add tests where appropriate.

## License
This project is licensed under the terms in the `LICENSE` file.