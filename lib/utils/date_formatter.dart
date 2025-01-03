import 'package:intl/intl.dart';

/// Utility class to handle date formatting throughout the app
class DateFormatter {
  // Private constructor to prevent instantiation
  DateFormatter._();

  // Date formatters
  static final DateFormat _shortDateFormat = DateFormat('dd/MM/yyyy');
  static final DateFormat _longDateFormat = DateFormat('MMMM dd, yyyy');
  static final DateFormat _monthYearFormat = DateFormat('MMMM yyyy');
  static final DateFormat _timeFormat = DateFormat('HH:mm');
  static final DateFormat _dateTimeFormat = DateFormat('dd/MM/yyyy HH:mm');
  static final DateFormat _dayFormat = DateFormat('EEEE');
  static final DateFormat _shortDayFormat = DateFormat('EEE');

  /// Format date to short format (dd/mm/yyyy)
  static String format(DateTime date) {
    return _shortDateFormat.format(date);
  }

  /// Format date to long format (Month dd, yyyy)
  static String formatLong(DateTime date) {
    return _longDateFormat.format(date);
  }

  /// Format date to month and year (Month yyyy)
  static String formatMonthYear(DateTime date) {
    return _monthYearFormat.format(date);
  }

  /// Format time (HH:mm)
  static String formatTime(DateTime date) {
    return _timeFormat.format(date);
  }

  /// Format date and time (dd/mm/yyyy HH:mm)
  static String formatDateTime(DateTime date) {
    return _dateTimeFormat.format(date);
  }

  /// Format to day name (Monday, Tuesday, etc.)
  static String formatDay(DateTime date) {
    return _dayFormat.format(date);
  }

  /// Format to short day name (Mon, Tue, etc.)
  static String formatShortDay(DateTime date) {
    return _shortDayFormat.format(date);
  }

  /// Get relative time (e.g., "2 hours ago", "Yesterday", etc.)
  static String getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} years ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} months ago';
    } else if (difference.inDays > 7) {
      return '${(difference.inDays / 7).floor()} weeks ago';
    } else if (difference.inDays > 0) {
      return difference.inDays == 1 ? 'Yesterday' : '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }

  /// Get date range string (e.g., "Jan 1 - Jan 31, 2024")
  static String formatDateRange(DateTime start, DateTime end) {
    if (start.year == end.year) {
      if (start.month == end.month) {
        return '${DateFormat('MMM d').format(start)} - ${DateFormat('d, y').format(end)}';
      }
      return '${DateFormat('MMM d').format(start)} - ${DateFormat('MMM d, y').format(end)}';
    }
    return '${DateFormat('MMM d, y').format(start)} - ${DateFormat('MMM d, y').format(end)}';
  }

  /// Format for budget period
  static String formatBudgetPeriod(DateTime date) {
    return _monthYearFormat.format(date);
  }

  /// Get start of month
  static DateTime getStartOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  /// Get end of month
  static DateTime getEndOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0);
  }

  /// Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }

  /// Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year && 
           date.month == yesterday.month && 
           date.day == yesterday.day;
  }

  /// Get formatted date for transaction list
  static String getTransactionDate(DateTime date) {
    if (isToday(date)) {
      return 'Today';
    } else if (isYesterday(date)) {
      return 'Yesterday';
    } else {
      return format(date);
    }
  }

  /// Parse date from string (dd/mm/yyyy)
  static DateTime? parse(String date) {
    try {
      return _shortDateFormat.parse(date);
    } catch (e) {
      return null;
    }
  }

  /// Get week range string (e.g., "Week 1, January 2024")
  static String getWeekRange(DateTime date) {
    final firstDayOfYear = DateTime(date.year, 1, 1);
    final weekNumber = ((date.difference(firstDayOfYear).inDays) / 7).ceil();
    return 'Week $weekNumber, ${DateFormat('MMMM yyyy').format(date)}';
  }
}