import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  final String studentIndex = "193240";

  final List<Exam> exams = [
    Exam(
      subjectName: "Математика 1",
      dateTime: DateTime(2025, 11, 15, 9, 45),
      rooms: ["Лабораторија 138"],
    ),
    Exam(
      subjectName: "Структурно програмирање",
      dateTime: DateTime(2025, 11, 19, 10, 30),
      rooms: ["Лабораторија 12"],
    ),
    Exam(
      subjectName: "Алгоритмни и податочни структури",
      dateTime: DateTime(2025, 11, 16, 11, 20),
      rooms: ["Лабораторија 137"],
    ),
    Exam(
      subjectName: "Бази на податоци",
      dateTime: DateTime(2025, 11, 18, 13, 50),
      rooms: ["Лабораторија 13"],
    ),
    Exam(
      subjectName: "Мобилни апликации",
      dateTime: DateTime(2025, 11, 20, 9, 15),
      rooms: ["Лабораторија 200аб"],
    ),
    Exam(
      subjectName: "Компјутерски мрежи и безбедност",
      dateTime: DateTime(2025, 11, 22, 8, 0),
      rooms: ["Лабораторија 200в"],
    ),
    Exam(
      subjectName: "Информациски системи",
      dateTime: DateTime(2025, 11, 24, 10, 25),
      rooms: ["Лабораторија 215"],
    ),
    Exam(
      subjectName: "Софтверско Инженерство",
      dateTime: DateTime(2025, 11, 26, 9, 30),
      rooms: ["Лабораторија 1"],
    ),
    Exam(
      subjectName: "Вештачка интелигенција",
      dateTime: DateTime(2025, 11, 28, 11, 45),
      rooms: ["Лабораторија 2"],
    ),
    Exam(
      subjectName: "Веб програмирање",
      dateTime: DateTime(2025, 11, 14, 12, 0),
      rooms: ["Лабораторија 117"],
    ),
  ];

  ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return Scaffold(
      appBar: AppBar(title: Text("Распоред за испити - $studentIndex")),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExamDetailScreen(exam: exam),
                ),
              );
            },
            child: ExamCard(exam: exam),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.blue.shade50,
        child: Text(
          "Вкупно испити: ${exams.length}",
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
