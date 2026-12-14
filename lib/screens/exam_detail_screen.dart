import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final accentColor = isPast ? Colors.grey.shade700 : Colors.green.shade800;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            exam.subjectName,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: const Text('Датум'),
                  subtitle: Text(formatDate(exam.dateTime)),
                ),
                ListTile(
                  leading: const Icon(Icons.access_time),
                  title: const Text('Време'),
                  subtitle: Text(formatTime(exam.dateTime)),
                ),
                ListTile(
                  leading: const Icon(Icons.meeting_room),
                  title: const Text('Простории'),
                  subtitle: Text(exam.rooms.join(', ')),
                ),
                ListTile(
                  leading: Icon(
                    isPast ? Icons.check_circle : Icons.upcoming,
                    color: accentColor,
                  ),
                  title: const Text('Статус'),
                  subtitle: Text(isPast ? 'Поминат испит' : 'Претстоен испит'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: isPast ? Colors.grey.shade300 : Colors.green.shade50,
            child: ListTile(
              leading: Icon(Icons.hourglass_bottom, color: accentColor),
              title: const Text('Преостанато време'),
              subtitle: Text(
                formatTimeRemaining(exam.dateTime),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: accentColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
