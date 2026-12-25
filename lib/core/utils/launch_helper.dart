import 'package:url_launcher/url_launcher.dart';


class LaunchHelper {
  LaunchHelper._();

  static Future<void> launchUrlExternal(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception("Could not launch $url");
    }
  }

  static Future<void> callNumber(String phone) async {
    final Uri uri = Uri.parse("tel:$phone");
    await launchUrl(uri);
  }

  static Future<void> sendMessage(String phone) async {
    final Uri uri = Uri.parse("sms:$phone");
    await launchUrl(uri);
  }
}