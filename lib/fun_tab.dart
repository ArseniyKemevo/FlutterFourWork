import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:four_practic_work/api_service.dart';
import 'package:four_practic_work/di.dart';
import 'package:four_practic_work/models.dart';

class FunTab extends StatefulWidget {
  const FunTab({super.key});

  @override
  State<FunTab> createState() => _FunTabState();
}

class _FunTabState extends State<FunTab> {
  final ApiService api = getIt<ApiService>();

  Joke? joke;
  Fact? fact;
  bool isLoadingJoke = false;
  bool isLoadingFact = false;
  String? errorText;

  Future<void> loadJoke() async {
    setState(() {
      isLoadingJoke = true;
      errorText = null;
    });

    try {
      final result = await api.getJoke();
      setState(() => joke = result);
    } on DioException catch (e) {
      setState(() => errorText = 'Ошибка сети: ${e.message}');
    } finally {
      setState(() => isLoadingJoke = false);
    }
  }

  Future<void> loadFact() async {
    setState(() {
      isLoadingFact = true;
      errorText = null;
    });

    try {
      final result = await api.getFact();
      setState(() => fact = result);
    } on DioException catch (e) {
      setState(() => errorText = 'Ошибка сети: ${e.message}');
    } finally {
      setState(() => isLoadingFact = false);
    }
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Случайная шутка', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                if (isLoadingJoke)
                  const CircularProgressIndicator()
                else
                  Text(joke?.joke ?? 'Нажми кнопку, чтобы загрузить шутку'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: isLoadingJoke ? null : loadJoke,
                  child: const Text('Загрузить шутку'),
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
                const Text('Случайный факт', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                if (isLoadingFact)
                  const CircularProgressIndicator()
                else
                  Text(fact?.fact ?? 'Нажми кнопку, чтобы загрузить факт'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: isLoadingFact ? null : loadFact,
                  child: const Text('Загрузить факт'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
