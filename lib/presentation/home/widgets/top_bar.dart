import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../auth/provider/auth_provider.dart';

class TopBar extends ConsumerWidget {
  final String? option;
  const TopBar({super.key, this.option});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 60,
      child: Padding(
        padding:  EdgeInsets.only(right: 16, left: 16),
        child: Material(
          elevation: 5,
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: Color(0xFF0B1520),
          child: Row(
            children: [
              SizedBox(width: 20),
              IconButton(icon: const Icon(Icons.arrow_back_ios, size: 22), color: Colors.white, onPressed: () async {
                if(option == '1'){
                  final confirm = await showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Cerrar sesión'),
                      content: const Text('¿Seguro que quieres salir?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Cancelar'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text('Salir'),
                        ),
                      ],
                    ),
                  );

                  if (confirm == true) {
                    await ref.read(authProvider.notifier).logout();
                  }
                }else if(option == '2'){
                  context.go('/home');
                }

              },),
              Image.asset('assets/img/logo1.png', fit: BoxFit.cover,height: 40),
              Spacer(),
              //IconButton(icon: const Icon(Icons.notifications_outlined, size: 22), color: Colors.white, onPressed: () { if (kDebugMode) {print('Presionar notificaciones');} },),
              const SizedBox(width: 16),
              GestureDetector(
                  onTap: () {
                    if (kDebugMode) {
                      print('PRESIONAR PERFIL');
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.blue,
                        width: 2,
                      ),
                    ),
                    child: const CircleAvatar(
                      radius: 20,
                      backgroundColor: Color(0xFFBFDBFE),
                      child: Icon(
                        Icons.person_rounded,
                        color: Color(0xFF1E3A8A),
                        size: 18,
                      ),
                    ),
                  )
              ),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }
}
