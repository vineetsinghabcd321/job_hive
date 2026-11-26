class DateHelper {
  static String formatPostedDate(int timestamp) {
    if (timestamp <= 0) return 'Date unavailable';

    final milliseconds = timestamp < 1000000000000
        ? timestamp * 1000
        : timestamp;

    final date = DateTime.fromMillisecondsSinceEpoch(milliseconds);

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}
