import 'package:flutter/material.dart';

class Club {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final int memberCount;
  final String leader;
  final String meetingSchedule;

  const Club({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.memberCount,
    required this.leader,
    required this.meetingSchedule,
  });
}

class ClubData {
  static const List<Club> allClubs = [
    Club(
      id: 'science',
      name: 'Science Club',
      description: 'Explore scientific concepts through experiments and projects',
      icon: Icons.science,
      color: Color(0xFF3C3489),
      memberCount: 42,
      leader: 'Ms. Hiwot',
      meetingSchedule: 'Wednesday, 3:00 PM',
    ),
    Club(
      id: 'sports',
      name: 'Sports Club',
      description: 'Football, basketball, and other athletic activities',
      icon: Icons.sports_soccer,
      color: Color(0xFF0F6E56),
      memberCount: 68,
      leader: 'Mr. Yonas',
      meetingSchedule: 'Monday & Thursday, 4:00 PM',
    ),
    Club(
      id: 'music',
      name: 'Music Club',
      description: 'Choir, instrumental performances, and music appreciation',
      icon: Icons.music_note,
      color: Color(0xFF854F0B),
      memberCount: 28,
      leader: 'Mr. Bereket',
      meetingSchedule: 'Tuesday, 3:30 PM',
    ),
    Club(
      id: 'art',
      name: 'Art Club',
      description: 'Painting, drawing, and creative expression',
      icon: Icons.palette,
      color: Color(0xFF993556),
      memberCount: 35,
      leader: 'Ms. Selam',
      meetingSchedule: 'Friday, 3:00 PM',
    ),
    Club(
      id: 'debate',
      name: 'Debate Club',
      description: 'Public speaking, argumentation, and critical thinking',
      icon: Icons.mic,
      color: Color(0xFF0C447C),
      memberCount: 22,
      leader: 'Mrs. Tigist',
      meetingSchedule: 'Thursday, 3:30 PM',
    ),
    Club(
      id: 'environment',
      name: 'Environment Club',
      description: 'Environmental awareness, tree planting, and sustainability',
      icon: Icons.eco,
      color: Color(0xFF3B6D11),
      memberCount: 31,
      leader: 'Mr. Dawit',
      meetingSchedule: 'Saturday, 10:00 AM',
    ),
  ];
}
