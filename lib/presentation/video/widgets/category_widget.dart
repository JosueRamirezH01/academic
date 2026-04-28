
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/course.dart';
import '../../../domain/entities/course/lesson.dart';
import '../provider/video_provider.dart';
import 'final_examen_widget.dart';
import 'modulo_widget.dart';

class CategoryWidget extends ConsumerStatefulWidget {
  final Course course;
  const CategoryWidget({super.key, required this.course});

  @override
  ConsumerState<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends ConsumerState<CategoryWidget> {
  // Módulos expandidos localmente
  final Set<int> _expanded = {};

  @override
  void initState() {
    super.initState();
    // Expandir el módulo de la lección actual al iniciar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = ref.read(videoPlayerProvider(widget.course));
      final currentLesson = state.currentLesson;
      final moduleId = _findModuleId(currentLesson);
      if (moduleId != null) setState(() => _expanded.add(moduleId));
    });
  }

  int? _findModuleId(Lesson lesson) {
    for (final m in widget.course.modules) {
      if (m.lessons.any((l) => l.id == lesson.id)) return m.id;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final videoState = ref.watch(videoPlayerProvider(widget.course));
    final currentLesson = videoState.currentLesson;
    final totalLessons = videoState.lessons.length;
    final currentIndex = videoState.currentIndex;

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF071119),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          _Header(
            course: widget.course,
            currentIndex: currentIndex,
            totalLessons: totalLessons,
          ),

          // Módulos
          ...widget.course.modules.map((module) {
            final isExpanded = _expanded.contains(module.id);
            return ModuleSection(
              module: module,
              isExpanded: isExpanded,
              currentLesson: currentLesson,
              allLessons: videoState.lessons,
              onToggle: () {
                setState(() {
                  if (isExpanded) {
                    _expanded.remove(module.id);
                  } else {
                    _expanded.add(module.id);
                  }
                });
              },
              onLessonTap: (lesson) {
                final idx = videoState.lessons.indexWhere((l) => l.id == lesson.id);
                if (idx != -1) {
                  ref.read(videoPlayerProvider(widget.course).notifier).goTo(idx);
                }
              },
            );
          }),
          if (widget.course.final_exam != null)
            FinalExamTile(finalExam: widget.course.final_exam!),

          const SizedBox(height: 8),
        ],
      ),
    );
  }
}


class _Header extends StatelessWidget {
  final Course course;
  final int currentIndex;
  final int totalLessons;

  const _Header({
    required this.course,
    required this.currentIndex,
    required this.totalLessons,
  });

  @override
  Widget build(BuildContext context) {
    final progress = totalLessons > 0 ? currentIndex + 1 / totalLessons : 0.0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.menu_book_rounded,
                  color: Color(0xFF1798E0), size: 18),
              const SizedBox(width: 8),
              Text(
                'Contenido del curso',
                style: GoogleFonts.montserrat(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              Text(
                '${currentIndex + 1}/$totalLessons',
                style: GoogleFonts.montserrat(
                  fontSize: 12,
                  color: const Color(0xFF1798E0),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF1798E0)),
            ),
          ),
          const SizedBox(height: 15),
          Text(course.title, style: GoogleFonts.montserrat(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),),
          const SizedBox(height: 8),
          Divider(color: Color(0xFF37A9CC).withValues(alpha: 0.1),)
        ],
      ),
    );
  }
}

