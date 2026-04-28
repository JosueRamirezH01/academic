import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/final_exam.dart';
import '../../../domain/entities/course/quiz.dart';
class FinalExamTile extends StatelessWidget {
  final FinalExam finalExam;
  const FinalExamTile({super.key, required this.finalExam});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: InkWell(
        onTap: () => context.push('/quiz_intro', extra: finalExam.toQuiz()),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF1798E0).withValues(alpha: 0.15),
                const Color(0xFF0D1F30),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFF1798E0).withValues(alpha: 0.4),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      finalExam.title,
                      style: GoogleFonts.montserrat(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Text('${finalExam.questions.length} preguntas',
                            style: GoogleFonts.montserrat(
                                fontSize: 10, color: Colors.white38)),
                        const SizedBox(width: 6),
                        const _Dot(),
                        const SizedBox(width: 6),
                        Text('${finalExam.time_limit_minutes} min',
                            style: GoogleFonts.montserrat(
                                fontSize: 10, color: Colors.white38)),
                        const SizedBox(width: 6),
                        const _Dot(),
                        const SizedBox(width: 6),
                        Text('Mín. ${finalExam.passing_score}%',
                            style: GoogleFonts.montserrat(
                                fontSize: 10,
                                color: const Color(0xFF1798E0),
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded,
                  color: Color(0xFF1798E0), size: 14),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();
  @override
  Widget build(BuildContext context) => Container(
    width: 3, height: 3,
    decoration: const BoxDecoration(
        color: Colors.white24, shape: BoxShape.circle),
  );
}

extension FinalExamToQuiz on FinalExam {
  Quiz toQuiz() => Quiz(
    id: id,
    title: title,
    description: description,
    quiz_type: quiz_type,
    passing_score: passing_score,
    time_limit_minutes: time_limit_minutes,
    max_attempts: max_attempts,
    questions: questions,
  );
}