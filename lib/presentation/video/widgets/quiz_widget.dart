import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/quiz.dart';
class QuizTile extends StatelessWidget {
  final Quiz quiz;
  final VoidCallback onTap;

  const QuizTile({super.key, required this.quiz, required this.onTap});


  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.fromLTRB(10, 10, 16, 10),
          decoration: BoxDecoration(
            color: const Color(0xFF0F2336),
            borderRadius: BorderRadius.circular(10), // ← mismo radius
            border: Border.all(
              color: const Color(0xFF1798E0).withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            children: [
              // Info — igual estructura que LessonRow
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quiz.title,
                      style: GoogleFonts.montserrat(
                        fontSize: 12,
                        fontWeight: FontWeight.w400, // igual que lección normal
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(Icons.quiz_outlined,
                            size: 11, color: Colors.white30),
                        const SizedBox(width: 4),
                        Text(
                          '${quiz.questions.length} preg · ${quiz.time_limit_minutes} min',
                          style: GoogleFonts.montserrat(
                              fontSize: 10, color: Colors.white30),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              // Ícono derecha — mismo espacio que el círculo de LessonRow
              SizedBox(
                width: 32,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF1798E0).withValues(alpha: 0.12),
                    border: Border.all(
                      color: const Color(0xFF1798E0).withValues(alpha: 0.4),
                      width: 1.5,
                    ),
                  ),
                  child: const Icon(Icons.question_mark,
                      color: Color(0xFF1798E0), size: 11),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
