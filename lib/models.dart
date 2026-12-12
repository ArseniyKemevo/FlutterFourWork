class QuizQuestion {
  final String question;
  final String answer;
  final String category;

  QuizQuestion({
    required this.question,
    required this.answer,
    required this.category,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      question: json['question'] ?? '',
      answer: json['answer'] ?? '',
      category: json['category'] ?? '',
    );
  }
}

class Joke {
  final String joke;

  Joke({required this.joke});

  factory Joke.fromJson(Map<String, dynamic> json) {
    return Joke(
      joke: json['joke'] ?? '',
    );
  }
}

class Fact {
  final String fact;

  Fact({required this.fact});

  factory Fact.fromJson(Map<String, dynamic> json) {
    return Fact(
      fact: json['fact'] ?? '',
    );
  }
}

class QuizHistoryItem {
  final String question;
  final String userAnswer;
  final String correctAnswer;
  final bool isCorrect;

  QuizHistoryItem({
    required this.question,
    required this.userAnswer,
    required this.correctAnswer,
    required this.isCorrect,
  });
}
