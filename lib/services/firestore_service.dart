import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Collection References
  CollectionReference get _users => _db.collection('users');
  CollectionReference get _quizResults => _db.collection('quiz_results');

  // Save User Stats (Called after registration/login to ensure doc exists)
  Future<void> createUserIfNotExists(String userId, String name, String email) async {
    final doc = _users.doc(userId);
    final snapshot = await doc.get();
    if (!snapshot.exists) {
      await doc.set({
        'name': name,
        'email': email,
        'totalScore': 0,
        'quizzesCompleted': 0,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  // Update User Score
  Future<void> updateUserScore(String userId, int newScore) async {
    final doc = _users.doc(userId);
    await _db.runTransaction((transaction) async {
      final snapshot = await transaction.get(doc);
      if (snapshot.exists) {
        final currentScore = snapshot.get('totalScore') as int? ?? 0;
        final currentQuizzes = snapshot.get('quizzesCompleted') as int? ?? 0;
        
        transaction.update(doc, {
          'totalScore': currentScore + newScore,
          'quizzesCompleted': currentQuizzes + 1,
          'lastActive': FieldValue.serverTimestamp(),
        });
      }
    });
  }

  // Save Detailed Quiz Result
  Future<void> saveQuizResult(String userId, String userName, String category, int score, int totalQuestions) async {
    await _quizResults.add({
      'userId': userId,
      'userName': userName, // Denormalized for easier display if needed
      'category': category,
      'score': score,
      'totalQuestions': totalQuestions,
      'date': FieldValue.serverTimestamp(),
    });
    
    // Also update the aggregate stats
    await updateUserScore(userId, score);
  }

  // Get Leaderboard (Top 10 by totalScore)
  Stream<List<Map<String, dynamic>>> getLeaderboard() {
    return _users
        .orderBy('totalScore', descending: true)
        .limit(10)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'name': data['name'] ?? 'Unknown',
          'totalScore': data['totalScore'] ?? 0,
          'quizzesCompleted': data['quizzesCompleted'] ?? 0,
        };
      }).toList();
    });
  }

  // Get Current User Stats
  Future<Map<String, dynamic>?> getUserStats(String userId) async {
    final doc = await _users.doc(userId).get();
    return doc.data() as Map<String, dynamic>?;
  }
}
