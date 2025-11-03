class Question {
  String questionText;
  List<String> options;
  int correctAnswerIndex;

  Question(this.questionText, this.options, this.correctAnswerIndex);
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void start() {
    for (int i = 0; i < questions.length; i++) {
      print("Q${i + 1}: ${questions[i].questionText}");
      for (int j = 0; j < questions[i].options.length; j++) {
        print("${j + 1}. ${questions[i].options[j]}");
      }

      // Simulating correct answer selection
      int answer = questions[i].correctAnswerIndex + 1;
      print("Your answer: $answer");

      if (answer - 1 == questions[i].correctAnswerIndex) {
        print("✅ Correct!\n");
        score++;
      } else {
        print("❌ Wrong!\n");
      }
    }

    print("Your total score is $score/${questions.length}");
  }
}

void main() {
  List<Question> questionList = [
    Question("What is the capital of France?", ["Paris", "London", "Rome"], 0),
    Question("2 + 2 = ?", ["3", "4", "5"], 1),
    Question("Which language is used in Flutter?", ["Python", "Dart", "Java"], 1)
  ];

  Quiz quiz = Quiz(questionList);
  quiz.start();
}