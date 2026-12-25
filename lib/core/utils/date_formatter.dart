import 'package:intl/intl.dart';

class DateFormatter {
  static String formatWithSuffix(String? dateString) {
    // ✅ handle null or empty string safely
    if (dateString == null || dateString.isEmpty) {
      return 'N/A';
    }

    try {
      // ✅ handle different possible formats
      DateTime date =
          DateTime.tryParse(dateString) ??
          DateFormat("yyyy-MM-dd HH:mm:ss").parse(dateString);

      final day = date.day;
      final month = DateFormat('MMM').format(date);
      final year = DateFormat('yy').format(date);
      final time = DateFormat('hh:mm a').format(date);

      String suffix = _getDaySuffix(day);
      return '$day$suffix $month $year, $time';
    } catch (e) {
      // ✅ fallback in case of invalid format
      return 'Invalid date';
    }
  }

  static String _getDaySuffix(int day) {
    if (day >= 11 && day <= 13) return 'th';
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }


  String getJoinedDays(String? date) {
    if (date == null || date.isEmpty) return "";

    final joinedDate = DateTime.parse(date);
    final days = DateTime.now().difference(joinedDate).inDays;

    if (days == 0) {
      return "Joined Today";
    } else if (days == 1) {
      return "Joined 1 day ago";
    } else {
      return "Joined $days days ago";
    }
  }

  String getPostedDays(String? date) {
    if (date == null || date.isEmpty) return "";

    final joinedDate = DateTime.parse(date);
    final days = DateTime.now().difference(joinedDate).inDays;

    if (days == 0) {
      return "Posted Today";
    } else if (days == 1) {
      return "1 day ago";
    } else {
      return "$days days ago";
    }
  }

  String formatTime(String time) {
    try {
      final parsedTime = DateFormat('HH:mm:ss').parse(time);
      return DateFormat('hh:mm a').format(parsedTime);
    } catch (e) {
      return time;
    }
  }
}
