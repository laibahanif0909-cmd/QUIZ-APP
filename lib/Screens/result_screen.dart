import 'package:flutter/material.dart';
import 'homescreen.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final String category;

  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    int percentage = ((score / (totalQuestions * 10)) * 100).round();
    String message;
    Color messageColor;
    IconData resultIcon;

    if (percentage >= 80) {
      message = 'Excellent! 🎉';
      messageColor = Colors.green;
      resultIcon = Icons.emoji_events;
    } else if (percentage >= 60) {
      message = 'Good Job! 👍';
      messageColor = Colors.blue;
      resultIcon = Icons.thumb_up;
    } else if (percentage >= 40) {
      message = 'Not Bad! 😊';
      messageColor = Colors.orange;
      resultIcon = Icons.sentiment_satisfied;
    } else {
      message = 'Keep Practicing! 💪';
      messageColor = Colors.red;
      resultIcon = Icons.school;
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  Icon(resultIcon, size: 120, color: messageColor),
                  const SizedBox(height: 20),
                  Text(message, style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: messageColor)),
                  const SizedBox(height: 40),
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white24, width: 2),
                    ),
                    child: Column(
                      children: [
                        Text('Your Score', style: TextStyle(fontSize: 20, color: Colors.white.withOpacity(0.7))),
                        const SizedBox(height: 10),
                        Text('$score', style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold, color: Colors.white)),
                        const SizedBox(height: 10),
                        Text('out of ${totalQuestions * 10}', style: TextStyle(fontSize: 18, color: Colors.white.withOpacity(0.7))),
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: messageColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text('$percentage%', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: messageColor)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard('Correct', '${(score / 10).round()}', Icons.check_circle, Colors.green),
                      _buildStatCard('Wrong', '${totalQuestions - (score / 10).round()}', Icons.cancel, Colors.red),
                      _buildStatCard('Total', '$totalQuestions', Icons.quiz, Colors.blue),
                    ],
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const HomeScreen()),
                            (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2575fc),
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: const Text('Back to Home', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.5), width: 2),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 5),
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.white70)),
        ],
      ),
    );
  }
}