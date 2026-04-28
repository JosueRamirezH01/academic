import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../provider/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey          = GlobalKey<FormState>();
  final _emailController    = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe        = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    await ref.read(authProvider.notifier).login(
      username: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;

    final auth = ref.read(authProvider);
    if (auth.isAuthenticated && auth.error == null) {
      Fluttertoast.showToast(msg: 'Bienvenido', fontSize: 16, backgroundColor: Colors.green.shade700, textColor: Colors.white, toastLength: Toast.LENGTH_SHORT, gravity: ToastGravity.BOTTOM);
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authProvider, (previous, next) {
      if (previous?.isLoading == true && !next.isLoading) {
        if (next.error != null) {
          Fluttertoast.showToast(
            msg: next.error!,
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0,
          );
          ref.read(authProvider.notifier).clearError();
        }
      }
    });

    final isLoading = ref.watch(authProvider.select((s) => s.isLoading));
    final size      = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor:  Color(0xFF040C14),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        'assets/img/fondo_img1.png',
                        fit: BoxFit.fill,
                        height: size.height * 0.3,
                        width: size.width,
                      ),
                    ),
                    Center(child: Image.asset('assets/img/logo1.png')),
                    Transform.translate(
                      offset: const Offset(0, -10),
                      child: Container(
                        width: double.infinity,
                        height: size.height * 1,
                        padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
                        decoration: const BoxDecoration(
                          color: Color(0xFF040C14),
                          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Image.asset('assets/img/title.png'),
                            ),
                              Padding(
                                padding: const EdgeInsets.only(left: 6),
                                child: Text('Tu formacion te espera', style: GoogleFonts.montserrat(fontSize: 18, fontWeight: FontWeight.w400, color: Color(0xFFC9DAE7))),
                              ),
                            const SizedBox(height: 20),
                          Text('Usuario', style: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFFC9DAE7))),

                          const SizedBox(height: 8),

                          TextFormField(
                            controller: _emailController,
                            autocorrect: false,
                            style: GoogleFonts.montserrat(color: Colors.white),
                            enableSuggestions: false,
                            decoration: InputDecoration(
                              hintText: 'Ej: jimmy@gmail.com',
                              hintStyle: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF95ACBF)),
                              filled: true,
                              fillColor: const Color(0xFF101C28),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor ingresa tu email *';
                              }
                              if (!value.contains('@')) {
                                return 'Por favor ingresa un email válido *';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 12),

                          Text('Contraseña', style: GoogleFonts.montserrat(fontWeight: FontWeight.w600, color: Color(0xFFC9DAE7), fontSize: 16)),

                          const SizedBox(height: 8),

                          TextFormField(
                            controller: _passwordController,
                            style: GoogleFonts.montserrat(color: Colors.white),
                            autocorrect: false,
                            enableSuggestions: false,

                            decoration: InputDecoration(
                              labelText: '* * * * * * * * * *',
                              labelStyle: GoogleFonts.inter(
                                color: Color(0xFF95ACBF),
                              ),

                              floatingLabelBehavior: FloatingLabelBehavior.never,
                              prefixIcon: Icon(
                                Icons.lock_outline,
                                color: Color(0xFF95ACBF),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(_isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                                  color: Color(0xFF95ACBF),
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isPasswordVisible = !_isPasswordVisible;
                                  });
                                },
                              ),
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
                              filled: true,
                              fillColor: const Color(0xFF101C28),
                            ),
                            obscureText: !_isPasswordVisible,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor ingresa tu contraseña *';
                              }
                              if (value.length < 6) {
                                return 'La contraseña debe tener al menos 6 caracteres';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 12),

                            Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 20,
                                        height: 24,
                                        child: Checkbox(
                                          value: _rememberMe,
                                          onChanged: (v) => setState(() => _rememberMe = v ?? false),
                                          checkColor: const Color(0xFFC9DAE7).withValues(alpha: 0.5),
                                          fillColor: WidgetStatePropertyAll(Color(0xFF040C14)),
                                          side: BorderSide(color: Color(0xFFC9DAE7).withValues(alpha: 0.5), width: 1.5),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Flexible(
                                        child: Text(
                                          'Recordar contraseña',
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.montserrat(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xFFC9DAE7).withValues(alpha: 0.5)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                TextButton(
                                  onPressed: () => context.go('/forgot_password'),
                                  style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      minimumSize: const Size(0, 0),
                                      tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                                  child: Text('¿Olvidaste tu contraseña?',
                                      style: GoogleFonts.montserrat(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xFF6492B3))),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF0F79C7), Color(0xFF37A9CC)],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: ElevatedButton(
                                onPressed: isLoading ? null : _onLogin,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  disabledBackgroundColor: Colors.transparent,
                                ),
                                child: isLoading
                                    ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                      color: Colors.white, strokeWidth: 2.5),
                                )
                                    : Text('Entrar',
                                    style: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        fontSize: 16)),
                              ),
                            ),

                            Row(
                              children: [
                                Text('¿Aún no tienes una cuenta? ',
                                    style: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF95ACBF))),
                                TextButton(
                                  onPressed: () => context.go('/register'),
                                  child: Text('Crear Cuenta',
                                      style: GoogleFonts.montserrat(
                                          fontSize: 14,
                                          color: const Color(0xFFC9DAE7),
                                          fontWeight: FontWeight.w700,
                                          decoration: TextDecoration.underline)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}