import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
class LiveCard extends ConsumerWidget {
  final dynamic item;
  const LiveCard({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size  = MediaQuery.of(context).size;
    final bool started = item.hasStarted;
    return Container(
      width: size.width * 0.57,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xFF37A9CC).withValues(alpha: 0.2)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.calendar_today_rounded,
                  size: 12, color: Colors.white),
              const SizedBox(width: 6),
              Text(
                _fmtDate(item.scheduledAt),
                style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.white),
              ),
              const SizedBox(width: 14),
              const Icon(Icons.access_time_rounded, size: 12, color: Colors.white),
              const SizedBox(width: 6),
              Text(
                '${item.scheduledAt.hour}:${item.scheduledAt.minute.toString().padLeft(2, '0')} pm',
                style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Row(
              children: [
                Material(
                  elevation: 2,
                  shape: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFF00C896).withValues(alpha: 0.25))),
                  color: Color(0xFF3F7390),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5 ),
                    child: Row(
                      children: [
                        Icon(Icons.fiber_manual_record, color: Color(0xFF00C896), size: 16,),
                        const SizedBox(width: 3),
                        Text('Ya inicio', style: GoogleFonts.montserrat(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF00C896)),),
                      ],
                    ),
                  ),
                ),
                Spacer(),
                Material(
                  elevation: 6,
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                  child: GestureDetector(
                    onTap: (){
                      print('PRESIONAR VIDEO');
                      context.go('/video_player');
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        gradient: LinearGradient(colors: [
                          Color(0xFF0A5A96),
                          Color(0xFF0F79C7),
                          Color(0xFF37A9CC)

                        ])
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5 ),
                      child: Row(
                        children: [
                          Text('Entrar', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _fmtDate(DateTime dt) {
    const m = [
      '', 'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
      'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'
    ];
    return '${dt.day} ${m[dt.month]} ${dt.year}';
  }
}
