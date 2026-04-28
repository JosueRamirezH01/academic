import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../provider/auth_provider.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _userController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmPassController = TextEditingController();

  bool _obscurePass = true;
  bool _obscureConfirm = true;

  Future<void> _onRegister() async {
    FocusScope.of(context).unfocus();
    final username = _userController.text.trim();
    final email = _emailController.text.trim();
    final password = _passController.text.trim();
    final confirm = _confirmPassController.text.trim();

    if (username.isEmpty || email.isEmpty || password.isEmpty) {
      Fluttertoast.showToast(msg: "Completa todos los campos", fontSize: 16 , toastLength: Toast.LENGTH_SHORT, backgroundColor: Colors.red, textColor: Colors.white);
      return;
    }

    if (password != confirm) {
      Fluttertoast.showToast(msg: "Las contraseñas no coinciden", fontSize: 16 , toastLength: Toast.LENGTH_SHORT, backgroundColor: Colors.red, textColor: Colors.white);
      return;
    }

    if (password.length < 8) {
      Fluttertoast.showToast(msg: "La contraseña debe tener mínimo 8 caracteres", fontSize: 16 , toastLength: Toast.LENGTH_SHORT, backgroundColor: Colors.red, textColor: Colors.white);
      return;
    }

    await ref.read(authProvider.notifier).register(
      email: email,
      password: password,
      fullName: username,
    );

    final authState = ref.read(authProvider);

    if (authState.error == null) {
      _clearForm();
      _showSuccess();
    } else {
      Fluttertoast.showToast(msg: authState.error!, fontSize: 16 , toastLength: Toast.LENGTH_SHORT, backgroundColor: Colors.red, textColor: Colors.white);
    }
  }
  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authProvider.select((s) => s.isLoading));

    return Scaffold(
      backgroundColor: const Color(0xFF040C14),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),

                      Center(child: Image.asset('assets/img/logo1.png', height: 60,)),
                      const SizedBox(height: 10),
                      Image.asset('assets/img/register.png', height: 40,),

                      Padding(
                        padding: const EdgeInsets.only(left: 16.0, right: 16),
                        child: Column(
                          children: [

                            const SizedBox(height: 4),

                            Text('Crea tu cuenta y da el primer paso hacia tu formación en trading.', style: GoogleFonts.montserrat(fontSize: 18, color: Color(0xFF95ACBF).withValues(alpha: 0.7), fontWeight: FontWeight.w500),),

                            const SizedBox(height: 15),


                            _label('Nombre de usuario'),
                            _input(controller: _userController, hint: 'Ej: jimmy',),
                            const SizedBox(height: 12),

                            _label('Correo electrónico'),
                            _input(controller: _emailController, hint: 'Ej: jimmy@gmail.com',),
                            const SizedBox(height: 12),
                            _label('Contraseña'),
                            _input(controller: _passController, hint: '••••••••', isPassword: true, obscure: _obscurePass,
                              onToggle: () {
                                setState(() {
                                  _obscurePass = !_obscurePass;
                                });
                              },
                            ),

                            const SizedBox(height: 12),

                            _label('Repetir Contraseña'),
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

                            Text.rich(
                              TextSpan(
                                text: 'Al registrarme, entiendo los ',
                                style: GoogleFonts.montserrat(fontSize: 14, color: Color(0xFFBEBEBE).withValues(alpha: 0.7)),
                                children: [
                                  TextSpan(
                                    text: 'Términos y condiciones',
                                    style: GoogleFonts.montserrat(color: Color(0xFF5BBEDD), fontSize: 14),
                                  ),
                                  TextSpan(text: ' y la ', style: GoogleFonts.montserrat(fontSize: 14, color: const Color(0xFFBEBEBE).withValues(alpha: 0.7)),),
                                  TextSpan(
                                    text: 'Política de privacidad',
                                    style: GoogleFonts.montserrat(color: Color(0xFF5BBEDD), fontSize: 14),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),

                            const SizedBox(height: 20),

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
                                onPressed: isLoading ? null :  _onRegister,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                ),
                                child:isLoading
                                    ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                      color: Colors.white, strokeWidth: 2.5),
                                ) : Text('Crear Cuenta', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white, fontSize: 16),),
                              ),
                            ),
                            Row(
                              children: [
                                Text('¿Ya tienes una cuenta? ',
                                  style:  GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFA2B1BD).withValues(alpha: 0.7),
                                  ),
                                ),
                                Spacer(),
                                TextButton(onPressed: (){context.go('/');}, child: Text('Iniciar sesión', style: GoogleFonts.poppins(fontSize: 14 , color: Color(0xFF95ACBF), fontWeight: FontWeight.w700, decoration: TextDecoration.underline),))
                              ],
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
                      color: Colors.white,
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
          color: const Color(0xFFA2B1BD).withValues(alpha: 0.7),
        ),
      ),
    );
  }

  Widget _input({required TextEditingController controller, required String hint, bool isPassword = false, bool obscure = false, VoidCallback? onToggle,}) {
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: TextFormField(
        controller: controller,
        autocorrect: false,
        enableSuggestions: false,
        obscureText: isPassword ? obscure : false,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.montserrat(color: Color(0xFF95ACBF)),
          filled: true,
          fillColor: const Color(0xFF101C28),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: const BorderSide(
              color: Color(0xFF37A9CC), // azul
              width: 1.5,
            ),
          ),
          prefixIcon: isPassword ?  Icon(Icons.lock_outline, size: 18, color: Color(0xFF6492B3)) : null,
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(
              obscure ? Icons.visibility : Icons.visibility_off,
              color: Color(0xFF6492B3),
              size: 18,
            ),
            onPressed: onToggle,
          )
              : null,
        ),
      ),
    );
  }
  void _showSuccess() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Registro exitoso 🎉"),
        content: const Text(
          "Te hemos enviado un correo para confirmar tu cuenta. Revisa tu bandeja de entrada.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.go('/');
            },
            child: const Text("Ir al login"),
          )
        ],
      ),
    );
  }
  void _clearForm() {
    _userController.clear();
    _emailController.clear();
    _passController.clear();
    _confirmPassController.clear();

    // opcional: resetear visibilidad
    setState(() {
      _obscurePass = true;
      _obscureConfirm = true;
    });

    // opcional: quitar foco del teclado
    FocusScope.of(context).unfocus();
  }
}
