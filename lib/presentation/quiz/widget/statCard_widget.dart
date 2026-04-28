import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const StatCard(
      {super.key, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            Text(value,
                style: GoogleFonts.montserrat(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: color)),
            const SizedBox(height: 2),
            Text(label,
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                    fontSize: 10, color: Colors.white38)),
          ],
        ),
      ),
    );
  }
}
