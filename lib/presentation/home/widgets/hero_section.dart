import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_theme.dart';

class HeroSection extends ConsumerStatefulWidget {
  const HeroSection({super.key});

  @override
  ConsumerState<HeroSection> createState() => HeroSectionState();
}
class HeroSectionState extends ConsumerState<HeroSection> {
  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /*RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(
                  fontSize: 20,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500
              ),
              children: [
                TextSpan(text: 'Aprende de expertos y construye\nhábitos que nutran tu ',style: GoogleFonts.poppins(fontWeight: FontWeight.w700, color:  Color(0xFFA2B1BD).withValues(alpha: 0.7))),
                TextSpan(
                  text: 'Cuerpo y\nmente',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w700, color:  Color(0xFFA2B1BD).withValues(alpha: 0.7)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),*/
          TextFormField(
            controller: _searchController,
            autocorrect: false,
            enableSuggestions: false,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Buscar clases por tema o palabra clave ',
              hintStyle: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF95ACBF).withValues(alpha: 0.5)),
              filled: true,
              suffixIcon: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: () {
                    print('PRESIONAR');
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFF1798E0),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.search,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
              suffixIconConstraints: const BoxConstraints(
                minWidth: 50,
                minHeight: 50,
              ),
              fillColor: const Color(0xFF101C28),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
              color: Color(0xFF37A9CC).withValues(alpha: 0.2),
                  width: 1.5,
                ),
              ),
            ),
            onTap: () {
            },
            onChanged: (value) {
            },
          ),

        ],
      ),
    );
  }
}
