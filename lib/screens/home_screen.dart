import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../models/exam_data.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final String indexNumber;

  const HomeScreen({
    super.key,
    required this.indexNumber,
  });

  @override
  Widget build(BuildContext context) {
    final exams = ExamData.getSortedExams();

    return Scaffold(
      appBar: AppBar(
        title: Text('Exam Schedule - $indexNumber'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 2,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: exams.isEmpty
                ? const Center(
                    child: Text('No exams scheduled'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: exams.length,
                    itemBuilder: (context, index) {
                      final exam = exams[index];
                      return ExamCard(
                        exam: exam,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ExamDetailScreen(exam: exam),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
          _buildExamCountBadge(exams.length),
        ],
      ),
    );
  }

  Widget _buildExamCountBadge(int totalExams) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade700,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.event_note,
              color: Colors.blue.shade700,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Total Exams: $totalExams',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
