import 'package:intl/intl.dart';

class FiDateFormatter {
  static String todayFull() =>
      DateFormat('EEEE, MMMM d, yyyy').format(DateTime.now());

  static String monthYear(String? iso) {
    if (iso == null || iso.trim().isEmpty) return '';
    final dt = DateTime.tryParse(iso.trim());
    if (dt == null) return '';
    return DateFormat('MMMM yyyy').format(dt);
  }
}