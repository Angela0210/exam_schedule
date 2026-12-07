import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // check if the exam is in the past
    bool isPast = exam.dateTime.isBefore(DateTime.now());

    // форматирање на датум и време
    String date =
        '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}';
    String time =
        '${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Card(
      color: isPast ? Colors.grey[300] : Colors.lightBlue[50],
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subjectName,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isPast ? Colors.grey[700] : Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 18),
                  const SizedBox(width: 5),
                  Text(date),
                  const SizedBox(width: 20),
                  const Icon(Icons.access_time, size: 18),
                  const SizedBox(width: 5),
                  Text(time),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  const Icon(Icons.room, size: 18),
                  const SizedBox(width: 5),
                  Expanded(child: Text(exam.rooms.join(', '))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
