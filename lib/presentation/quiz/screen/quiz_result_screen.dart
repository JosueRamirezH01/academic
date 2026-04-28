import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/quiz.dart';
import '../provider/quiz_provider.dart';
import '../widget/statCard_widget.dart';
class ResultScreen extends StatelessWidget {
  final Quiz quiz;
  final QuizState state;
  const ResultScreen({super.key, required this.quiz, required this.state});

  @override
  Widget build(BuildContext context) {
    final total = quiz.questions.length;
    final score = state.scorePercent(total);
    final passed = score >= quiz.passing_score;
    final answered = state.correctCount(total);
    final color =
    passed ? const Color(0xFF22C55E) : const Color(0xFFEF4444);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 32),

          // Ícono
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.1),
              border:
              Border.all(color: color.withValues(alpha: 0.3), width: 2),
            ),
            child: Icon(
              passed
                  ? Icons.emoji_events_rounded
                  : Icons.refresh_rounded,
              color: color,
              size: 48,
            ),
          ),
          const SizedBox(height: 24),

          Text(
            passed ? '¡Aprobado!' : 'Inténtalo de nuevo',
            style: GoogleFonts.montserrat(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            passed
                ? 'Has superado el quiz con éxito'
                : 'Necesitas ${quiz.passing_score}% para aprobar',
            style: GoogleFonts.montserrat(
                fontSize: 14, color: Colors.white54),
          ),
          const SizedBox(height: 40),

          // Score
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.08),
              border: Border.all(color: color, width: 3),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${score.toStringAsFixed(0)}%',
                  style: GoogleFonts.montserrat(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
                Text(
                  '$answered/$total contestadas',
                  style: GoogleFonts.montserrat(
                      fontSize: 11, color: Colors.white54),
                ),
              ],
            ),
          ),
          const SizedBox(height: 36),

          // Stats
          Row(
            children: [
              StatCard(
                label: 'Puntaje mínimo',
                value: '${quiz.passing_score}%',
                color: const Color(0xFF1798E0),
              ),
              const SizedBox(width: 10),
              StatCard(
                label: 'Tu puntaje',
                value: '${score.toStringAsFixed(0)}%',
                color: color,
              ),
              const SizedBox(width: 10),
              StatCard(
                label: 'Intentos máx.',
                value: '${quiz.max_attempts}',
                color: const Color(0xFF1798E0),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Botón volver
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1798E0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: Text(
                'Volver al curso',
                style: GoogleFonts.montserrat(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
