import 'package:intl/intl.dart';

String formatDateTime(
  String? dateTimeStr,
  String formatter, {
  String type = '',
}) {
  if (dateTimeStr == null || dateTimeStr.isEmpty) return "-";

  try {
    // Parse API date (UTC or local depending on backend)
    final dateTime = DateTime.parse(dateTimeStr).toLocal();

    // Format -> dd/MM/yyyy hh:mm a (e.g. 07/09/2025 02:00 PM)
    final formatted = DateFormat(formatter).format(dateTime);

    return "$formatted $type"; // append IST
  } catch (e) {
    return "-";
  }
}
