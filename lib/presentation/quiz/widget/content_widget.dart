import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/quiz.dart';
import '../provider/quiz_provider.dart';
import 'package:flutter/material.dart';

import 'option_widget.dart';
class Content extends ConsumerWidget {
  final Quiz quiz;
  final QuizState state;
  const Content({super.key, required this.quiz, required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(quizProvider(quiz).notifier);
    final question = quiz.questions[state.currentIndex];
    final total = quiz.questions.length;
    final current = state.currentIndex;
    final isLast = current == total - 1;
    final hasSelected = state.selectedOptionId != null;

    return Column(
      children: [
        // ── Header + barra progreso ────────────────────────────
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.close_rounded,
                          color: Colors.white54, size: 18),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      quiz.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.montserrat(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  // Timer badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color:
                      const Color(0xFF1798E0).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: const Color(0xFF1798E0)
                              .withValues(alpha: 0.3)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.timer_outlined,
                            color: Color(0xFF1798E0), size: 13),
                        const SizedBox(width: 4),
                        Text(
                          '${quiz.time_limit_minutes} min',
                          style: GoogleFonts.montserrat(
                            fontSize: 11,
                            color: const Color(0xFF1798E0),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Barra progreso
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: (current + 1) / total,
                  minHeight: 5,
                  backgroundColor: Colors.white.withValues(alpha: 0.07),
                  valueColor:
                  const AlwaysStoppedAnimation(Color(0xFF1798E0)),
                ),
              ),
            ],
          ),
        ),

        // ── Pregunta + opciones ───────────────────────────────
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Contador
                Text(
                  'Pregunta ${current + 1} de $total',
                  style: GoogleFonts.montserrat(
                    fontSize: 12,
                    color: const Color(0xFF1798E0),
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 12),

                // Texto pregunta
                Text(
                  question.text,
                  style: GoogleFonts.montserrat(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.4,
                  ),
                ),

                // Imagen adjunta
                if (question.attachment != null) ...[
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      question.attachment!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const SizedBox(),
                    ),
                  ),
                ],

                const SizedBox(height: 28),

                // Opciones
                ...question.options.map((option) => OptionQuize(
                  option: option,
                  isSelected: state.selectedOptionId == option.id,
                  onTap: () => notifier.selectOption(option.id),
                )),
              ],
            ),
          ),
        ),

        // ── Botón acción ───────────────────────────────────────
        Container(
          padding: EdgeInsets.fromLTRB(
              20, 12, 20, MediaQuery.of(context).padding.bottom + 12),
          decoration: BoxDecoration(
            color: const Color(0xFF040C14),
            border: Border(
                top: BorderSide(
                    color: Colors.white.withValues(alpha: 0.06))),
          ),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: hasSelected
                  ? () => isLast ? notifier.finish() : notifier.nextQuestion()
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: hasSelected
                    ? const Color(0xFF1798E0)
                    : const Color(0xFF1798E0).withValues(alpha: 0.15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: Text(
                isLast ? 'Finalizar Quiz' : 'Siguiente pregunta',
                style: GoogleFonts.montserrat(
                  color: hasSelected ? Colors.white : Colors.white30,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
