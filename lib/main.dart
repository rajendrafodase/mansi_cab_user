import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:mansi_cab_user/gt_export.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setBuildEnvironment(Environment.dev);
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  // final googleAuthService = GoogleAuthService();
  //
  // await googleAuthService.initialize();

  reSetupLocator(); // store file register
  Logger.init(kReleaseMode ? LogMode.live : LogMode.debug);
  await SecurePreferences.instance.initPreferences();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: Context().navigatorKey,
      title: 'LeaRGn',
      theme: GTAppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}