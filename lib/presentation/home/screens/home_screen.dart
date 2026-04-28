import 'package:academic/presentation/home/providers/category_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/AppLogger.dart';
import '../providers/course_provider.dart';
import '../widgets/BottomTwoColumnas.dart';
import '../widgets/hero_section.dart';
import '../widgets/novedades_section.dart';
import '../widgets/top_bar.dart';
import '../widgets/live_section.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCategory();
      _loadCourse();
    });
    super.initState();
  }

  Future<void> _loadCategory() async {
    try {
      await ref.read(categoriesNotifierProvider.notifier).getCategories();
    } catch (e, stack) {
      AppLogger.error('Error cargando categorias: $e', error: e, stackTrace: stack);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error al cargar las categorias. Por favor, intenta de nuevo.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _loadCourse() async {
    try {
      await ref.read(courseNotifierProvider.notifier).getCourse();
    } catch (e, stack) {
      AppLogger.error('Error cargando curso: $e', error: e, stackTrace: stack);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error al cargar las curso. Por favor, intenta de nuevo.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFF040C14),
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: TopBar()),
                SliverToBoxAdapter(child: HeroSection()),
                SliverToBoxAdapter(child: LiveSection()),
                SliverToBoxAdapter(child: NewSection()),
                //SliverToBoxAdapter(child: BottomTwoColumns()),
                SliverToBoxAdapter(child: _Footer()),
                const SliverToBoxAdapter(child: SizedBox(height: 80)),
              ],
            ),
          ),
        ),
        //bottomNavigationBar: _BottomNav(),
      ),
    );
  }
}


// FOOTER
class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(right: 24, left: 24, top: 24),
      child: Row(
        children: const [
          Text('© 2025 Infinity Health',
              style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 11,
                  color: Color(0xFF94A3B8))),
          Spacer(),
          Text('Soporte',
              style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E3A8A))),
          SizedBox(width: 4),
          Icon(Icons.help_outline_rounded,
              size: 13, color: Color(0xFF1E3A8A)),
        ],
      ),
    );
  }
}

/*
// BOTTOM NAV
class _BottomNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
            top: BorderSide(color: Color(0xFFE2E8F0), width: 0.5)),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 56,
          child: Row(
            children: const [
              _NavBtn(
                  icon: Icons.home_rounded,
                  label: 'Inicio',
                  selected: true),
              _NavBtn(
                  icon: Icons.play_circle_outline_rounded,
                  label: 'Clases'),
              _NavBtn(
                  icon: Icons.calendar_today_rounded,
                  label: 'Agenda'),
              _NavBtn(
                  icon: Icons.person_outline_rounded,
                  label: 'Perfil'),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  const _NavBtn(
      {required this.icon, required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? const Color(0xFF1E3A8A)
        : const Color(0xFF94A3B8);
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(height: 3),
          Text(label,
              style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 10,
                  fontWeight:
                      selected ? FontWeight.w700 : FontWeight.w400,
                  color: color)),
        ],
      ),
    );
  }
}
*/
