import 'package:cloud_firestore/cloud_firestore.dart';

class Period {
  final int periodNumber;
  final String subject;
  final String teacherName;
  final String startTime;
  final String endTime;
  final String room;

  const Period({
    required this.periodNumber,
    required this.subject,
    required this.teacherName,
    required this.startTime,
    required this.endTime,
    required this.room,
  });
}

class DaySchedule {
  final String gradeLevel;
  final String day;
  final List<Period> periods;

  DaySchedule({
    required this.gradeLevel,
    required this.day,
    required this.periods,
  });

  factory DaySchedule.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final periodsData = data['periods'] as List<dynamic>? ?? [];
    return DaySchedule(
      gradeLevel: data['gradeLevel'] ?? '',
      day: data['day'] ?? 'mon',
      periods: periodsData.map((p) => Period(
        periodNumber: p['periodNumber'] ?? 0,
        subject: p['subject'] ?? '',
        teacherName: p['teacherName'] ?? '',
        startTime: p['startTime'] ?? '',
        endTime: p['endTime'] ?? '',
        room: p['room'] ?? '',
      )).toList(),
    );
  }
}

class TimetableData {
  static const List<Map<String, String>> defaultTimes = [
    {'start': '08.00', 'end': '08.45'},
    {'start': '08.50', 'end': '09.35'},
    {'start': '09.50', 'end': '10.35'},
    {'start': '10.40', 'end': '11.25'},
    {'start': '11.30', 'end': '12.15'},
    {'start': '13.15', 'end': '14.00'},
    {'start': '14.05', 'end': '14.50'},
  ];

  static Map<String, Map<String, List<String>>> defaultSchedules = {
    '9': {
      'mon': ['Mathematics', 'English', 'Physics', 'Amharic', 'Biology', 'Chemistry', 'History'],
      'tue': ['Physics', 'Mathematics', 'Geography', 'Chemistry', 'Amharic', 'Civics', 'Computer'],
      'wed': ['Biology', 'English', 'Mathematics', 'History', 'Physics', 'PE', 'Amharic'],
      'thu': ['Chemistry', 'Geography', 'Biology', 'Mathematics', 'English', 'Civics', 'Computer'],
      'fri': ['History', 'Physics', 'English', 'Amharic', 'Chemistry', 'PE', 'Mathematics'],
    },
    '10': {
      'mon': ['Mathematics', 'English', 'Physics', 'Biology', 'Chemistry', 'Amharic', 'History'],
      'tue': ['English', 'Mathematics', 'Geography', 'Physics', 'Civics', 'Chemistry', 'Computer'],
      'wed': ['Physics', 'Biology', 'Mathematics', 'Amharic', 'English', 'PE', 'History'],
      'thu': ['Biology', 'Chemistry', 'Mathematics', 'Geography', 'English', 'Computer', 'Civics'],
      'fri': ['History', 'English', 'Physics', 'Chemistry', 'Amharic', 'PE', 'Mathematics'],
    },
    '11': {
      'mon': ['Mathematics', 'Physics', 'Chemistry', 'English', 'Biology', 'Geography', 'Amharic'],
      'tue': ['Physics', 'Mathematics', 'English', 'Chemistry', 'Civics', 'Computer', 'Biology'],
      'wed': ['Chemistry', 'Biology', 'Mathematics', 'Physics', 'English', 'PE', 'Geography'],
      'thu': ['Biology', 'Mathematics', 'Physics', 'English', 'Chemistry', 'Civics', 'Amharic'],
      'fri': ['Geography', 'Physics', 'English', 'Chemistry', 'Mathematics', 'PE', 'Biology'],
    },
    '12': {
      'mon': ['Mathematics', 'Physics', 'Chemistry', 'Biology', 'English', 'Amharic', 'Geography'],
      'tue': ['Physics', 'Mathematics', 'Chemistry', 'English', 'Biology', 'Civics', 'Computer'],
      'wed': ['Chemistry', 'Biology', 'Mathematics', 'Physics', 'English', 'Amharic', 'PE'],
      'thu': ['Biology', 'Chemistry', 'Mathematics', 'Physics', 'English', 'Computer', 'Civics'],
      'fri': ['Physics', 'Mathematics', 'English', 'Chemistry', 'Biology', 'PE', 'Amharic'],
    },
  };

  static Map<String, String> defaultTeachers = {
    'Mathematics': 'Mr. Alemayehu',
    'English': 'Mrs. Tigist',
    'Physics': 'Ms. Hiwot',
    'Amharic': 'Mr. Getachew',
    'Biology': 'Mr. Dawit',
    'Chemistry': 'Ms. Selam',
    'History': 'Mr. Solomon',
    'Geography': 'Mrs. Fikirte',
    'Civics': 'Mr. Bereket',
    'Computer': 'Mr. Kaleb',
    'PE': 'Mr. Yonas',
  };

  static Map<String, String> defaultRooms = {
    '9': '101',
    '10': '204',
    '11': '304',
    '12': '401',
  };
}
