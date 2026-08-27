import 'package:flutter/material.dart';

import '../models/class_schedule.dart';
import '../utils/theme.dart';
import '../utils/constants.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  String? _selectedGrade;
  String? _selectedDay;

  void _back() {
    setState(() {
      if (_selectedDay != null) {
        _selectedDay = null;
      } else if (_selectedGrade != null) {
        _selectedGrade = null;
      }
    });
  }

  String get _title {
    if (_selectedDay != null) return 'Periods';
    if (_selectedGrade != null) return 'Select day';
    return 'የክፍለ ጊዜ ሠሌዳ';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          _buildHeader(),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          if (_selectedGrade != null)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: InkWell(
                onTap: _back,
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppTheme.cardBg,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(Icons.arrow_back, size: 20, color: AppTheme.primaryColor),
                ),
              ),
            )
          else
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.calendar_today, size: 20, color: Colors.white),
            ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  AppConstants.appName,
                  style: TextStyle(fontSize: 10, color: AppTheme.textMuted, letterSpacing: 0.8),
                ),
                Text(
                  _title,
                  style: const TextStyle(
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

  Widget _buildBody() {
    if (_selectedDay != null) return _buildPeriods();
    if (_selectedGrade != null) return _buildDays();
    return _buildGrades();
  }

  Widget _buildGrades() {
    final grades = [
      {'grade': '9', 'students': 128, 'sections': 4},
      {'grade': '10', 'students': 96, 'sections': 3},
      {'grade': '11', 'students': 84, 'sections': 3},
      {'grade': '12', 'students': 62, 'sections': 2},
    ];

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20).copyWith(bottom: 100),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: const Border(
              left: BorderSide(color: AppTheme.accentColor, width: 3),
            ),
          ),
          child: const Text(
            'የሚፈልጉትን ክፍል ይምረጡ',
            style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: grades.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.0,
          ),
          itemBuilder: (context, index) {
            final g = grades[index];
            return InkWell(
              onTap: () => setState(() => _selectedGrade = g['grade'] as String),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.cardBg, AppTheme.borderColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.borderColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.numbers, size: 18, color: AppTheme.primaryColor),
                    ),
                    const Spacer(),
                    const Text(
                      'GRADE',
                      style: TextStyle(fontSize: 10, color: AppTheme.textSecondary, letterSpacing: 0.5),
                    ),
                    Text(
                      AppConstants.gradeAmharic[g['grade']] ?? '',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${g['students']} students',
                      style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildDays() {
    final grade = _selectedGrade!;
    final daysInfo = [
      {'day': 'mon', 'date': 26, 'today': true},
      {'day': 'tue', 'date': 27},
      {'day': 'wed', 'date': 28},
      {'day': 'thu', 'date': 29},
      {'day': 'fri', 'date': 30},
    ];

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20).copyWith(bottom: 100),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: const Border(
              left: BorderSide(color: AppTheme.accentColor, width: 3),
            ),
          ),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
              children: [
                TextSpan(
                  text: 'ግሬድ ${AppConstants.gradeAmharic[grade]}',
                  style: const TextStyle(fontWeight: FontWeight.w500, color: AppTheme.textPrimary),
                ),
                const TextSpan(text: ' | ቀን ይምረጡ'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...daysInfo.map((d) => _buildDayTile(d)),
      ],
    );
  }

  Widget _buildDayTile(Map<String, dynamic> d) {
    final day = d['day'] as String;
    final today = d['today'] == true;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => setState(() => _selectedDay = day),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: today ? AppTheme.darkGradient : null,
            color: today ? null : Colors.white,
            border: today ? null : Border.all(color: AppTheme.borderColor),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: today ? Colors.white.withOpacity(0.15) : AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'AUG',
                      style: TextStyle(
                        fontSize: 9,
                        color: today ? Colors.white70 : AppTheme.textSecondary,
                      ),
                    ),
                    Text(
                      '${d['date']}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: today ? Colors.white : AppTheme.textPrimary,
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
                      AppConstants.dayAmharic[day] ?? '',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: today ? Colors.white : AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      '${AppConstants.dayEnglish[day]} | 7 periods',
                      style: TextStyle(
                        fontSize: 11,
                        color: today ? Colors.white70 : AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (today)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'ዛሬ',
                    style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w500),
                  ),
                )
              else
                const Icon(Icons.chevron_right, color: AppTheme.textMuted),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPeriods() {
    final grade = _selectedGrade!;
    final day = _selectedDay!;
    final subjects = TimetableData.defaultSchedules[grade]?[day] ?? [];
    final room = TimetableData.defaultRooms[grade] ?? '';

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20).copyWith(bottom: 100),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: AppTheme.darkGradient,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ግሬድ ${AppConstants.gradeAmharic[grade]} | ${AppConstants.dayEnglish[day]}',
                      style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.85)),
                    ),
                    Text(
                      '${AppConstants.dayAmharic[day]} periods',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('7', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.white)),
                  Text('periods', style: TextStyle(fontSize: 10, color: Colors.white70)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...List.generate(subjects.length, (i) {
          final subject = subjects[i];
          final time = TimetableData.defaultTimes[i];
          final teacher = TimetableData.defaultTeachers[subject] ?? '';
          final isCurrent = day == 'mon' && i == 2;
          final isDone = day == 'mon' && i < 2;

          return Column(
            children: [
              if (i == 2) _buildBreakRow('Short break', '15 min', Icons.coffee_outlined),
              if (i == 5) _buildLunchRow(),
              _buildPeriodRow(
                index: i,
                subject: subject,
                teacher: teacher,
                room: room,
                time: time,
                isCurrent: isCurrent,
                isDone: isDone,
              ),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildBreakRow(String label, String duration, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 14, color: AppTheme.textMuted),
          const SizedBox(width: 8),
          Text(
            '$label | $duration',
            style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 1,
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppTheme.borderColor, style: BorderStyle.solid, width: 0.5)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLunchRow() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.restaurant_outlined, size: 16, color: AppTheme.primaryColor),
          const SizedBox(width: 8),
          const Text(
            'Lunch break',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppTheme.primaryColor,
            ),
          ),
          const Spacer(),
          const Text('60 min', style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildPeriodRow({
    required int index,
    required String subject,
    required String teacher,
    required String room,
    required Map<String, String> time,
    required bool isCurrent,
    required bool isDone,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Opacity(
        opacity: isDone ? 0.55 : 1.0,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 44,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: 6),
                  Text(
                    time['start']!,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: isCurrent ? AppTheme.primaryColor : AppTheme.textPrimary,
                    ),
                  ),
                  Text(
                    time['end']!,
                    style: const TextStyle(fontSize: 9, color: AppTheme.textMuted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: isCurrent ? AppTheme.darkGradient : null,
                  color: isCurrent ? null : (isDone ? AppTheme.backgroundColor : Colors.white),
                  border: isCurrent ? null : Border.all(color: AppTheme.borderColor),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: isCurrent ? Colors.white.withOpacity(0.2) : AppTheme.cardBg,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: isCurrent ? Colors.white : AppTheme.primaryColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (isCurrent)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'NOW',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ),
                        if (isDone)
                          const Icon(Icons.check, size: 14, color: AppTheme.textSecondary),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subject,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: isCurrent ? Colors.white : AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$teacher | Room $room',
                      style: TextStyle(
                        fontSize: 11,
                        color: isCurrent ? Colors.white.withOpacity(0.85) : AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
