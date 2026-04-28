import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../domain/entities/course/course.dart';
import '../provider/video_provider.dart';

class ActionButtons extends ConsumerWidget {
  final Course course;
  const ActionButtons({super.key, required this.course});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoState = ref.watch(videoPlayerProvider(course));
    final notifier = ref.read(videoPlayerProvider(course).notifier);
    final isCompleted = videoState.currentIsCompleted;

    return Row(
      children: [
        //Marcar completado
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => notifier.markCurrentCompleted(),
            style: ElevatedButton.styleFrom(
              backgroundColor: isCompleted
                  ? const Color(0xFF1798E0).withValues(alpha: 0.15)
                  : const Color(0xFF162230),
              side: BorderSide(
                color: isCompleted
                    ? const Color(0xFF1798E0)
                    : const Color(0xFF37A9CC).withValues(alpha: 0.18),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            icon: Icon(
              isCompleted
                  ? Icons.check_circle_rounded
                  : Icons.check_circle_outline,
              color: isCompleted
                  ? const Color(0xFF1798E0)
                  : const Color(0xFFA8C4D8),
              size: 18,
            ),
            label: Text(
              isCompleted ? 'Completado' : 'Marcar completado',
              style: GoogleFonts.montserrat(
                color: isCompleted
                    ? const Color(0xFF1798E0)
                    : Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        //  Siguiente
        Container(
          height: MediaQuery.of(context).size.height * 0.06,
          decoration: BoxDecoration(
            gradient: videoState.hasNext
                ? const LinearGradient(
              colors: [Color(0xFF0F79C7), Color(0xFF37A9CC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
                : const LinearGradient(
              colors: [Color(0xFF1E2A38), Color(0xFF1E2A38)],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: ElevatedButton.icon(
            onPressed: videoState.hasNext ? notifier.next : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16),
            ),
            icon: Icon(
              Icons.arrow_forward,
              color: videoState.hasNext
                  ? Colors.white
                  : Colors.white38,
              size: 18,
            ),
            label: Text(
              'Siguiente',
              style: GoogleFonts.montserrat(
                color: videoState.hasNext
                    ? Colors.white
                    : Colors.white38,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
