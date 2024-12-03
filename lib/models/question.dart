class Question {
  final String id; // Added id field
  final String questionText;
  final List<String> options;
  final String correctAnswer;
  final String? imageUrl;

  Question({
    required this.id, // Initialize id
    required this.questionText,
    required this.options,
    required this.correctAnswer,
    this.imageUrl,
  });

  // Convert a Question object to a Map (JSON)
  Map<String, dynamic> toJson() {
    return {
      'id': id, // Include id in the JSON
      'questionText': questionText,
      'options': options,
      'correctAnswer': correctAnswer,
      'imageUrl': imageUrl,
    };
  }

  // Convert a Map (JSON) to a Question object
  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'], // Extract id from JSON
      questionText: json['questionText'],
      options: List<String>.from(json['options']),
      correctAnswer: json['correctAnswer'],
      imageUrl: json['imageUrl'],
    );
  }
}
