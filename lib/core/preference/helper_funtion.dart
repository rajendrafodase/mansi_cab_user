import 'package:shared_preferences/shared_preferences.dart';

const String showcaseTimeKey = 'last_showcase_time';

Future<bool> shouldShowShowcase() async {
  final prefs = await SharedPreferences.getInstance();
  final lastTime = prefs.getInt(showcaseTimeKey);

  if (lastTime == null) return true;

  final lastDate = DateTime.fromMillisecondsSinceEpoch(lastTime);
  final difference = DateTime.now().difference(lastDate).inDays;

  return difference >= 6;
}

Future<void> saveShowcaseTime() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt(
    showcaseTimeKey,
    DateTime.now().millisecondsSinceEpoch,
  );
}
