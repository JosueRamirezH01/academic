import 'package:academic/presentation/auth/widgets/stateDialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF040C14),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => context.go('/'),
                  icon: const Icon(
                    Icons.arrow_back_ios,
                    color: Colors.white,
                  ),
                ),
              ),

              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Center(child: Image.asset('assets/img/logo1.png', height: 70)),
                      const SizedBox(height: 10),
                      Center(child: Image.asset('assets/img/email.png', height: 30)),

                      const SizedBox(height: 10),
                      Text(
                        'Escribe tu email y te enviamos un enlace para restablecer tu contraseña.',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF95ACBF).withValues(alpha: 0.6),
                        ),
                      ),

                      const SizedBox(height: 30),
                      Text('Email', style: GoogleFonts.montserrat(fontWeight: FontWeight.w500, color: Color(0xFFC9DAE7).withValues(alpha: 0.7), fontSize: 16)),
                      const SizedBox(height: 10),

                      TextFormField(
                        controller: _emailController,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(
                          hintText: 'Ej: RayoMcQueen@gmail.com',
                          hintStyle: GoogleFonts.montserrat(
                            color: Color(0xFF95ACBF),
                            fontSize: 14,
                            fontWeight: FontWeight.w600
                          ),
                          filled: true,
                          fillColor: const Color(0xFF101C28),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: const BorderSide(
                              color: Color(0xFF37A9CC),
                              width: 1.5,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingresa tu correo';
                          }
                          final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                          if (!regex.hasMatch(value)) {
                            return 'Correo inválido';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 30),

                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [
                            Color(0xFF0F79C7),
                            Color(0xFF37A9CC)
                          ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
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
                          child: Text('Enviar enlace Link:', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white, fontSize: 16),),
                        ),
                      ),

                      const SizedBox(height: 20),
                      StateDialog(msg: 'Te hemos enviado un enlace para que puedas restablecer tu contraseña.', icon: Icons.check_circle, colorLetter: Color(0xFF438544), colorBackground: Color(0xFFE0F2D8), colorIcon: Color(0xFF83C438),)

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}