import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomTwoColumns extends ConsumerWidget {
  const BottomTwoColumns({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //final catsAsync = ref.watch(categoriesProvider);
    //final userAsync = ref.watch(currentUserProvider);

    return Padding(
      padding: EdgeInsets.only(top: 24, left: 10, right: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Categorías ──
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.55,

            child: Material(
              elevation: 6,
              borderRadius: BorderRadius.all(Radius.circular(12)),
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Categorías',
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF0F172A))),
                    const SizedBox(height: 6),
                    /*catsAsync.when(
                      data: (cats) => Column(
                        children: cats
                            .map((c) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Material(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                color: Color(0xFFE2E8F0),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(c.name,
                                        style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            color: Color(0xFF0F172A))),
                                  ),
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Color(0xFFEBF8FF),
                                    child: Text(c.count, style: GoogleFonts.inter(fontSize: 8, fontWeight: FontWeight.w500, color: Color(0xFF1798E0)),),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ))
                            .toList(),
                      ),
                      loading: () => const SizedBox(),
                      error: (_, _) => const SizedBox(),
                    ),*/
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // ── Tu progreso ──
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.35,
            child: Material(
              elevation: 6,
              borderRadius: BorderRadius.all(Radius.circular(15)),
              child: SizedBox(

                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tu progreso',
                          style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF0F172A))),
                      const SizedBox(height: 6),
                      /*userAsync.when(
                        data: (user) {
                          final pct =
                          (user.progress.completionPercent * 100).toInt();
                          return Column(
                            children: [
                              Text(
                                '$pct% completado',
                                style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Color(0xFF94A3B8)),
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.5,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CustomPaint(
                                      size: const Size(110, 110),
                                      painter: _Ring(
                                          percent:
                                          user.progress.completionPercent),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text('Completado',
                                            style: GoogleFonts.poppins(
                                                fontSize: 12,
                                                color: Color(0xFF94A3B8))),
                                        Text('$pct%',
                                            style: const TextStyle(
                                                fontFamily: 'Nunito',
                                                fontSize: 24,
                                                fontWeight: FontWeight.w800,
                                                color: Color(0xFF0F172A))),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                        loading: () => const SizedBox(height: 110),
                        error: (_, _) => const SizedBox(),
                      ),*/
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Ring extends CustomPainter {
  final double percent;
  const _Ring({required this.percent});

  @override
  @override
  void paint(Canvas canvas, Size size) {
    const sw = 11.0;
    final c = Offset(size.width / 2, size.height / 2);
    final r = (size.width - sw) / 2;

    // Fondo gris
    canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = const Color(0xFFE2E8F0)
          ..style = PaintingStyle.stroke
          ..strokeWidth = sw);

    // Gradiente de 4 colores
    final gradient = LinearGradient(
      colors: [
        const Color(0xFF1798E0),
        const Color(0xFF25A1E4),
        const Color(0xFF33A9E8),
        const Color(0xFF4FBAF0),
      ],
    );

    final arcPaint = Paint()
      ..shader = gradient.createShader(
        Rect.fromCircle(center: c, radius: r),
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = sw
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
        Rect.fromCircle(center: c, radius: r),
        -1.5708,
        percent * 6.2832,
        false,
        arcPaint);
  }

  @override
  bool shouldRepaint(_Ring o) => o.percent != percent;
}
