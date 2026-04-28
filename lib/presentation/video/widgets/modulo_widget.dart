import 'package:academic/presentation/quiz/screen/quiz_intro_screen.dart';
import 'package:academic/presentation/video/widgets/quiz_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/lesson.dart';
import '../../../domain/entities/course/module.dart';
import '../../../domain/entities/course/quiz.dart';
import '../../quiz/screen/quiz_screen.dart';
import 'lesson_widget.dart';
class ModuleSection extends StatelessWidget {
  final Module module;
  final bool isExpanded;
  final Lesson currentLesson;
  final List<Lesson> allLessons;
  final VoidCallback onToggle;
  final void Function(Lesson) onLessonTap;


  const ModuleSection({super.key,
    required this.module,
    required this.isExpanded,
    required this.currentLesson,
    required this.allLessons,
    required this.onToggle,
    required this.onLessonTap,
  });

  bool _lessonIsPlayable(Lesson lesson) => allLessons.any((l) => l.id == lesson.id);

  @override
  Widget build(BuildContext context) {
    final total = module.lessons.length;
    final hasQuiz = module.quiz != null;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          // Header del módulo
          InkWell(
            onTap: onToggle,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              decoration: BoxDecoration(
                color: isExpanded ? const Color(0xFF0D1F30) : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border(
                  left: BorderSide(
                    color: isExpanded ? const Color(0xFF1798E0) : Colors.transparent,
                    width: 5,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      module.title,
                      style: GoogleFonts.montserrat(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isExpanded ? Colors.white : Colors.white.withValues(alpha: 0.75),
                      ),
                    ),
                  ),
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Color(0xFF37A9CC).withValues(alpha: 0.12),
                    child: Text(
                      '0/$total',
                      style: GoogleFonts.montserrat(
                        fontSize: 11,
                        color: Colors.white38,
                      ),
                    ),
                  ),
                  /*AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 220),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: isExpanded ? const Color(0xFF1798E0) : Colors.white38,
                      size: 22,
                    ),
                  ),*/
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          // Lecciones
          AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOut,
            child: isExpanded
                ? Column(
              children: [
                // Lecciones
                ...module.lessons.map((lesson) {
                  final isCurrent = lesson.id == currentLesson.id;
                  final isPlayable = _lessonIsPlayable(lesson);
                  return Column(
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: LessonRow(
                          lesson: lesson,
                          isCurrent: isCurrent,
                          isPlayable: isPlayable,
                          onTap: isPlayable ? () => onLessonTap(lesson) : null,
                        ),
                      ),
                      SizedBox(height: 10,)
                    ],
                  );
                }),

                if (hasQuiz)
                  QuizTile(
                    quiz: module.quiz!,
                    onTap: () => context.push('/quiz_intro', extra: module.quiz!),
                    ),
              ],
            )
                : const SizedBox.shrink(),
          ),

          Divider(
            height: 1,
            color: Colors.white.withValues(alpha: 0.06),
          ),
        ],
      ),
    );
  }
}

