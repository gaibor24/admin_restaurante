import 'package:intl/intl.dart';

class StringsUtils {
  static String formatPrice(double price) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    return '\$${formatter.format(price)}';
  }

  static String formatDate(String isoDate) {
    final date = DateTime.parse(isoDate).toLocal();
    return "${date.day.toString().padLeft(2, '0')}/"
        "${date.month.toString().padLeft(2, '0')}/"
        "${date.year}";
  }

  static String formatTime(String isoDate) {
    final date = DateTime.parse(isoDate).toLocal();

    int hour = date.hour;
    final minute = date.minute.toString().padLeft(2, '0');

    final period = hour >= 12 ? "PM" : "AM";

    if (hour == 0) {
      hour = 12;
    } else if (hour > 12) {
      hour = hour - 12;
    }

    final hourStr = hour.toString().padLeft(2, '0');

    return "$hourStr:$minute $period";
  }
}
