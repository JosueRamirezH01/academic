import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ConfirmRegisterScreen extends ConsumerWidget {
  const ConfirmRegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: size.height * 0.11,
              left: size.width * 0.10,
              child: Image.asset('assets/img/icon_energy.png'),
            ),
            Positioned(
              top: size.height * 0.05,
              right: size.width * 0.09,
              child: Image.asset('assets/img/icon_energy_1.png'),
            ),
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),

                  Image.asset('assets/img/logo2.png', height: 90,),

                  Image.asset('assets/img/icon_confirm.png', height: size.height * 0.35, width: size.width * 0.6, fit: BoxFit.fill,),

                  Text(
                      'Cuenta Verificada',
                    style: TextStyle(
                      fontFamily: 'Gyrochrome',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF232323),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 16),
                    child: Text(
                      'Tu cuenta ha sido verificada exitosamente.\n¡Empieza ahora su viaje de fitness!',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF232323).withValues(alpha: 0.6),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          Color(0xFF1798E0),
                          Color(0xFF035C97)
                        ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.circular(25),

                      ),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                        ),
                        child: Text('Iniciar sesión', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white, fontSize: 16),),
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