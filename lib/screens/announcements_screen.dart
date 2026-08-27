import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/announcement.dart';
import '../services/firestore_service.dart';
import '../utils/theme.dart';
import '../utils/constants.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  AnnouncementCategory? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          _buildHeader(),
          _buildCategoryFilter(),
          Expanded(child: _buildAnnouncementList()),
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
            child: const Icon(Icons.school, size: 20, color: Colors.white),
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
                  'News',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                const Center(child: Icon(Icons.notifications_none, color: AppTheme.primaryColor, size: 20)),
                Positioned(
                  top: 8,
                  right: 9,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.cardBg, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    final categories = [
      {'value': null, 'label': 'All'},
      {'value': AnnouncementCategory.urgent, 'label': 'Urgent'},
      {'value': AnnouncementCategory.event, 'label': 'Event'},
      {'value': AnnouncementCategory.holiday, 'label': 'Holiday'},
      {'value': AnnouncementCategory.exam, 'label': 'Exam'},
      {'value': AnnouncementCategory.general, 'label': 'General'},
    ];

    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final value = cat['value'] as AnnouncementCategory?;
          final isSelected = _selectedCategory == value;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedCategory = value),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primaryDark : AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  cat['label'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                    color: isSelected ? Colors.white : AppTheme.textSecondary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAnnouncementList() {
    return StreamBuilder<List<Announcement>>(
      stream: _firestoreService.getAnnouncements(category: _selectedCategory),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final list = (snapshot.data == null || snapshot.data!.isEmpty)
            ? _sampleAnnouncements()
            : snapshot.data!;

        if (list.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox_outlined, size: 60, color: AppTheme.textMuted),
                SizedBox(height: 12),
                Text('No announcements', style: TextStyle(color: AppTheme.textSecondary)),
              ],
            ),
          );
        }

        final filtered = _selectedCategory != null
            ? list.where((a) => a.category == _selectedCategory).toList()
            : list;

        final pinned = filtered.where((a) => a.pinned).toList();
        final today = filtered.where((a) =>
            !a.pinned && DateTime.now().difference(a.createdAt).inHours < 24).toList();
        final earlier = filtered.where((a) =>
            !a.pinned && DateTime.now().difference(a.createdAt).inHours >= 24).toList();

        return ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20).copyWith(bottom: 100),
          children: [
            ...pinned.map(_buildPinnedCard),
            if (today.isNotEmpty) _buildSectionHeader('Today'),
            ...today.map(_buildRegularCard),
            if (earlier.isNotEmpty) _buildSectionHeader('Earlier'),
            ...earlier.map(_buildRegularCard),
          ],
        );
      },
    );
  }

  Widget _buildSectionHeader(String label) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 10),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          fontSize: 11,
          color: AppTheme.textSecondary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildPinnedCard(Announcement a) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        gradient: AppTheme.darkGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'PINNED',
                  style: TextStyle(fontSize: 10, color: Colors.white, letterSpacing: 0.5),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  a.category.label.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppTheme.primaryDark,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            a.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            a.body,
            style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.9), height: 1.5),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              CircleAvatar(
                radius: 13,
                backgroundColor: Colors.white,
                child: Text(
                  a.authorName.substring(0, 2).toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.primaryDark,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${a.authorName} | ${_timeAgo(a.createdAt)}',
                style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.9)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRegularCard(Announcement a) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: a.category.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(a.category.icon, size: 20, color: a.category.color),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: a.category.color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        a.category.label,
                        style: TextStyle(
                          fontSize: 10,
                          color: a.category.color,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      a.title,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            a.body,
            style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary, height: 1.5),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.only(top: 10),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppTheme.borderColor, width: 0.5)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(a.authorName, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                Text(_timeAgo(a.createdAt),
                    style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 60) return '${diff.inMinutes} min';
    if (diff.inHours < 24) return '${diff.inHours} hour${diff.inHours > 1 ? 's' : ''}';
    if (diff.inDays < 7) return '${diff.inDays} day${diff.inDays > 1 ? 's' : ''}';
    return DateFormat('MMM dd').format(date);
  }

  List<Announcement> _sampleAnnouncements() {
    final now = DateTime.now();
    return [
      Announcement(
        id: '1',
        title: 'Math exam room change',
        body: 'Tomorrow\'s math exam will be held in Room 204 instead of Room 108. Please arrive 15 minutes early.',
        category: AnnouncementCategory.urgent,
        pinned: true,
        createdAt: now.subtract(const Duration(minutes: 5)),
        createdBy: 'admin',
        authorName: 'Principal Abebe',
      ),
      Announcement(
        id: '2',
        title: 'Annual sports day announced',
        body: 'The annual sports day will be held on September 12. Registration open until September 5.',
        category: AnnouncementCategory.event,
        createdAt: now.subtract(const Duration(minutes: 20)),
        createdBy: 'admin',
        authorName: 'Sports master',
      ),
      Announcement(
        id: '3',
        title: 'Parent-teacher meeting',
        body: 'Termly parent-teacher meeting scheduled for August 30 from 2 PM at the main hall.',
        category: AnnouncementCategory.general,
        createdAt: now.subtract(const Duration(hours: 1)),
        createdBy: 'admin',
        authorName: 'Administration',
      ),
      Announcement(
        id: '4',
        title: 'Meskel holiday',
        body: 'The school will be closed on September 27 for the Meskel celebration.',
        category: AnnouncementCategory.holiday,
        createdAt: now.subtract(const Duration(hours: 4)),
        createdBy: 'admin',
        authorName: 'Administration',
      ),
      Announcement(
        id: '5',
        title: 'Science fair winners announced',
        body: 'Congratulations to Grade 10 students who won first place at the regional science fair.',
        category: AnnouncementCategory.event,
        createdAt: now.subtract(const Duration(hours: 6)),
        createdBy: 'admin',
        authorName: 'Ms. Hiwot',
      ),
      Announcement(
        id: '6',
        title: 'End of semester exams schedule',
        body: 'Final exams will start on August 26. Check the exam schedule page for details.',
        category: AnnouncementCategory.exam,
        createdAt: now.subtract(const Duration(days: 1)),
        createdBy: 'admin',
        authorName: 'Administration',
      ),
    ];
  }
}
