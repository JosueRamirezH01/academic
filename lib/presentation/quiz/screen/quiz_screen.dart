
import 'package:academic/presentation/quiz/screen/quiz_result_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/option.dart';
import '../../../domain/entities/course/quiz.dart';
import '../provider/quiz_provider.dart';
import '../widget/content_widget.dart';

class QuizScreen extends ConsumerWidget {
  final Quiz quiz;
  const QuizScreen({super.key, required this.quiz});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(quizProvider(quiz));

    return Scaffold(
      backgroundColor: const Color(0xFF040C14),
      body: SafeArea(
        child: state.isFinished
            ? ResultScreen(quiz: quiz, state: state)
            : Content(quiz: quiz, state: state),
      ),
    );
  }
}



