class Question {
  final String id;
  final String questionText;
  final List<String> options;
  final String correctAnswer;
  final String? imageUrl;
  final List<String> tags;
  final String? hint; // New hint field

  Question({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctAnswer,
    this.imageUrl,
    required this.tags,
    this.hint, // Initialize hint
  });

  // Convert a Question object to a Map (JSON)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'questionText': questionText,
      'options': options,
      'correctAnswer': correctAnswer,
      'imageUrl': imageUrl,
      'tags': tags,
      'hint': hint, // Add hint to JSON
    };
  }

  // Convert a Map (JSON) to a Question object
  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      questionText: json['questionText'],
      options: List<String>.from(json['options']),
      correctAnswer: json['correctAnswer'],
      imageUrl: json['imageUrl'],
      tags: List<String>.from(json['tags'] ?? []),
      hint: json['hint'], // Extract hint from JSON
    );
  }
}
