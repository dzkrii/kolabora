import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;

class DateFormatter {
  DateFormatter._();

  static final _dateFormat = DateFormat('d MMM yyyy', 'id_ID');
  static final _shortDateFormat = DateFormat('d MMM', 'id_ID');

  static String formatDate(DateTime date) => _dateFormat.format(date);
  static String formatShort(DateTime date) => _shortDateFormat.format(date);

  static String timeAgo(DateTime date) => timeago.format(date, locale: 'id');

  static String deadlineLabel(DateTime deadline) {
    final now = DateTime.now();
    if (deadline.isBefore(now)) return 'Kedaluwarsa';
    final diff = deadline.difference(now).inDays;
    if (diff == 0) return 'Hari ini';
    if (diff == 1) return 'Besok';
    return '$diff hari lagi';
  }

  static bool isExpired(DateTime deadline) {
    return deadline.isBefore(DateTime.now());
  }
}
