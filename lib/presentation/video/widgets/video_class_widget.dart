import 'package:academic/domain/entities/course/course.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../provider/video_provider.dart';

bool _isEmbedUrl(String url) {
  return url.contains('iframe') ||
      url.contains('embed') ||
      url.contains('mediadelivery.net') ||
      url.contains('youtube.com') ||
      url.contains('vimeo.com') ||
      url.contains('bunny.net');
}

class VideoClaseItem extends ConsumerStatefulWidget {
  final Course course;
  final bool isActive;

  const VideoClaseItem({super.key, required this.course, required this.isActive});

  @override
  ConsumerState<VideoClaseItem> createState() => _VideoClaseItemState();
}

class _VideoClaseItemState extends ConsumerState<VideoClaseItem> {
  WebViewController? _webController;
  String _currentUrl = '';
  int _currentLessonId = -1; // ← rastrea qué lección está cargada

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncLesson());
  }

  void _syncLesson() {
    final videoState = ref.read(videoPlayerProvider(widget.course));
    final lesson = videoState.currentLesson;

    // Solo recargar si cambió la lección
    if (lesson.id == _currentLessonId) return;
    _currentLessonId = lesson.id;

    final url = lesson.link_video ?? '';

    if (url.isEmpty || _isEmbedUrl(url)) {
      final controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.black)
        ..loadRequest(Uri.parse(url.isNotEmpty ? url : 'about:blank'));

      setState(() {
        _webController = controller;
        _currentUrl = url;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // ← Escucha cambios del provider y recarga si cambia la lección
    final videoState = ref.watch(videoPlayerProvider(widget.course));
    final lesson = videoState.currentLesson;

    // Recarga reactiva sin setState innecesario
    if (lesson.id != _currentLessonId) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _syncLesson());
    }

    final videoHeight = MediaQuery.of(context).size.width * 9 / 16;
    final tag = widget.course.tags.isNotEmpty
        ? widget.course.tags.first.title
        : '';
    final tagId = widget.course.tags.firstOrNull?.id ?? 0;
    final colors = _catColors(tagId);
    final instructor = widget.course.instructor;

    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xFF05131E),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // Tag
              if (tag!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: colors.background,
                      border: Border.all(color: colors.border),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(tag,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: colors.text,
                        )),
                  ),
                ),

              const SizedBox(height: 6),

              // Título de la lección actual (reactivo)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  lesson.title, // ← muestra título de lección actual
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.montserrat(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),

              // Instructor
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 12),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: const Color(0xFFEFF6FF),
                      child: Text(
                        instructor.name[0],
                        style: const TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1E3A8A),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(instructor.name,
                            style: GoogleFonts.montserrat(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            )),
                        Text(instructor.role,
                            style: GoogleFonts.montserrat(
                              fontSize: 12,
                              color: Colors.white60,
                            )),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        Container(
          width: double.infinity,
          height: videoHeight,
          color: Colors.black,
          child: _currentUrl.isEmpty
              ? const Center(
            child: CircularProgressIndicator(
              color: Color(0xFF1798E0),
              strokeWidth: 2,
            ),
          )
              : _webController != null
              ? WebViewWidget(controller: _webController!)
              : const Center(
              child: Text('Sin video',
                  style: TextStyle(color: Colors.white38))),
        ),
      ],
    );
  }
}

({Color background, Color text, Color border}) _catColors(int cat) {
  switch (cat) {
    case 6:
      return (
      background: Color(0xFF8B5CF6).withValues(alpha: 0.1),
      text: Color(0xFFA78BFA),
      border: Color(0xFF8B5CF6).withValues(alpha: 0.28),
      );
    case 7:
      return (
      background: Color(0xFFECF8EF),
      text: Color(0xFF0E7A37),
      border: Color(0xFFB4E4C1),
      );
    case 8:
    case 9:
    case 10:
      return (
      background: Color(0xFFF3E3F8),
      text: Color(0xFF923D9A),
      border: Color(0xFF923D9A),
      );
    default:
      return (
      background: Color(0xFF84C5E9),
      text: Color(0xFF1798E0),
      border: Color(0xFF1798E0),
      );
  }
}