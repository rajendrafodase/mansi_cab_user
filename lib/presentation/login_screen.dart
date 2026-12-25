import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            GTRegularText(fontSize: GTSize.fontSize16,text: 'Hi Rajendra How are You',),
            GTBoldText(fontSize: GTSize.fontSize16,text: 'Hi Rajendra How are You',),
            GTMediumText(fontSize: GTSize.fontSize16,text: 'Hi Rajendra How are You',),
            GTLightText(fontSize: GTSize.fontSize16,text: 'Hi Rajendra How are You',),

          ],
        ),
      ),
    );
  }
}
