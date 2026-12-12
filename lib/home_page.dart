import 'package:flutter/material.dart';
import 'package:four_practic_work/di.dart';
import 'package:four_practic_work/fun_tab.dart';
import 'package:four_practic_work/models.dart';
import 'package:four_practic_work/quiz_tab.dart';
import 'package:four_practic_work/stats_tab.dart';
import 'package:four_practic_work/token_interceptor.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TokenInterceptor tokenInterceptor = getIt<TokenInterceptor>();

  int currentTab = 0;
  int correctCount = 0;
  int wrongCount = 0;
  final List<QuizHistoryItem> history = [];

  void addHistory(QuizHistoryItem item) {
    setState(() {
      if (item.isCorrect) {
        correctCount++;
      } else {
        wrongCount++;
      }
      history.insert(0, item);
    });
  }

  void resetStats() {
    setState(() {
      correctCount = 0;
      wrongCount = 0;
      history.clear();
    });
  }

  void openKeyDialog() {
    final controller = TextEditingController(text: tokenInterceptor.apiKey);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('API ключ'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: 'X-Api-Key'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Отмена'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() => tokenInterceptor.apiKey = controller.text.trim());
                Navigator.pop(context);
              },
              child: const Text('Сохранить'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final titles = ['ВИКТОРИНА', 'ШУТКИ И ФАКТЫ', 'СТАТИСТИКА'];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[currentTab], style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(
              Icons.key,
              color: tokenInterceptor.apiKey.isEmpty ? Colors.orange : Colors.green,
            ),
            onPressed: openKeyDialog,
          ),
        ],
      ),
      body: IndexedStack(
        index: currentTab,
        children: [
          QuizTab(
            correctCount: correctCount,
            wrongCount: wrongCount,
            onAnswered: addHistory,
          ),
          const FunTab(),
          StatsTab(
            correctCount: correctCount,
            wrongCount: wrongCount,
            history: history,
            onReset: resetStats,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentTab,
        onTap: (index) => setState(() => currentTab = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Викторина'),
          BottomNavigationBarItem(icon: Icon(Icons.sentiment_very_satisfied), label: 'Шутки и факты'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Статистика'),
        ],
      ),
    );
  }
}
