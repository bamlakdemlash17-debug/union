import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../main.dart' show firebaseAvailable;

enum UserRole { student, parent, teacher, admin }

class AppUser {
  final String uid;
  final String email;
  final String fullName;
  final UserRole role;
  final String gradeLevel;

  AppUser({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.role,
    this.gradeLevel = '',
  });

  factory AppUser.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AppUser(
      uid: doc.id,
      email: data['email'] ?? '',
      fullName: data['fullName'] ?? '',
      role: UserRole.values.firstWhere(
        (e) => e.name == (data['role'] ?? 'student'),
        orElse: () => UserRole.student,
      ),
      gradeLevel: data['gradeLevel'] ?? '',
    );
  }
}

class AuthService extends ChangeNotifier {
  AppUser? _currentUser;
  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.role == UserRole.admin;

  FirebaseAuth? get _auth {
    if (!firebaseAvailable) return null;
    try {
      return FirebaseAuth.instance;
    } catch (e) {
      return null;
    }
  }

  FirebaseFirestore? get _firestore {
    if (!firebaseAvailable) return null;
    try {
      return FirebaseFirestore.instance;
    } catch (e) {
      return null;
    }
  }

  Future<bool> isFirstLaunch() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('has_seen_welcome') != true;
  }

  Future<void> markWelcomeSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_seen_welcome', true);
  }

  Future<String?> signIn(String email, String password) async {
    final auth = _auth;
    final db = _firestore;
    if (auth == null || db == null) {
      return 'Firebase not configured. Demo mode active.';
    }
    try {
      final credential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final userDoc = await db.collection('users').doc(credential.user!.uid).get();
      if (userDoc.exists) {
        _currentUser = AppUser.fromFirestore(userDoc);
        notifyListeners();
        return null;
      }
      return 'User profile not found';
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Login failed';
    }
  }

  Future<String?> signUp({
    required String email,
    required String password,
    required String fullName,
    required UserRole role,
    String gradeLevel = '',
  }) async {
    final auth = _auth;
    final db = _firestore;
    if (auth == null || db == null) {
      return 'Firebase not configured';
    }
    try {
      final credential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await db.collection('users').doc(credential.user!.uid).set({
        'email': email,
        'fullName': fullName,
        'role': role.name,
        'gradeLevel': gradeLevel,
        'createdAt': FieldValue.serverTimestamp(),
      });
      _currentUser = AppUser(
        uid: credential.user!.uid,
        email: email,
        fullName: fullName,
        role: role,
        gradeLevel: gradeLevel,
      );
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Signup failed';
    }
  }

  Future<void> signOut() async {
    final auth = _auth;
    if (auth != null) {
      await auth.signOut();
    }
    _currentUser = null;
    notifyListeners();
  }

  Future<void> loadCurrentUser() async {
    final auth = _auth;
    final db = _firestore;
    if (auth == null || db == null) return;
    final firebaseUser = auth.currentUser;
    if (firebaseUser != null) {
      final userDoc = await db.collection('users').doc(firebaseUser.uid).get();
      if (userDoc.exists) {
        _currentUser = AppUser.fromFirestore(userDoc);
        notifyListeners();
      }
    }
  }
}
