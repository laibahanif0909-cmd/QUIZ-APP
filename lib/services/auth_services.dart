import 'package:firebase_auth/firebase_auth.dart';
import 'firestore_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _firestore = FirestoreService();

  // Cache stats locally for UI performance (updated from Firestore)
  int _totalScore = 0;
  int _quizzesCompleted = 0;

  User? get currentUser => _auth.currentUser;
  
  String? get currentUserId => currentUser?.uid;
  String? get currentUserName => currentUser?.displayName ?? currentUser?.email?.split('@')[0];
  String? get currentUserEmail => currentUser?.email;
  bool get isLoggedIn => currentUser != null;
  
  int get totalScore => _totalScore;
  int get quizzesCompleted => _quizzesCompleted;

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      if (email.isEmpty || password.isEmpty || name.isEmpty) {
        return {'success': false, 'message': 'All fields are required'};
      }

      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await credential.user?.updateDisplayName(name);
      
      // Create user in Firestore
      if (credential.user != null) {
        await _firestore.createUserIfNotExists(credential.user!.uid, name, email);
      }
      
      _totalScore = 0;
      _quizzesCompleted = 0;

      return {'success': true, 'message': 'Registration successful'};
    } on FirebaseAuthException catch (e) {
      String message = 'Registration failed';
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'The account already exists for that email.';
      } else if (e.code == 'invalid-email') {
        message = 'The email address is badly formatted.';
      }
      return {'success': false, 'message': message};
    } catch (e) {
      return {'success': false, 'message': 'Registration failed: $e'};
    }
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      if (email.isEmpty || password.isEmpty) {
        return {'success': false, 'message': 'Email and password are required'};
      }

      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (credential.user != null) {
        // Ensure firestore doc exists even if created manually in Auth
        String name = credential.user!.displayName ?? email.split('@')[0];
        await _firestore.createUserIfNotExists(credential.user!.uid, name, email);
      }
      
      await loadUserStats();

      return {'success': true, 'message': 'Login successful'};
    } on FirebaseAuthException catch (e) {
      String message = 'Login failed';
      if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided.';
      } else if (e.code == 'invalid-credential') {
        message = 'Invalid credentials.';
      }
      return {'success': false, 'message': message};
    } catch (e) {
      return {'success': false, 'message': 'Login failed: $e'};
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    _totalScore = 0;
    _quizzesCompleted = 0;
  }

  Future<Map<String, dynamic>> updateProfile({String? name, String? email}) async {
    try {
      User? user = _auth.currentUser;
      if (user == null) return {'success': false, 'message': 'No user logged in'};

      if (name != null && name.isNotEmpty) {
        await user.updateDisplayName(name);
        // Also update in Firestore
        // Note: We'd need a method in FirestoreService to update name, but for now this is fine for Auth
      }
      if (email != null && email.isNotEmpty && email != user.email) {
        await user.verifyBeforeUpdateEmail(email); 
        return {'success': true, 'message': 'Verification email sent. Please verify to update.'};
      }
      return {'success': true, 'message': 'Profile updated successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Update failed: $e'};
    }
  }

  Future<void> loadUserStats() async {
    if (currentUserId != null) {
      final stats = await _firestore.getUserStats(currentUserId!);
      if (stats != null) {
        _totalScore = stats['totalScore'] ?? 0;
        _quizzesCompleted = stats['quizzesCompleted'] ?? 0;
      }
    }
  }

  Future<void> updateUserStats(int score) async {
    // This is now handled by FirestoreService directly inside saveQuizResult, 
    // but we can pull fresh data
    await loadUserStats();
  }

  // Get Leaderboard Stream
  Stream<List<Map<String, dynamic>>> getLeaderboardStream() {
    return _firestore.getLeaderboard();
  }
}