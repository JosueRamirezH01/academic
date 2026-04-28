
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/quiz.dart';

class QuizIntroScreen extends StatelessWidget {
  final Quiz quiz;
  const QuizIntroScreen({super.key, required this.quiz});
  bool get _isFinal => quiz.quiz_type == 'final';

  @override
  Widget build(BuildContext context) {
    // Simula intentos usados — conectar con API cuando esté disponible
    const usedAttempts = 1;
    final maxAttempts = quiz.max_attempts;
    final remainingAttempts = maxAttempts - usedAttempts;

    return Scaffold(
      backgroundColor: const Color(0xFF040C14),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //icon superior
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: const Color(0xFF37A9CC).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFF37A9CC).withValues(alpha: 0.12),
                  ),
                ),
                child: const Icon(
                  Icons.check_box_outlined,
                  color: Color(0xFF5BBEDD),
                  size: 30,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                _isFinal ? 'EXAMEN FINAL · ${quiz.title.toUpperCase()}' : 'QUIZ DEL MÓDULO · ${quiz.title.toUpperCase()}',
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1798E0),
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 8),
              Image.asset('assets/img/container.png'),
              const SizedBox(height: 8),

              Text(
                  _isFinal ? 'Este examen evalúa todo el curso.\nDebes aprobarlo para obtener tu certificado.' : 'Este quiz evalúa tu comprensión del módulo.\nNecesitas aprobarlo para avanzar al siguiente módulo.',
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                  fontSize: 13,
                  color: Colors.white54,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 21),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    Color(0xFF101C28), 
                    Color(0xFF0F79C7).withValues(alpha: 0.12)
                  ]),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.07),
                  ),
                ),
                child: Column(
                  children: [
                    _InfoRow(
                      icon: Icons.check_rounded,
                      iconColor: const Color(0xFF22C55E),
                      text: RichText(
                        text: TextSpan(
                          style: GoogleFonts.montserrat(
                              fontSize: 13, color: Colors.white70),
                          children: [
                            TextSpan(
                              text: '${quiz.questions.length} preguntas',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white),
                            ),
                            const TextSpan(
                                text:
                                ' de opción múltiple, algunas incluyen imágenes'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _InfoRow(
                      icon: Icons.check_rounded,
                      iconColor: const Color(0xFF22C55E),
                      text: RichText(
                        text: TextSpan(
                          style: GoogleFonts.montserrat(
                              fontSize: 13, color: Colors.white70),
                          children: [
                            TextSpan(
                              text: '${quiz.time_limit_minutes} minutos',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white),
                            ),
                            const TextSpan(
                                text:
                                ' para completar el quiz · Al terminar el tiempo se envía automáticamente'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _InfoRow(
                      icon: Icons.check_rounded,
                      iconColor: const Color(0xFF22C55E),
                      text: RichText(
                        text: TextSpan(
                          style: GoogleFonts.montserrat(
                              fontSize: 13, color: Colors.white70),
                          children: [
                            TextSpan(
                              text: 'Nota mínima de ${quiz.passing_score}%',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white),
                            ),
                            const TextSpan(
                                text:
                                ' para aprobar y avanzar al siguiente módulo'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _InfoRow(
                      icon: Icons.warning_amber_rounded,
                      iconColor: const Color(0xFFF59E0B),
                      text: RichText(
                        text: TextSpan(
                          style: GoogleFonts.montserrat(
                              fontSize: 13, color: Colors.white70),
                          children: const [
                            TextSpan(
                              text: 'No puedes copiar texto',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white),
                            ),
                            TextSpan(
                                text:
                                ' ni cambiar de pestaña durante el quiz'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _InfoRow(
                      icon: Icons.warning_amber_rounded,
                      iconColor: const Color(0xFFF59E0B),
                      text: RichText(
                        text: TextSpan(
                          style: GoogleFonts.montserrat(
                              fontSize: 13, color: Colors.white70),
                          children: const [
                            TextSpan(text: 'Si cambias de ventana, '),
                            TextSpan(
                              text:
                              'el intento se registra como abandonado',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              Text(
                'Intentos disponibles',
                style: GoogleFonts.montserrat(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              // Círculos de intentos
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(maxAttempts, (i) {
                  final isUsed = i < usedAttempts;
                  final color = isUsed
                      ? const Color(0xFFEF4444)
                      : const Color(0xFF22C55E);
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color.withValues(alpha: 0.1),
                      border: Border.all(color: color, width: 2),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 10),

              Text(
                'Intento $usedAttempts usado · $remainingAttempts ${remainingAttempts == 1 ? 'intento restante' : 'intentos restantes'}',
                style: GoogleFonts.montserrat(
                  fontSize: 12,
                  color: Colors.white38,
                ),
              ),
              const SizedBox(height: 32),

              Container(
                width: _isFinal ?  MediaQuery.of(context).size.width * 0.7 : MediaQuery.of(context).size.width * 0.5 ,
                height: 52,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    Color(0xFF0F79C7),
                    Color(0xFF37A9CC)
                  ]),
                  borderRadius: BorderRadius.circular(10)
                ),
                child: ElevatedButton(
                  onPressed: remainingAttempts > 0
                      ? () => context.pushReplacement('/quiz', extra: quiz)
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    disabledBackgroundColor:  const Color(0xFF1798E0).withValues(alpha: 0.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        remainingAttempts > 0
                            ? _isFinal ? 'Comenzar examen final' : 'Comenzar quiz'
                            : 'Sin intentos disponibles',
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      if (remainingAttempts > 0) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward_rounded,
                            color: Colors.white, size: 18),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Fila de info ──────────────────────────────────────────────────────────────

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Widget text;

  const _InfoRow({
    required this.icon,
    required this.iconColor,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: iconColor, size: 18),
        const SizedBox(width: 10),
        Expanded(child: text),
      ],
    );
  }
}