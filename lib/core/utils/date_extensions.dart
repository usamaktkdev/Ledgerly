import 'package:intl/intl.dart';

/// Extension methods for the DateTime class to easily format dates in the UI.
///
/// Extensions allow us to call `.toFormattedDateString()` directly on any DateTime object.
/// This makes the UI code much cleaner and easier to read.
extension DateExtensions on DateTime {
  /// Returns a short date string.
  /// Example: "Oct 15, 2023"
  String toShortDateString() {
    return DateFormat.yMMMd().format(this);
  }

  /// Returns a full date and time string.
  /// Example: "October 15, 2023 at 10:30 AM"
  String toFullDateTimeString() {
    return DateFormat.yMMMMd().add_jm().format(this);
  }

  /// Checks if this date is today.
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Checks if this date is yesterday.
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// Returns a friendly string ("Today", "Yesterday", or "Oct 15, 2023")
  String toFriendlyDateString() {
    if (isToday) {
      return "Today";
    } else if (isYesterday) {
      return "Yesterday";
    } else {
      return toShortDateString();
    }
  }
}
