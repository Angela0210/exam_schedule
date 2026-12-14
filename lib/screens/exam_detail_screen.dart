import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();

    String date =
        '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}';
    String time =
        '${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}';

    // пресметка колку време остана до испитот
    String timeLeft = '';
    bool isPast = exam.dateTime.isBefore(now);
    if (isPast) {
      timeLeft = 'Испитот е поминат';
    } else {
      Duration diff = exam.dateTime.difference(now);
      int days = diff.inDays;
      int hours = diff.inHours % 24;
      timeLeft = '$days дена, $hours часа';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.book, size: 28),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    exam.subjectName,
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Icon(Icons.calendar_today),
                const SizedBox(width: 10),
                Text('Датум: $date', style: const TextStyle(fontSize: 18)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.access_time),
                const SizedBox(width: 10),
                Text('Време: $time', style: const TextStyle(fontSize: 18)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.room),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Простории: ${exam.rooms.join(', ')}',
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            // time left box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isPast ? Colors.grey[300] : Colors.green[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      isPast ? timeLeft : 'Преостанато време: $timeLeft',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
