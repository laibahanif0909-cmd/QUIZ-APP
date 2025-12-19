class QuizCategory {
  final String id;
  final String name;
  final String icon;
  final int totalQuestions;
  final String difficulty;
  final String description;

  QuizCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.totalQuestions,
    required this.difficulty,
    required this.description,
  });

  factory QuizCategory.fromJson(Map<String, dynamic> json) {
    return QuizCategory(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      icon: json['icon'] ?? '📚',
      totalQuestions: json['totalQuestions'] ?? 0,
      difficulty: json['difficulty'] ?? 'Easy',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'totalQuestions': totalQuestions,
      'difficulty': difficulty,
      'description': description,
    };
  }
}

List<QuizCategory> getQuizCategories() {
  return [
    QuizCategory(
      id: '1',
      name: 'General Knowledge',
      icon: '🌍',
      totalQuestions: 50,
      difficulty: 'Easy',
      description: 'Test your general knowledge about the world',
    ),
    QuizCategory(
      id: '2',
      name: 'Science',
      icon: '🔬',
      totalQuestions: 45,
      difficulty: 'Medium',
      description: 'Physics, Chemistry, Biology and more',
    ),
    QuizCategory(
      id: '3',
      name: 'Mathematics',
      icon: '🔢',
      totalQuestions: 40,
      difficulty: 'Hard',
      description: 'Test your math skills',
    ),
    QuizCategory(
      id: '4',
      name: 'History',
      icon: '📜',
      totalQuestions: 35,
      difficulty: 'Medium',
      description: 'Learn about historical events',
    ),
    QuizCategory(
      id: '5',
      name: 'Geography',
      icon: '🗺️',
      totalQuestions: 30,
      difficulty: 'Easy',
      description: 'Countries, capitals and landmarks',
    ),
    QuizCategory(
      id: '6',
      name: 'Sports',
      icon: '⚽',
      totalQuestions: 25,
      difficulty: 'Easy',
      description: 'All about sports and games',
    ),
    QuizCategory(
      id: '7',
      name: 'Technology',
      icon: '💻',
      totalQuestions: 42,
      difficulty: 'Medium',
      description: 'Computers, programming and tech',
    ),
    QuizCategory(
      id: '8',
      name: 'Entertainment',
      icon: '🎬',
      totalQuestions: 38,
      difficulty: 'Easy',
      description: 'Movies, music and celebrities',
    ),
  ];
}