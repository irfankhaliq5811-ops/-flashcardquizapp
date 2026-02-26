import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  final List<Flashcard> flashcards;

  const QuizScreen({super.key, required this.flashcards});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  bool _showAnswer = false;

  void _nextCard() {
    if (_currentIndex < widget.flashcards.length - 1) {
      setState(() {
        _currentIndex++;
        _showAnswer = false;
      });
    }
  }

  void _previousCard() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
        _showAnswer = false;
      });
    }
  }

  void _toggleAnswer() {
    setState(() {
      _showAnswer = !_showAnswer;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.flashcards.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz')),
        body: const Center(child: Text('No flashcards available.')),
      );
    }

    final currentCard = widget.flashcards[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Quiz - ${_currentIndex + 1} / ${widget.flashcards.length}',
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              // The Flashcard Item itself
              GestureDetector(
                onTap: _toggleAnswer,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        final rotateAnim = Tween(
                          begin: 3.14,
                          end: 0.0,
                        ).animate(animation);
                        return AnimatedBuilder(
                          animation: rotateAnim,
                          builder: (context, child) {
                            return Transform(
                              transform: Matrix4.rotationY(rotateAnim.value),
                              alignment: Alignment.center,
                              child: child,
                            );
                          },
                          child: child,
                        );
                      },
                  child: Container(
                    key: ValueKey<bool>(_showAnswer),
                    height: 350,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: _showAnswer ? AppTheme.cardGradient : null,
                      color: _showAnswer ? null : Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: _showAnswer
                              ? AppTheme.secondaryColor.withValues(alpha: 0.15)
                              : Colors.grey.withValues(alpha: 0.12),
                          blurRadius: 24,
                          offset: const Offset(0, 12),
                        ),
                      ],
                      border: Border.all(
                        color: _showAnswer
                            ? AppTheme.secondaryColor.withValues(alpha: 0.3)
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: _showAnswer
                                  ? AppTheme.secondaryColor.withValues(
                                      alpha: 0.1,
                                    )
                                  : AppTheme.primaryStatusColor.withValues(
                                      alpha: 0.1,
                                    ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              _showAnswer ? 'Answer' : 'Question',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: _showAnswer
                                    ? AppTheme.secondaryColor
                                    : AppTheme.primaryStatusColor,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            _showAnswer
                                ? currentCard.answer
                                : currentCard.question,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: _showAnswer
                                  ? FontWeight.w500
                                  : FontWeight.bold,
                              color: AppTheme.textDark,
                              height: 1.3,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const Spacer(),
                          Icon(
                            Icons.touch_app_rounded,
                            color: Colors.grey.shade400,
                            size: 28,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              // Bottom Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FloatingActionButton(
                    heroTag: 'prev',
                    onPressed: _currentIndex > 0 ? _previousCard : null,
                    backgroundColor: _currentIndex > 0
                        ? Colors.white
                        : Colors.grey.shade200,
                    elevation: _currentIndex > 0 ? 4 : 0,
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: _currentIndex > 0
                          ? AppTheme.textDark
                          : Colors.grey.shade400,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryStatusColor.withValues(
                            alpha: 0.4,
                          ),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: _toggleAnswer,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                      ),
                      child: Text(
                        _showAnswer ? 'Hide Answer' : 'Show Answer',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                  FloatingActionButton(
                    heroTag: 'next',
                    onPressed: _currentIndex < widget.flashcards.length - 1
                        ? _nextCard
                        : null,
                    backgroundColor:
                        _currentIndex < widget.flashcards.length - 1
                        ? Colors.white
                        : Colors.grey.shade200,
                    elevation: _currentIndex < widget.flashcards.length - 1
                        ? 4
                        : 0,
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: _currentIndex < widget.flashcards.length - 1
                          ? AppTheme.textDark
                          : Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
