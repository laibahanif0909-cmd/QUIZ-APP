import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../modals/catageries.dart';
import '../modals/quiz_modal.dart';
import '../services/auth_services.dart';
import '../services/firestore_service.dart';
import 'result_screen.dart';

class QuizPlayScreen extends StatefulWidget {
  final QuizCategory category;

  const QuizPlayScreen({super.key, required this.category});

  @override
  State<QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<QuizPlayScreen> {
  List<Question> questions = [];
  int currentQuestionIndex = 0;
  int score = 0;
  int? selectedOption;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    try {
      // Fetch from Firestore first
      final querySnapshot = await FirebaseFirestore.instance
          .collection('categories')
          .doc(widget.category.name)
          .collection('questions')
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        questions = querySnapshot.docs.map((doc) {
          final data = doc.data();
          // Inject doc ID and default missing fields
          return Question(
            id: doc.id,
            question: data['question'] ?? '',
            options: List<String>.from(data['options'] ?? []),
            correctAnswerIndex: data['correctAnswerIndex'] ?? 0,
            category: widget.category.name,
            difficulty: 'Medium', // Default as Admin doesn't set it yet
          );
        }).toList();
      } else {
        // Fallback to local data if no questions in Firestore
        questions = QuestionBank.getQuestionsByCategory(widget.category.id);
      }
    } catch (e) {
      debugPrint("Error loading questions: $e");
      // Fallback on error
      questions = QuestionBank.getQuestionsByCategory(widget.category.id);
    }

    if (mounted) {
      setState(() => isLoading = false);
    }
  }

  void _submitAnswer() {
    if (selectedOption != null) {
      if (selectedOption == questions[currentQuestionIndex].correctAnswerIndex) {
        score += 10;
      }

      if (currentQuestionIndex < questions.length - 1) {
        setState(() {
          currentQuestionIndex++;
          selectedOption = null;
        });
      } else {
        _finishQuiz();
      }
    }
  }

  void _finishQuiz() async {
    final userId = AuthService().currentUserId;
    if (userId != null) {
      await FirestoreService().saveQuizResult(
        userId,
        AuthService().currentUserName ?? 'Unknown',
        widget.category.name,
        score,
        questions.length,
      );
      // Wait a moment for cloud sync
      await AuthService().updateUserStats(score);
    }

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            score: score,
            totalQuestions: questions.length,
            category: widget.category.name,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    Question currentQuestion = questions[currentQuestionIndex];
    double progress = (currentQuestionIndex + 1) / questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.category.name} Quiz'),
        backgroundColor: const Color(0xFF6a11cb),
        actions: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text('Q ${currentQuestionIndex + 1}/${questions.length}', style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white24,
                color: const Color(0xFF6a11cb),
                minHeight: 8,
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  currentQuestion.question,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 40),
              ...List.generate(4, (index) {
                return GestureDetector(
                  onTap: () => setState(() => selectedOption = index),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: selectedOption == index ? const Color(0xFF6a11cb) : Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: selectedOption == index ? Colors.white : Colors.white24, width: 2),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: selectedOption == index ? Colors.white : Colors.transparent,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: Center(
                            child: Text(
                              String.fromCharCode(65 + index),
                              style: TextStyle(
                                color: selectedOption == index ? const Color(0xFF6a11cb) : Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Text(currentQuestion.options[index], style: const TextStyle(fontSize: 16, color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const Spacer(),
              ElevatedButton(
                onPressed: selectedOption != null ? _submitAnswer : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2575fc),
                  disabledBackgroundColor: Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: Text(
                  currentQuestionIndex < questions.length - 1 ? 'Next Question' : 'Finish Quiz',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}