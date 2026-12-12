import 'package:dio/dio.dart';
import 'package:four_practic_work/models.dart';

class ApiService {
  final Dio dio;

  ApiService(this.dio);

  Future<QuizQuestion> getQuestion() async {
    final response = await dio.get('/v1/trivia');
    final list = response.data as List;
    return QuizQuestion.fromJson(list.first);
  }

  Future<Joke> getJoke() async {
    final response = await dio.get('/v1/jokes');
    final list = response.data as List;
    return Joke.fromJson(list.first);
  }

  Future<Fact> getFact() async {
    final response = await dio.get('/v1/facts');
    final list = response.data as List;
    return Fact.fromJson(list.first);
  }
}
