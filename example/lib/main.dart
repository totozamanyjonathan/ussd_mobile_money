import 'package:flutter/material.dart';
import 'dart:async';

import 'package:permission_handler/permission_handler.dart';
import 'package:ussd_mobile_money/ussd_mobile_money.dart';
import 'package:ussd_mobile_money/widgets/ussd_button_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isPermitted = false;
  final _ussdMobileMoneyPlugin = UssdMobileMoney();

  @override
  void initState() {
    super.initState();
    getPermissions();
  }

  // Get Permissions
  Future<void> getPermissions() async {
    await Permission.phone.request().isGranted
        ? setState(() {
            isPermitted = true;
          })
        : setState(() {
            isPermitted = false;
          });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('USSD Mobile Money Example')),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 25.0,
            children: [
              if (isPermitted) ...[
                USSDButtonWidget(
                  onTap: () async {
                    await _ussdMobileMoneyPlugin.launchUssd("#111*1#");
                  },
                  title: "MVola",
                  color: Colors.green.shade800,
                ),
                USSDButtonWidget(
                  onTap: () async {
                    await _ussdMobileMoneyPlugin.launchUssd("#111*1#");
                  },
                  title: "Orange Money",
                  color: Colors.orange.shade800,
                ),
                USSDButtonWidget(
                  onTap: () async {
                    await _ussdMobileMoneyPlugin.launchUssd("#111*1#");
                  },
                  title: "Airtel Money",
                  color: Colors.red,
                ),
              ] else ...[
                TextButton(
                  onPressed: () async {
                    await getPermissions();
                  },
                  child: Text("Grant Permission"),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
