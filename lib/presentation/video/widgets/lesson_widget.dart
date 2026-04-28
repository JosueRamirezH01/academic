import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/lesson.dart';
class LessonRow extends StatelessWidget {
  final Lesson lesson;
  final bool isCurrent;
  final bool isPlayable;
  final VoidCallback? onTap;

  const LessonRow({super.key,
    required this.lesson,
    required this.isCurrent,
    required this.isPlayable,
    this.onTap,
  });

  String _fmt(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: isCurrent ? const Color(0xFF1E3048) : const Color(0xFF0D1F30),
          border: Border.all(color: isCurrent ? Color(0xFF37A9CC).withValues(alpha: 0.35) : Colors.transparent)
        ),
        width: MediaQuery.of(context).size.width * 0.8,
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.fromLTRB(10, 10, 16, 10),
        child: Row(
          children: [
            // Título
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: GoogleFonts.montserrat(
                      fontSize: 12,
                      fontWeight:
                      isCurrent ? FontWeight.w500 : FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Icon(
                        lesson.type == 'video'
                            ? Icons.videocam_outlined
                            : Icons.quiz_outlined,
                        size: 11,
                        color: Colors.white30,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _fmt(lesson.duration),
                        style: GoogleFonts.montserrat(
                          fontSize: 10,
                          color: Colors.white30,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 32,
              child: isCurrent
                  ? const Icon(Icons.play_circle_fill_rounded,
                  color: Color(0xFF1798E0), size: 22)
                  : Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isPlayable
                        ? Colors.white.withValues(alpha: 0.25)
                        : Colors.white.withValues(alpha: 0.1),
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
