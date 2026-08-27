import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/class_schedule.dart';
import '../utils/theme.dart';
import '../utils/constants.dart';

class ExamScheduleScreen extends StatefulWidget {
  const ExamScheduleScreen({super.key});

  @override
  State<ExamScheduleScreen> createState() => _ExamScheduleScreenState();
}

class _ExamScheduleScreenState extends State<ExamScheduleScreen> {
  String _selectedGrade = '10';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          _buildHeader(),
          _buildGradeSelector(),
          Expanded(child: _buildExamList()),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.assignment, size: 20, color: Colors.white),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppConstants.appName,
                  style: TextStyle(fontSize: 10, color: AppTheme.textMuted, letterSpacing: 0.8),
                ),
                Text(
                  'Exam schedule',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradeSelector() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select your grade',
            style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
          ),
          const SizedBox(height: 8),
          Row(
            children: ['9', '10', '11', '12'].map((g) {
              final selected = _selectedGrade == g;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: InkWell(
                    onTap: () => setState(() => _selectedGrade = g),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        gradient: selected ? AppTheme.darkGradient : null,
                        color: selected ? null : AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'GRADE',
                            style: TextStyle(
                              fontSize: 10,
                              color: selected ? Colors.white70 : AppTheme.textSecondary,
                            ),
                          ),
                          Text(
                            g,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: selected ? Colors.white : AppTheme.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildExamList() {
    final exams = _sampleExams(_selectedGrade);
    if (exams.isEmpty) {
      return const Center(child: Text('No exams scheduled'));
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20).copyWith(bottom: 100),
      itemCount: exams.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              'Grade $_selectedGrade weekly exam schedule',
              style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
            ),
          );
        }

        final exam = exams[index - 1];
        final daysUntil = exam.date.difference(DateTime.now()).inDays;
        final isNext = index == 1;

        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: isNext ? AppTheme.darkGradient : null,
            color: isNext ? null : AppTheme.backgroundColor,
            border: isNext ? null : Border.all(color: AppTheme.borderColor),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 44,
                child: Column(
                  children: [
                    Text(
                      exam.dayAm,
                      style: TextStyle(
                        fontSize: 11,
                        color: isNext ? Colors.white70 : AppTheme.textSecondary,
                      ),
                    ),
                    Text(
                      DateFormat('dd').format(exam.date),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isNext ? Colors.white : AppTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.subject,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: isNext ? Colors.white : AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${exam.time} | Room ${exam.room}',
                      style: TextStyle(
                        fontSize: 11,
                        color: isNext ? Colors.white70 : AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (daysUntil >= 0 && daysUntil <= 3)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: isNext ? Colors.white : AppTheme.errorColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    daysUntil == 0 ? 'TODAY' : daysUntil == 1 ? 'TOMORROW' : '${daysUntil}d',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w500,
                      color: isNext ? AppTheme.primaryColor : AppTheme.errorColor,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  List<_ExamItem> _sampleExams(String grade) {
    final today = DateTime.now();
    final subjectsByGrade = {
      '9': ['Mathematics', 'English', 'Physics', 'Biology', 'History'],
      '10': ['Mathematics', 'English Literature', 'Physics', 'Biology', 'History'],
      '11': ['Advanced Math', 'Chemistry', 'Physics', 'Geography', 'Civics'],
      '12': ['Calculus', 'Physics', 'Chemistry', 'Biology', 'English'],
    };
    final subjects = subjectsByGrade[grade] ?? subjectsByGrade['10']!;
    final rooms = TimetableData.defaultRooms[grade] ?? '204';
    final days = ['ሰኞ', 'ማክሰኞ', 'ረቡዕ', 'ሐሙስ', 'ዓርብ'];

    return List.generate(5, (i) => _ExamItem(
      subject: subjects[i],
      date: today.add(Duration(days: i - 1)),
      dayAm: days[i],
      time: i.isEven ? '09.00 AM' : '10.00 AM',
      room: rooms,
    ));
  }
}

class _ExamItem {
  final String subject;
  final DateTime date;
  final String dayAm;
  final String time;
  final String room;

  _ExamItem({
    required this.subject,
    required this.date,
    required this.dayAm,
    required this.time,
    required this.room,
  });
}
