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
        subjectName: 'Калкулус',
        dateTime: DateTime(2026, 11, 20, 12, 0),
        rooms: ['Б1'],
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
        subjectName: 'Бизнис и менаџмент',
        dateTime: DateTime(2026, 12, 4, 10, 0),
        rooms: ['АМФ МФ', '315'],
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
        subjectName: 'Интернет технологии',
        dateTime: DateTime(2027, 1, 21, 13, 0),
        rooms: ['Лаб 2', 'Лаб 3'],
      ),
      Exam(
        subjectName: 'Дизајн на интеракција човек-компјутер',
        dateTime: DateTime(2027, 1, 28, 9, 30),
        rooms: ['Б2.2'],
      ),
      Exam(
        subjectName: 'Објектно ориентирано програмирање',
        dateTime: DateTime(2027, 2, 2, 9, 0),
        rooms: ['Лаб 200аб'],
      ),
    ];

    // ги средувам испитите по датум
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
