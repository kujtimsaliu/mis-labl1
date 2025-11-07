class Exam {
  final String subject;
  final DateTime dateTime;
  final List<String> rooms;

  Exam({
    required this.subject,
    required this.dateTime,
    required this.rooms,
  });

  bool get isPast => dateTime.isBefore(DateTime.now());

  String getTimeRemaining() {
    final now = DateTime.now();
    final difference = dateTime.difference(now);

    if (difference.isNegative) {
      return 'Exam has passed';
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return '$days days, $hours hours';
  }
}
