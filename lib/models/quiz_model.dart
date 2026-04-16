class Quiz {
  String question;
  List<String> options;
  int correctIndex;

  Quiz({
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  Map<String, dynamic> toJson() {
    return {
      "question": question,
      "options": options,
      "correctIndex": correctIndex,
    };
  }

  factory Quiz.fromJson(Map<String, dynamic> json) {
    return Quiz(
      question: json["question"],
      options: List<String>.from(json["options"]),
      correctIndex: json["correctIndex"],
    );
  }
}