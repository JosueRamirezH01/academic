import 'package:academic/presentation/home/providers/category_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/course_provider.dart';
import 'course_card.dart';
import 'course_carrusel.dart';
enum News { energy, foods, habit, all }

class NewSection extends ConsumerWidget {
  final scrolController = ScrollController();

  NewSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catsState = ref.watch(categoriesNotifierProvider);
    final cats = catsState.categories;
    final courseState = ref.watch(courseNotifierProvider);
    final filteredCourses = courseState.filteredCourses;
    //final classesAsync = ref.watch(newClassesProvider);
    final size = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Novedades',
              style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Colors.white70)),
          const SizedBox(height: 2),
          Text('Últimas clases agregadas a la biblioteca',
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.white70)),
          const SizedBox(height: 12),
          // Filter chips
          if (catsState.isLoading)
            const SizedBox(
              height: 30,
              child: Center(child: CircularProgressIndicator()),
            )
          else if (catsState.error != null)
            const Text("Error cargando categorías")
          else
            SizedBox(
              height: size.height * 0.08,
              child: Scrollbar(
                controller: scrolController,
                thumbVisibility: true,
                thickness: 6,
                radius: const Radius.circular(10),
                child: ListView(
                  controller: scrolController,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(bottom: 24),
                  children: [
                    _Chip(
                      label: 'Todo',
                      value: null,
                      selected: courseState.selectedCategoryId == null,
                      color: const Color(0xFF1798E0),
                    ),

                    ...cats.map((c) => _Chip(
                      label: c.title!,
                      value: c.id,
                      selected: courseState.selectedCategoryId == c.id,
                      colors: _catColors(c.id!),
                    )),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 14),
          if (courseState.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (courseState.error != null)
            Text(courseState.error!, style: const TextStyle(color: Colors.red))
          else if (courseState.course.isEmpty)
              const Text('No hay cursos', style: TextStyle(color: Colors.white38))
            else if (filteredCourses.isEmpty)
                const Text('No hay cursos en esta categoría',
                    style: TextStyle(color: Colors.white38))
            else
                filteredCourses.length <= 4
                  ? GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.62,
                ),
                itemCount: filteredCourses.length,
                itemBuilder: (_, i) => CourseCard(course: filteredCourses[i]),
              )
                  : CourseCarousel(courses: filteredCourses),
        ],
      ),
    );
  }

  ({Color background, Color text, Color border}) _catColors(int cat) {
    switch (cat) {
      case 6:
        return (background: Color(0xFF8B5CF6).withValues(alpha: 0.1) , text: Color(0xFFA78BFA), border: Color(0xFF8B5CF6).withValues(alpha: 0.28)) ;
      case 7:
        return (background: Color(0xFFECF8EF) , text: Color(0xFF0E7A37), border: Color(0xFFB4E4C1));
      case 8:
        return (background: Color(0xFFF3E3F8) , text: Color(0xFF923D9A), border: Color(0xFF923D9A));
      case 9:
        return (background: Color(0xFFF3E3F8) , text: Color(0xFF923D9A), border: Color(0xFF923D9A));
      case 10:
        return (background: Color(0xFFF3E3F8) , text: Color(0xFF923D9A), border: Color(0xFF923D9A));
      default:
        return (background: Color(0xFF84C5E9) , text: Color(0xFF1798E0), border: Color(0xFF1798E0));
    }
  }
}


class _Chip extends ConsumerWidget {
  final String label;
  final int? value;
  final bool selected;
  final Color? color;
  final ({Color background, Color text, Color border})? colors;
  const _Chip({
    required this.label,
    required this.value,
    required this.selected,
    this.color,
    this.colors
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bg = selected ? (colors?.background ?? color ?? const Color(0xFF1798E0)) : const Color(0xFFF1F5F9);
    final textColor = selected ? (colors?.text ?? Colors.white) : const Color(0xFF64748B);
    final borderColor = selected ? (colors?.border ?? Colors.white) : Colors.transparent;
    return GestureDetector(
      onTap: () => ref.read(courseNotifierProvider.notifier).filterByCategory(value),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
        decoration: BoxDecoration(
          color: bg,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
      ),
    );
  }
}

