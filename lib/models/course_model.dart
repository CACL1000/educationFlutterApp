// Modelo para representar una lección o página de contenido
class Lesson {
  final String title;
  final String content;
  final String? imagePath; // Opcional, para imágenes futuras

  Lesson({
    required this.title,
    required this.content,
    this.imagePath,
  });
}

// Modelo para representar una pregunta del Quiz
class Question {
  final String questionText;
  final List<String> options;
  final int correctOptionIndex;

  Question({
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
  });
}

// Modelo que agrupa todo un Módulo (Lecciones + Quiz)
class Module {
  final String title;
  final String description;
  final List<Lesson> lessons;
  final List<Question> quiz;

  Module({
    required this.title,
    required this.description,
    required this.lessons,
    required this.quiz,
  });
}