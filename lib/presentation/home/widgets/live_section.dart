import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart';

import 'live_card.dart';

class LiveSection extends ConsumerStatefulWidget {
  const LiveSection({super.key});

  @override
  ConsumerState<LiveSection> createState() => _LiveSectionState();
}
class _LiveSectionState extends ConsumerState<LiveSection> {
  final PageController _controller = PageController(viewportFraction: 0.65);
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    //final liveAsync = ref.watch(liveClassesProvider);

    return Container(
      decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            Color(0xFF1E3048),
            Color(0xFF0A5A96),
            Color(0xFF37A9CC)
          ])
      ),
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Próximas Clases en Vivo',
              style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Colors.white)),
          const SizedBox(height: 2),
          Text('No te pierdas nuestras sesiones exclusivas', style: GoogleFonts.inter(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w400)),
          const SizedBox(height: 12),
          // Agendar recordatorio button
          Material(
            elevation: 6,
            shape: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              borderSide: BorderSide(color: Color(0xFF37A9CC))
            ),
            color: Colors.transparent,
            child: GestureDetector(
              onTap: (){
                print('AGENDAR RECORDATORIO');
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8 ),
                child: Text('Agendar recordatorio', style: GoogleFonts.montserrat(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
          const SizedBox(height: 14),
          // Cards
          /*liveAsync.when(
            data: (classes) => SizedBox(
              height: 120,
              child: PageView.builder(
                padEnds: false,
                controller: _controller,
                  itemCount: classes.length + 1,
                  onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                  itemBuilder: (_, i) {
                    if (i == classes.length) {
                      return const SizedBox();
                    }
                    return Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 10),child: LiveCard(item: classes[i]));
                  }
              ),
            ),
            loading: () => const SizedBox(height: 120),
            error: (_, _) => const SizedBox(),
          ),*/
          const SizedBox(height: 14),
          // Dots
          /*Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              liveAsync.value?.length ?? 0,
                  (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: currentIndex == i ? 18 : 6,
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: currentIndex == i
                      ? Colors.white
                      : Colors.white30,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
          ),*/
        ],
      ),
    );
  }
}
