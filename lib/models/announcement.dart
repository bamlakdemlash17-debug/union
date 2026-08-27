import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

enum AnnouncementCategory { general, urgent, event, holiday, exam }

extension AnnouncementCategoryExt on AnnouncementCategory {
  String get label {
    switch (this) {
      case AnnouncementCategory.general: return 'General';
      case AnnouncementCategory.urgent: return 'Urgent';
      case AnnouncementCategory.event: return 'Event';
      case AnnouncementCategory.holiday: return 'Holiday';
      case AnnouncementCategory.exam: return 'Exam';
    }
  }

  Color get color {
    switch (this) {
      case AnnouncementCategory.urgent: return const Color(0xFFDC2626);
      case AnnouncementCategory.event: return const Color(0xFF16A34A);
      case AnnouncementCategory.holiday: return const Color(0xFFEA580C);
      case AnnouncementCategory.exam: return const Color(0xFF7C3AED);
      case AnnouncementCategory.general: return const Color(0xFF475569);
    }
  }

  IconData get icon {
    switch (this) {
      case AnnouncementCategory.urgent: return Icons.warning_amber_rounded;
      case AnnouncementCategory.event: return Icons.directions_run;
      case AnnouncementCategory.holiday: return Icons.event_busy;
      case AnnouncementCategory.exam: return Icons.assignment;
      case AnnouncementCategory.general: return Icons.info_outline;
    }
  }
}

class Announcement {
  final String id;
  final String title;
  final String body;
  final AnnouncementCategory category;
  final bool pinned;
  final DateTime createdAt;
  final String createdBy;
  final String authorName;

  Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    this.pinned = false,
    required this.createdAt,
    required this.createdBy,
    this.authorName = 'Administration',
  });

  factory Announcement.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Announcement(
      id: doc.id,
      title: data['title'] ?? '',
      body: data['body'] ?? '',
      category: AnnouncementCategory.values.firstWhere(
        (e) => e.name == (data['category'] ?? 'general'),
        orElse: () => AnnouncementCategory.general,
      ),
      pinned: data['pinned'] ?? false,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      createdBy: data['createdBy'] ?? '',
      authorName: data['authorName'] ?? 'Administration',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'body': body,
      'category': category.name,
      'pinned': pinned,
      'createdAt': Timestamp.fromDate(createdAt),
      'createdBy': createdBy,
      'authorName': authorName,
    };
  }
}
