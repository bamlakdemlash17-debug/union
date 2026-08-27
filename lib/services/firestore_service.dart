import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/announcement.dart';
import '../models/exam.dart';
import '../main.dart' show firebaseAvailable;

class FirestoreService {
  FirebaseFirestore? get _db {
    if (!firebaseAvailable) return null;
    try {
      return FirebaseFirestore.instance;
    } catch (e) {
      return null;
    }
  }

  Stream<List<Announcement>> getAnnouncements({AnnouncementCategory? category}) {
    final db = _db;
    if (db == null) return Stream.value([]);

    try {
      Query query = db.collection('announcements').orderBy('createdAt', descending: true);
      if (category != null) {
        query = query.where('category', isEqualTo: category.name);
      }
      return query.snapshots().map((snapshot) =>
          snapshot.docs.map((doc) => Announcement.fromFirestore(doc)).toList());
    } catch (e) {
      debugPrint('Announcements error: $e');
      return Stream.value([]);
    }
  }

  Future<void> createAnnouncement(Announcement announcement) async {
    final db = _db;
    if (db == null) return;
    try {
      await db.collection('announcements').add(announcement.toFirestore());
    } catch (e) {
      debugPrint('Create error: $e');
    }
  }

  Future<void> deleteAnnouncement(String id) async {
    final db = _db;
    if (db == null) return;
    try {
      await db.collection('announcements').doc(id).delete();
    } catch (e) {
      debugPrint('Delete error: $e');
    }
  }

  Future<void> submitFeedback({
    required String name,
    required String contact,
    required String message,
  }) async {
    final db = _db;
    if (db == null) {
      await Future.delayed(const Duration(milliseconds: 500));
      return;
    }
    try {
      await db.collection('feedback').add({
        'name': name,
        'contact': contact,
        'message': message,
        'submittedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Feedback error: $e');
    }
  }

  Stream<List<Exam>> getExams({String? gradeLevel}) {
    final db = _db;
    if (db == null) return Stream.value([]);
    try {
      Query query = db.collection('exams').orderBy('examDate');
      if (gradeLevel != null && gradeLevel.isNotEmpty) {
        query = query.where('gradeLevel', isEqualTo: gradeLevel);
      }
      return query.snapshots().map((snapshot) =>
          snapshot.docs.map((doc) => Exam.fromFirestore(doc)).toList());
    } catch (e) {
      return Stream.value([]);
    }
  }

  Future<void> createExam(Exam exam) async {
    final db = _db;
    if (db == null) return;
    try {
      await db.collection('exams').add(exam.toFirestore());
    } catch (e) {}
  }

  Future<void> deleteExam(String id) async {
    final db = _db;
    if (db == null) return;
    try {
      await db.collection('exams').doc(id).delete();
    } catch (e) {}
  }
}
