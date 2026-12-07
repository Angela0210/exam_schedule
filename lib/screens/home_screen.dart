import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // листа со испити
    List<Exam> exams = [
      Exam(
        subjectName: 'Веб програмирање',
        dateTime: DateTime(2027, 1, 19, 9, 0),
        rooms: ['Лаб 215', 'Лаб 200в'],
      ),
      Exam(
        subjectName: 'Оперативни системи',
        dateTime: DateTime(2026, 11, 18, 13, 30),
        rooms: ['Б1', 'Б2'],
      ),
      Exam(
        subjectName: 'Бази на податоци',
        dateTime: DateTime(2027, 1, 12, 10, 0),
        rooms: ['АМФ ФИНКИ', '117'],
      ),
      Exam(
        subjectName: 'Мобилни информациски системи',
        dateTime: DateTime(2027, 1, 26, 8, 0),
        rooms: ['Лаб 138'],
      ),
      Exam(
        subjectName: 'Структурно програмирање',
        dateTime: DateTime(2026, 11, 10, 9, 0),
        rooms: ['Лаб 2', 'Лаб 3', 'Лаб 12'],
      ),
      Exam(
        subjectName: 'Дискретна математика',
        dateTime: DateTime(2026, 11, 25, 12, 0),
        rooms: ['Б3.2'],
      ),
      Exam(
        subjectName: 'Алгоритми и податочни структури',
        dateTime: DateTime(2026, 12, 2, 15, 0),
        rooms: ['Лаб 215', 'Лаб 13'],
      ),
      Exam(
        subjectName: 'Компјутерски мрежи и безбедност',
        dateTime: DateTime(2027, 1, 15, 11, 30),
        rooms: ['223', '225'],
      ),
      Exam(
        subjectName: 'Софтверско инженерство',
        dateTime: DateTime(2027, 1, 22, 14, 0),
        rooms: ['АМФ МФ'],
      ),
      Exam(
        subjectName: 'Вештачка интелигенција',
        dateTime: DateTime(2027, 1, 29, 10, 30),
        rooms: ['Лаб 117', 'Б2.2'],
      ),
      Exam(
        subjectName: 'Објектно ориентирано програмирање',
        dateTime: DateTime(2027, 2, 2, 9, 0),
        rooms: ['Лаб 200аб'],
      ),
    ];

    // sort by date
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 216118'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: exams.length,
              itemBuilder: (context, index) {
                return ExamCard(
                  exam: exams[index],
                  onTap: () {
                    // отвори детали за испитот
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ExamDetailScreen(exam: exams[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          // badge со вкупен број на испити
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Вкупно испити: ${exams.length}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
