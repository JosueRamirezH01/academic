
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/course.dart';
import '../../home/providers/course_provider.dart';
import '../../home/widgets/top_bar.dart';
import '../provider/video_provider.dart';
import '../widgets/buttons.dart';
import '../widgets/category_widget.dart';
import '../widgets/video_class_widget.dart';

class VideoFeedScreen extends ConsumerWidget {
  final String courserId;
  const VideoFeedScreen({super.key, required this.courserId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final course = ref.watch(
      courseNotifierProvider.select(
            (s) => s.course.firstWhere(
              (c) => c.id.toString() == courserId,
          orElse: () => throw Exception('Curso no encontrado'),
        ),
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF040C14),
      body: SafeArea(
        child: _VideoPageContent(course: course),
      ),
    );
  }
}

class _VideoPageContent extends ConsumerWidget {
  final Course course;
  const _VideoPageContent({required this.course});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoState = ref.watch(videoPlayerProvider(course));

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: TopBar(option: '2',)),
        const SliverToBoxAdapter(child: SizedBox(height: 16)),

        SliverToBoxAdapter(
          child: VideoClaseItem(course: course, isActive: true),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 12)),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _ProgressBar(
              progress: videoState.progressFraction,
              completed: videoState.completedLessonIds.length,
              total: videoState.lessons.length,
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 12)),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ActionButtons(course: course),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 8)),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CategoryWidget(course: course),
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }
}


class _ProgressBar extends StatelessWidget {
  final double progress;
  final int completed;
  final int total;

  const _ProgressBar({
    required this.progress,
    required this.completed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tu progreso',
              style: GoogleFonts.montserrat(
                fontSize: 12,
                color: Colors.white54,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '$completed/$total clases',
              style: GoogleFonts.montserrat(
                fontSize: 12,
                color: const Color(0xFF1798E0),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: Colors.white.withValues(alpha: 0.08),
            valueColor:
            const AlwaysStoppedAnimation(Color(0xFF1798E0)),
          ),
        ),
      ],
    );
  }
}


