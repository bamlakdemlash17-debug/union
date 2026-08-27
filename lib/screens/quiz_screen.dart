import 'package:flutter/material.dart';

import '../models/quiz.dart';
import '../utils/theme.dart';
import '../utils/constants.dart';

class QuizListScreen extends StatelessWidget {
  const QuizListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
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
                          'Practice quiz',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: QuizData.allQuizzes.length,
                itemBuilder: (context, index) {
                  final quiz = QuizData.allQuizzes[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => QuizTakerScreen(quiz: quiz)),
                      ),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.backgroundColor,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: AppTheme.borderColor),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                gradient: AppTheme.primaryGradient,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.quiz, size: 22, color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    quiz.title,
                                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    '${quiz.subject} | Grade ${quiz.gradeLevel}',
                                    style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.help_outline, size: 12, color: AppTheme.textMuted),
                                      const SizedBox(width: 4),
                                      Text('${quiz.questions.length} questions',
                                          style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                                      const SizedBox(width: 12),
                                      const Icon(Icons.timer_outlined, size: 12, color: AppTheme.textMuted),
                                      const SizedBox(width: 4),
                                      Text('${quiz.durationMinutes} min',
                                          style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_right, color: AppTheme.textMuted),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class QuizTakerScreen extends StatefulWidget {
  final Quiz quiz;

  const QuizTakerScreen({super.key, required this.quiz});

  @override
  State<QuizTakerScreen> createState() => _QuizTakerScreenState();
}

class _QuizTakerScreenState extends State<QuizTakerScreen> {
  int _currentIndex = 0;
  int? _selectedOption;
  final Map<int, int> _answers = {};
  bool _showResult = false;
  bool _showFeedback = false;

  int get _score {
    int s = 0;
    _answers.forEach((qIdx, ansIdx) {
      if (widget.quiz.questions[qIdx].correctIndex == ansIdx) s++;
    });
    return s;
  }

  void _submitAnswer() {
    if (_selectedOption == null) return;
    setState(() {
      _answers[_currentIndex] = _selectedOption!;
      _showFeedback = true;
    });
  }

  void _next() {
    if (_currentIndex + 1 < widget.quiz.questions.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _showFeedback = false;
      });
    } else {
      setState(() => _showResult = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_showResult) return _buildResult();

    final question = widget.quiz.questions[_currentIndex];
    final isCorrect = _selectedOption == question.correctIndex;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildQuizHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Question ${_currentIndex + 1} of ${widget.quiz.questions.length}',
                        style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      question.question,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, height: 1.4),
                    ),
                    const SizedBox(height: 24),
                    ...List.generate(question.options.length, (i) {
                      final selected = _selectedOption == i;
                      final correct = i == question.correctIndex;
                      final showColor = _showFeedback;

                      Color borderColor = AppTheme.borderColor;
                      Color bgColor = Colors.white;
                      Color textColor = AppTheme.textPrimary;
                      IconData? trailingIcon;

                      if (showColor) {
                        if (correct) {
                          borderColor = AppTheme.successColor;
                          bgColor = AppTheme.successColor.withOpacity(0.08);
                          textColor = AppTheme.successColor;
                          trailingIcon = Icons.check_circle;
                        } else if (selected && !correct) {
                          borderColor = AppTheme.errorColor;
                          bgColor = AppTheme.errorColor.withOpacity(0.08);
                          textColor = AppTheme.errorColor;
                          trailingIcon = Icons.cancel;
                        }
                      } else if (selected) {
                        borderColor = AppTheme.primaryColor;
                        bgColor = AppTheme.primaryColor.withOpacity(0.05);
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: InkWell(
                          onTap: _showFeedback ? null : () => setState(() => _selectedOption = i),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: bgColor,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: borderColor, width: selected || (showColor && correct) ? 2 : 1),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: borderColor.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    String.fromCharCode(65 + i),
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: textColor,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    question.options[i],
                                    style: TextStyle(fontSize: 14, color: textColor),
                                  ),
                                ),
                                if (trailingIcon != null) Icon(trailingIcon, color: textColor, size: 20),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    if (_showFeedback && question.explanation != null) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppTheme.cardBg,
                          borderRadius: BorderRadius.circular(12),
                          border: const Border(left: BorderSide(color: AppTheme.accentColor, width: 3)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  isCorrect ? Icons.check_circle : Icons.info_outline,
                                  size: 16,
                                  color: isCorrect ? AppTheme.successColor : AppTheme.warningColor,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  isCorrect ? 'Correct!' : 'Not quite',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: isCorrect ? AppTheme.successColor : AppTheme.warningColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              question.explanation!,
                              style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary, height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedOption == null
                      ? null
                      : (_showFeedback ? _next : _submitAnswer),
                  child: Text(_showFeedback
                      ? (_currentIndex + 1 < widget.quiz.questions.length ? 'Next question' : 'See results')
                      : 'Submit answer'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizHeader() {
    final progress = (_currentIndex + (_showFeedback ? 1 : 0)) / widget.quiz.questions.length;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppTheme.borderColor, width: 0.5)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppTheme.cardBg,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(Icons.close, size: 20, color: AppTheme.primaryColor),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.quiz.subject,
                        style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                    Text(widget.quiz.title,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppTheme.cardBg,
              valueColor: const AlwaysStoppedAnimation(AppTheme.primaryColor),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResult() {
    final total = widget.quiz.questions.length;
    final pct = _score / total;
    final message = pct >= 0.8
        ? 'Excellent work!'
        : pct >= 0.6
            ? 'Good job!'
            : pct >= 0.4
                ? 'Keep practicing'
                : 'Try again';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '$_score/$total',
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(message, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Text(
                'You scored ${(pct * 100).toInt()}% on ${widget.quiz.title}',
                style: const TextStyle(fontSize: 14, color: AppTheme.textSecondary),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
