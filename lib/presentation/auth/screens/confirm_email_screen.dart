import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ConfirmacionEmailScreen extends ConsumerWidget {
  const ConfirmacionEmailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),
              
                  Image.asset('assets/img/logo2.png', height: 90,),
              
                  Image.asset('assets/img/icon_very.png', height: 260, width: 260, fit: BoxFit.fill,),
              
                  Text(
                    'Verifica tu correo',
                    style: TextStyle(
                      fontFamily: 'Gyrochrome',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF232323),
                    ),
                  ),
              
                  const SizedBox(height: 10),
              
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                    child: Text(
                      '¡Revisa tu bandeja de entrada! Te hemos enviado un correo para activar tu cuenta. Haz clic en el enlace para continuar.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF232323).withValues(alpha: 0.6),
                      ),
                    ),
                  ),
              
                  const SizedBox(height: 30),
              
                  Text(
                    '¿No recibiste el correo?',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF232323).withValues(alpha: 0.7),
                    ),
                  ),
              
                  const SizedBox(height: 12),
              
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: OutlinedButton(
                      onPressed: () {
                        print('Reenviar correo');
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF1798E0)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Center(
                        child: Text(
                          'Reenviar',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: const Color(0xFF1798E0),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0,
              left: 10,
              child: IconButton(
                onPressed: () {
                  print('presionar0');
                  context.go('/');
                },
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: Color(0xFF1798E0),
                ),

              ),
            ),
          ],
        ),
      ),
    );
  }
}