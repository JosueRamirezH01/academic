import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/entities.dart';

// ─── Category Badge ──────────────────────────────────────────────────────────
class CategoryBadge extends StatelessWidget {
  final String category;
  final bool small;

  const CategoryBadge({super.key, required this.category, this.small = false});

  (Color, Color) get _colors {
    switch (category.toLowerCase()) {
      case 'energía':
        return (AppColors.energyLight, AppColors.energyColor);
      case 'alimentación':
        return (AppColors.alimentacionLight, AppColors.alimentacionColor);
      case 'hábitos':
        return (AppColors.habitosLight, AppColors.habitosColor);
      case 'mentalidad':
        return (AppColors.mentalidadLight, AppColors.mentalidadColor);
      case 'suplementos':
        return (AppColors.suplementosLight, AppColors.suplementosColor);
      default:
        return (AppColors.primarySurface, AppColors.primaryLight);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (bg, text) = _colors;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 8 : 10,
        vertical: small ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        category,
        style: (small ? AppTextStyles.labelSmall : AppTextStyles.labelLarge)
            .copyWith(color: text),
      ),
    );
  }
}

// ─── Live Badge ───────────────────────────────────────────────────────────────
class LiveBadge extends StatelessWidget {
  const LiveBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.error,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: const BoxDecoration(
              color: AppColors.textInverse,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          const Text(
            'EN VIVO',
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.textInverse,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Section Header ───────────────────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onSeeAll;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xxl,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.headlineLarge),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(subtitle!, style: AppTextStyles.caption),
                ],
              ],
            ),
          ),
          if (onSeeAll != null)
            GestureDetector(
              onTap: onSeeAll,
              child: Text(
                'Ver todo',
                style: AppTextStyles.labelLarge.copyWith(
                  color: AppColors.primaryLight,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ─── Live Class Card ──────────────────────────────────────────────────────────
class LiveClassCard extends StatelessWidget {
  final LiveClass liveClass;

  const LiveClassCard({super.key, required this.liveClass});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail
          Container(
            height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: liveClass.hasStarted
                    ? [const Color(0xFF1E3A8A), const Color(0xFF7C3AED)]
                    : [const Color(0xFF0F172A), const Color(0xFF1E3A8A)],
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadius.lg),
              ),
            ),
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (liveClass.hasStarted) const LiveBadge(),
                    const Spacer(),
                    CategoryBadge(
                      category: liveClass.category,
                      small: true,
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  liveClass.title,
                  style: AppTextStyles.headlineMedium.copyWith(
                    color: AppColors.textInverse,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          // Info row
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.schedule_rounded,
                      size: 13,
                      color: AppColors.textTertiary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatDate(liveClass.scheduledAt),
                      style: AppTextStyles.caption,
                    ),
                    const Spacer(),
                    Text(
                      '${liveClass.durationMinutes} min',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        liveClass.hasStarted
                            ? 'Ya inició'
                            : liveClass.timeUntilStart,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: liveClass.hasStarted
                              ? AppColors.error
                              : AppColors.primary,
                        ),
                      ),
                    ),
                    _ActionButton(hasStarted: liveClass.hasStarted),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime dt) {
    const months = [
      '', 'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
      'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'
    ];
    return '${dt.day} ${months[dt.month]} ${dt.year}';
  }
}

class _ActionButton extends StatelessWidget {
  final bool hasStarted;
  const _ActionButton({required this.hasStarted});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: hasStarted ? AppColors.primary : AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Text(
          hasStarted ? 'Entrar' : 'Recordar',
          style: AppTextStyles.labelSmall.copyWith(
            color: hasStarted ? AppColors.textInverse : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

// ─── Course Class Card ────────────────────────────────────────────────────────
class CourseClassCard extends StatelessWidget {
  final CourseClass courseClass;

  const CourseClassCard({super.key, required this.courseClass});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail
          Container(
            height: 110,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _gradientForCategory(courseClass.category),
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadius.lg),
              ),
            ),
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CategoryBadge(category: courseClass.category, small: true),
                    const Spacer(),
                    if (courseClass.isNew)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accentLight,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Text(
                          'NUEVO',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    const Icon(
                      Icons.play_circle_filled_rounded,
                      color: Colors.white70,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${courseClass.durationMinutes} min',
                      style: AppTextStyles.caption.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Info
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  courseClass.title,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: AppColors.primarySurface,
                      child: Text(
                        courseClass.instructorName[0],
                        style: const TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        courseClass.instructorName,
                        style: AppTextStyles.caption,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(
                      Icons.star_rounded,
                      size: 13,
                      color: AppColors.warning,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      courseClass.rating.toStringAsFixed(1),
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Color> _gradientForCategory(String category) {
    switch (category.toLowerCase()) {
      case 'energía':
        return [const Color(0xFFF97316), const Color(0xFFEF4444)];
      case 'alimentación':
        return [const Color(0xFF22C55E), const Color(0xFF059669)];
      case 'hábitos':
        return [const Color(0xFF8B5CF6), const Color(0xFF6D28D9)];
      case 'mentalidad':
        return [const Color(0xFFEC4899), const Color(0xFFBE185D)];
      default:
        return [AppColors.primaryLight, AppColors.primary];
    }
  }
}

// ─── Category List Tile ───────────────────────────────────────────────────────
class CategoryListTile extends StatelessWidget {
  final Category category;

  const CategoryListTile({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: 4,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Text(
            category.icon,
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              category.name,
              style: AppTextStyles.bodyLarge,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Text(
              '${category.classCount} clases',
              style: AppTextStyles.labelSmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.textTertiary,
            size: 20,
          ),
        ],
      ),
    );
  }
}

// ─── Shimmer Loading Card ─────────────────────────────────────────────────────
class ShimmerCard extends StatelessWidget {
  final double width;
  final double height;

  const ShimmerCard({super.key, this.width = double.infinity, this.height = 160});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
    );
  }
}
