import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/entities/course/course.dart';
import '../providers/course_provider.dart';
import 'course_card.dart';

class CourseCarousel extends ConsumerStatefulWidget {
  final List<Course> courses;
  const CourseCarousel({super.key, required this.courses});

  @override
  ConsumerState<CourseCarousel> createState() => CourseCarouselState();
}

class CourseCarouselState extends ConsumerState<CourseCarousel> {
  late final PageController _controller;

  List<List<Course>> get _pages {
    final pages = <List<Course>>[];
    for (var i = 0; i < widget.courses.length; i += 4) {
      pages.add(widget.courses.sublist(
        i,
        (i + 4) > widget.courses.length ? widget.courses.length : i + 4,
      ));
    }
    return pages;
  }

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.88);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = ref.watch(courseNotifierProvider).currentCarouselPage;
    final pages = _pages;

    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.75,
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (p) => ref.read(courseNotifierProvider.notifier).setCarouselPage(p),
            itemCount: pages.length,
            itemBuilder: (_, pageIndex) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.62,
                ),
                itemCount: pages[pageIndex].length,
                itemBuilder: (_, i) => CourseCard(course: pages[pageIndex][i]),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(pages.length, (i) {
            final isActive = i == current;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: isActive ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFF1798E0)
                    : Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}