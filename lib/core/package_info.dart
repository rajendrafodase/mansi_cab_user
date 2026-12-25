import 'package:package_info_plus/package_info_plus.dart';

class AppInfoHelper {
  static Future<String> getAppVersionText() async {
    final info = await PackageInfo.fromPlatform();

    return "v${info.version}(${info.buildNumber})"; // example: 1.0.5+3 (dev)
  }
}