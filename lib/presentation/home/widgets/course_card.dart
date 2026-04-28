import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../domain/entities/course/course.dart';

class CourseCard extends ConsumerWidget {
  final Course course;
  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tagTitle = course.tags.isNotEmpty ? course.tags.first.title : '';
    final instructorName = course.instructor.name;

    return GestureDetector(
      onTap: () {
        print('PRESIONAME DETAILS');
        context.go('/video_player/${course.id}');
      },
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFF0B1520),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.12,
                  width: double.infinity,
                  child: course.preview_image != null
                      ? Image.network(
                    course.preview_image!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _PlaceholderThumb(tagTitle: tagTitle!),
                  )
                      : _PlaceholderThumb(tagTitle: tagTitle!),
                ),
              ),
            ),

            const SizedBox(height: 8),

            if (tagTitle!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    border: Border.all(color: _chipColor(tagTitle)),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    tagTitle,
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: _chipColor(tagTitle),
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 6),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                course.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.3,
                ),
              ),
            ),

            const SizedBox(height: 6),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(Icons.play_circle_outline_rounded, size: 13, color: Colors.white38),
                  const SizedBox(width: 4),
                  Text(
                    '${course.total_lessons} lecciones',
                    style: GoogleFonts.poppins(fontSize: 10, color: Colors.white38),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: 0,
                  minHeight: 3,
                  backgroundColor: Colors.white10,
                  valueColor: AlwaysStoppedAnimation<Color>(_chipColor(tagTitle)),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundImage: course.instructor.image != null
                        ? NetworkImage(course.instructor.image!)
                        : null,
                    backgroundColor: const Color(0xFF1E3A8A),
                    child: course.instructor.image == null
                        ? Text(
                      instructorName.isNotEmpty ? instructorName[0] : '?',
                      style: const TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    )
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          instructorName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: Colors.white70,
                          ),
                        ),
                        Text(
                          course.instructor.role,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(fontSize: 9, color: Colors.white38),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _chipColor(String tag) {
    switch (tag.toLowerCase()) {
      case 'blockchain':  return const Color(0xFFF59E0B);
      case 'trading':     return const Color(0xFF0EA5E9);
      case 'programación':
      case 'programacion': return const Color(0xFF10B981);
      default:            return const Color(0xFF6366F1);
    }
  }
}

class _PlaceholderThumb extends StatelessWidget {
  final String tagTitle;
  const _PlaceholderThumb({required this.tagTitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: _gradColors(tagTitle),
        ),
      ),
      child: Center(
        child: Icon(
          Icons.play_circle_fill_rounded,
          color: Colors.white.withValues(alpha: 0.3),
          size: 40,
        ),
      ),
    );
  }

  List<Color> _gradColors(String tag) {
    switch (tag.toLowerCase()) {
      case 'blockchain':   return [const Color(0xFFF59E0B), const Color(0xFFD97706)];
      case 'trading':      return [const Color(0xFF0EA5E9), const Color(0xFF0284C7)];
      case 'programación':
      case 'programacion': return [const Color(0xFF10B981), const Color(0xFF059669)];
      default:             return [const Color(0xFF6366F1), const Color(0xFF4F46E5)];
    }
  }
}