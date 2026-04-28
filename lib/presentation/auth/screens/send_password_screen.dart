import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SendPasswordScreen extends ConsumerStatefulWidget {
  const SendPasswordScreen({super.key});

  @override
  ConsumerState<SendPasswordScreen> createState() => _SendPasswordScreenState();
}

class _SendPasswordScreenState extends ConsumerState<SendPasswordScreen> {
  final _passController = TextEditingController();
  final _confirmPassController = TextEditingController();

  bool _obscurePass = true;
  bool _obscureConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10),
                    Image.asset('assets/img/logo2.png', height: 90,),
                    Text('Crea una contraseña', style: TextStyle(fontFamily: 'Gyrochrome', fontWeight: FontWeight.w600, fontSize: 20),),

                    const SizedBox(height: 16),

                    Padding(
                      padding: const EdgeInsets.only(left: 16.0, right: 16),
                      child: Column(
                        children: [
                          _label('Nueva contraseña'),
                          _input(controller: _passController, hint: '••••••••', isPassword: true, obscure: _obscurePass,
                            onToggle: () {
                              setState(() {
                                _obscurePass = !_obscurePass;
                              });
                            },
                          ),

                          const SizedBox(height: 14),

                          _label('Confirmar contraseña'),
                          _input(
                            controller: _confirmPassController,
                            hint: '••••••••',
                            isPassword: true,
                            obscure: _obscureConfirm,
                            onToggle: () {
                              setState(() {
                                _obscureConfirm = !_obscureConfirm;
                              });
                            },
                          ),

                          const SizedBox(height: 16),

                          Container(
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
                              child: Text('Actualizar contraseña', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white, fontSize: 16),),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(top: 100),
                            child: Row(
                              children: [
                                Text('¿Ya tienes una cuenta? ',
                                  style:  GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF232323).withValues(alpha: 0.7),
                                  ),
                                ),
                                Spacer(),
                                TextButton(onPressed: (){context.go('/');}, child: Text('Iniciar sesión', style: GoogleFonts.poppins(fontSize: 14 , color: Color(0xFF232323), fontWeight: FontWeight.w700, decoration: TextDecoration.underline),))
                              ],
                            ),
                          ),

                        ],
                      ),
                    ),


                    const SizedBox(height: 20),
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
      ),
    );
  }

  Widget _label(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF232323).withValues(alpha: 0.7),
        ),
      ),
    );
  }

  Widget _input({
    required TextEditingController controller,
    required String hint,
    bool isPassword = false,
    bool obscure = false,
    VoidCallback? onToggle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: TextFormField(
        controller: controller,
        autocorrect: false,
        enableSuggestions: false,
        obscureText: isPassword ? obscure : false,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: const Color(0xFFF1F4F9),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: const BorderSide(
              color: Color(0xFFD8D8D8), // azul
              width: 1.5,
            ),
          ),
          prefixIcon: isPassword ?  Icon(Icons.lock_outline, size: 18, color: Color(0xFFACB5BB)) : null,
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(
              obscure ? Icons.visibility : Icons.visibility_off,
              color: Color(0xFFACB5BB),
              size: 18,
            ),
            onPressed: onToggle,
          )
              : null,
        ),
      ),
    );
  }
}