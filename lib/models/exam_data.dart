import 'exam.dart';

class ExamData {
  static List<Exam> getExams() {
    final now = DateTime.now();

    return [
      Exam(
        subject: 'Data Structures',
        dateTime: DateTime(now.year, now.month, now.day - 1, 9, 0),
        rooms: ['Room 101', 'Room 102'],
      ),
      Exam(
        subject: 'Algorithms',
        dateTime: DateTime(now.year, now.month, now.day - 2, 14, 0),
        rooms: ['Room 203'],
      ),
      Exam(
        subject: 'Medium and communications',
        dateTime: DateTime(now.year, now.month, now.day + 7, 9, 0),
        rooms: ['Room 305'],
      ),
      Exam(
        subject: 'Software Engineering',
        dateTime: DateTime(now.year, now.month, now.day + 10, 11, 0),
        rooms: ['Room 201', 'Room 202'],
      ),
      Exam(
        subject: 'Operating Systems',
        dateTime: DateTime(now.year, now.month, now.day + 12, 15, 30),
        rooms: ['Lab C'],
      ),
      Exam(
        subject: 'Database',
        dateTime: DateTime(now.year, now.month, now.day + 15, 10, 0),
        rooms: ['Room 400'],
      ),
      Exam(
        subject: 'Web Programming',
        dateTime: DateTime(now.year, now.month, now.day + 18, 14, 0),
        rooms: ['Room 302', 'Room 303'],
      ),
      Exam(
        subject: 'Philosophy',
        dateTime: DateTime(now.year, now.month, now.day + 21, 9, 30),
        rooms: ['Room 501'],
      ),
      Exam(
        subject: 'Video Games Development',
        dateTime: DateTime(now.year, now.month, now.day + 30, 13, 30),
        rooms: ['Room 404'],
      ),
      Exam(
        subject: 'Advanced Programming',
        dateTime: DateTime(now.year, now.month, now.day + 35, 11, 30),
        rooms: ['Room 205'],
      ),
    ];
  }

  static List<Exam> getSortedExams() {
    final exams = getExams();
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return exams;
  }
}
