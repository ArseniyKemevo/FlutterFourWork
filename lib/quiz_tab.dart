import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:four_practic_work/api_service.dart';
import 'package:four_practic_work/di.dart';
import 'package:four_practic_work/models.dart';

class QuizTab extends StatefulWidget {
  final int correctCount;
  final int wrongCount;
  final void Function(QuizHistoryItem item) onAnswered;

  const QuizTab({
    super.key,
    required this.correctCount,
    required this.wrongCount,
    required this.onAnswered,
  });

  @override
  State<QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<QuizTab> {
  final ApiService api = getIt<ApiService>();
  final TextEditingController answerController = TextEditingController();

  QuizQuestion? question;
  bool isLoading = false;
  bool isAnswered = false;
  bool? lastResult;
  String? errorText;

  @override
  void dispose() {
    answerController.dispose();
    super.dispose();
  }

  Future<void> loadQuestion() async {
    setState(() {
      isLoading = true;
      errorText = null;
      isAnswered = false;
      lastResult = null;
      answerController.clear();
    });

    try {
      final result = await api.getQuestion();
      setState(() => question = result);
    } on DioException catch (e) {
      setState(() => errorText = 'Ошибка сети (${e.response?.statusCode ?? ''}): ${e.message}');
    } catch (e) {
      setState(() => errorText = 'Ошибка: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  void checkAnswer() {
    if (question == null || isAnswered) return;

    final userText = answerController.text.trim();
    if (userText.isEmpty) return;

    final correctText = question!.answer.trim();
    final isCorrect = userText.toLowerCase() == correctText.toLowerCase();

    setState(() {
      isAnswered = true;
      lastResult = isCorrect;
    });

    widget.onAnswered(
      QuizHistoryItem(
        question: question!.question,
        userAnswer: userText,
        correctAnswer: correctText,
        isCorrect: isCorrect,
      ),
    );
  }

  void revealAnswer() {
    if (question == null || isAnswered) return;

    setState(() {
      isAnswered = true;
      lastResult = false;
    });

    widget.onAnswered(
      QuizHistoryItem(
        question: question!.question,
        userAnswer: 'Пропущено',
        correctAnswer: question!.answer,
        isCorrect: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (errorText != null)
          Card(
            color: const Color(0xFF2A1215),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(errorText!, style: const TextStyle(color: Color(0xFFFF8A80))),
            ),
          ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  'Угадано: ${widget.correctCount}',
                  style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Ошибок: ${widget.wrongCount}',
                  style: const TextStyle(color: Color(0xFFFF5252), fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isLoading)
                  const Center(child: CircularProgressIndicator())
                else if (question != null)
                  Text(question!.question, style: const TextStyle(fontSize: 18))
                else
                  const Text('Нажми «Загрузить вопрос», чтобы начать.'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: isLoading ? null : loadQuestion,
                  child: Text(question == null ? 'Загрузить вопрос' : 'Следующий вопрос'),
                ),
              ],
            ),
          ),
        ),
        if (question != null) ...[
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: answerController,
                    enabled: !isAnswered,
                    decoration: const InputDecoration(hintText: 'Ответ на английском...'),
                    onSubmitted: (_) => checkAnswer(),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: isAnswered ? null : checkAnswer,
                        child: const Text('Проверить'),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: isAnswered ? null : revealAnswer,
                        child: const Text('Показать ответ'),
                      ),
                    ],
                  ),
                  if (isAnswered) ...[
                    const SizedBox(height: 12),
                    Text(
                      lastResult == true
                          ? 'Верно! Ответ: ${question!.answer}'
                          : 'Неверно. Правильный ответ: ${question!.answer}',
                      style: TextStyle(
                        color: lastResult == true ? Colors.greenAccent : const Color(0xFFFF5252),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
