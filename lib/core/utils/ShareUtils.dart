import 'dart:io';
import 'package:mansi_cab_user/gt_export.dart';
import 'package:flutter/services.dart';


class ShareUtils {
  static Future<void> shareQuestion({
    required String questionTitle,
    String? questionDescription,
  }) async {
    const androidLink =
        'https://play.google.com/store/apps/details?id=com.leaRGn.app';

    const iosLink =
        'https://apps.apple.com/app/your-app-id';

    const webLink =
        'https://leargn.com';

    final String shareText = '''
📚 LeaRGn

❓ Question:
$questionTitle

${questionDescription != null && questionDescription.trim().isNotEmpty
        ? '📝 Description:\n$questionDescription\n'
        : ''}

Learn and share knowledge with LeaRGn.

📱 Android:
$androidLink

🍎 iOS:
$iosLink

🌐 Web:
$webLink
''';

    // App icon
    final byteData = await rootBundle.load(
      GTImage.aiImage,
    );

    final directory = await getTemporaryDirectory();

    final iconFile = File(
      '${directory.path}/leargn_icon.png',
    );

    await iconFile.writeAsBytes(
      byteData.buffer.asUint8List(),
    );

    await SharePlus.instance.share(
      ShareParams(
        text: shareText,
        subject: 'LeaRGn App',

        files: [
          XFile(iconFile.path),
        ],
      ),
    );
  }
}