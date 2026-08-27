import 'package:cloud_firestore/cloud_firestore.dart';

class Exam {
  final String id;
  final String subject;
  final String gradeLevel;
  final DateTime examDate;
  final String startTime;
  final String endTime;
  final String room;
  final String notes;

  Exam({
    required this.id,
    required this.subject,
    required this.gradeLevel,
    required this.examDate,
    required this.startTime,
    required this.endTime,
    required this.room,
    this.notes = '',
  });

  factory Exam.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Exam(
      id: doc.id,
      subject: data['subject'] ?? '',
      gradeLevel: data['gradeLevel'] ?? '',
      examDate: (data['examDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      startTime: data['startTime'] ?? '',
      endTime: data['endTime'] ?? '',
      room: data['room'] ?? '',
      notes: data['notes'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'subject': subject,
      'gradeLevel': gradeLevel,
      'examDate': Timestamp.fromDate(examDate),
      'startTime': startTime,
      'endTime': endTime,
      'room': room,
      'notes': notes,
    };
  }
}
