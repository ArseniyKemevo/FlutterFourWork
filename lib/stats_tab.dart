import 'package:flutter/material.dart';
import 'package:four_practic_work/models.dart';

class StatsTab extends StatelessWidget {
  final int correctCount;
  final int wrongCount;
  final List<QuizHistoryItem> history;
  final VoidCallback onReset;

  const StatsTab({
    super.key,
    required this.correctCount,
    required this.wrongCount,
    required this.history,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final total = correctCount + wrongCount;
    final percent = total == 0 ? 0 : ((correctCount / total) * 100).round();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Твои результаты', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text('Всего вопросов: $total'),
                Text('Угадано: $correctCount'),
                Text('Ошибок: $wrongCount'),
                Text('Точность: $percent%'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: total == 0 ? null : onReset,
                  child: const Text('Сбросить статистику'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text('История ответов', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (history.isEmpty)
          const Text('Пока нет ответов')
        else
          ...history.map(
            (item) => Card(
              child: ListTile(
                leading: Icon(
                  item.isCorrect ? Icons.check_circle : Icons.cancel,
                  color: item.isCorrect ? Colors.greenAccent : const Color(0xFFFF1744),
                ),
                title: Text(item.question),
                subtitle: Text('Твой ответ: ${item.userAnswer}\nПравильный: ${item.correctAnswer}'),
              ),
            ),
          ),
      ],
    );
  }
}
