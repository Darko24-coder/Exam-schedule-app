import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    bool isPast = exam.dateTime.isBefore(DateTime.now());

    return Card(
      color: isPast ? Colors.grey.shade200 : Colors.green.shade50,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        leading: Icon(Icons.calendar_today, color: isPast ? Colors.grey : Colors.green),
        title: Text(exam.subjectName, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("📅 ${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}  ⏰ ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}"),
            Text("🏫 Простории: ${exam.rooms.join(', ')}"),
          ],
        ),
      ),
    );
  }
}