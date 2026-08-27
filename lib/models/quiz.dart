class Question {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String? explanation;

  const Question({
    required this.question,
    required this.options,
    required this.correctIndex,
    this.explanation,
  });
}

class Quiz {
  final String id;
  final String title;
  final String subject;
  final String gradeLevel;
  final int durationMinutes;
  final List<Question> questions;

  const Quiz({
    required this.id,
    required this.title,
    required this.subject,
    required this.gradeLevel,
    required this.durationMinutes,
    required this.questions,
  });
}

class QuizData {
  static const List<Quiz> allQuizzes = [
    Quiz(
      id: 'math_10_1',
      title: 'Algebra Basics',
      subject: 'Mathematics',
      gradeLevel: '10',
      durationMinutes: 10,
      questions: [
        Question(
          question: 'What is the value of x in 2x + 5 = 15?',
          options: ['3', '5', '7', '10'],
          correctIndex: 1,
          explanation: '2x = 15 - 5 = 10, so x = 5',
        ),
        Question(
          question: 'Solve for y: 3y - 6 = 9',
          options: ['3', '5', '4', '6'],
          correctIndex: 1,
          explanation: '3y = 15, so y = 5',
        ),
        Question(
          question: 'What is (x + 2)(x + 3) expanded?',
          options: [
            'x squared + 5x + 6',
            'x squared + 6x + 5',
            'x squared + 2x + 3',
            'x squared + 5x + 5',
          ],
          correctIndex: 0,
          explanation: 'Using FOIL: x times x + x times 3 + 2 times x + 2 times 3',
        ),
        Question(
          question: 'What is the slope of the line y = 4x + 7?',
          options: ['4', '7', '11', '-4'],
          correctIndex: 0,
          explanation: 'In y = mx + b form, m is the slope',
        ),
        Question(
          question: 'If f(x) = 2x + 1, what is f(3)?',
          options: ['5', '6', '7', '8'],
          correctIndex: 2,
          explanation: 'f(3) = 2(3) + 1 = 7',
        ),
      ],
    ),
    Quiz(
      id: 'physics_10_1',
      title: 'Motion and Forces',
      subject: 'Physics',
      gradeLevel: '10',
      durationMinutes: 10,
      questions: [
        Question(
          question: 'What is the SI unit of force?',
          options: ['Joule', 'Newton', 'Watt', 'Pascal'],
          correctIndex: 1,
        ),
        Question(
          question: 'What is the formula for velocity?',
          options: [
            'Distance / Time',
            'Time / Distance',
            'Distance times Time',
            'Mass times Acceleration',
          ],
          correctIndex: 0,
        ),
        Question(
          question: 'Newton\'s first law is also known as?',
          options: [
            'Law of Motion',
            'Law of Inertia',
            'Law of Action',
            'Law of Reaction',
          ],
          correctIndex: 1,
        ),
        Question(
          question: 'What is the acceleration due to gravity on Earth?',
          options: ['5.8 m/s²', '9.8 m/s²', '10.8 m/s²', '12 m/s²'],
          correctIndex: 1,
        ),
      ],
    ),
    Quiz(
      id: 'english_10_1',
      title: 'Grammar Essentials',
      subject: 'English',
      gradeLevel: '10',
      durationMinutes: 8,
      questions: [
        Question(
          question: 'Which is the correct sentence?',
          options: [
            'She don\'t like coffee',
            'She doesn\'t likes coffee',
            'She doesn\'t like coffee',
            'She not like coffee',
          ],
          correctIndex: 2,
        ),
        Question(
          question: 'What is the past tense of "run"?',
          options: ['runned', 'ran', 'runing', 'runt'],
          correctIndex: 1,
        ),
        Question(
          question: 'Choose the correct article: "___ apple a day keeps the doctor away"',
          options: ['A', 'An', 'The', 'No article'],
          correctIndex: 1,
        ),
      ],
    ),
    Quiz(
      id: 'bio_10_1',
      title: 'Cell Biology',
      subject: 'Biology',
      gradeLevel: '10',
      durationMinutes: 10,
      questions: [
        Question(
          question: 'What is the powerhouse of the cell?',
          options: ['Nucleus', 'Mitochondria', 'Ribosome', 'Golgi apparatus'],
          correctIndex: 1,
        ),
        Question(
          question: 'Which organelle contains DNA?',
          options: ['Mitochondria', 'Ribosome', 'Nucleus', 'Cytoplasm'],
          correctIndex: 2,
        ),
        Question(
          question: 'Photosynthesis primarily occurs in which cell part?',
          options: ['Nucleus', 'Chloroplast', 'Mitochondria', 'Cell wall'],
          correctIndex: 1,
        ),
      ],
    ),
  ];

  static List<Quiz> forGrade(String grade) {
    return allQuizzes.where((q) => q.gradeLevel == grade).toList();
  }
}
