// ─── LiveClass Entity ───────────────────────────────────────────────────────
class LiveClass {
  final String id;
  final String title;
  final String category;
  final DateTime scheduledAt;
  final int durationMinutes;
  final bool isLive;
  final bool hasStarted;
  final String instructorName;
  final String? coverImage;

  const LiveClass({
    required this.id,
    required this.title,
    required this.category,
    required this.scheduledAt,
    required this.durationMinutes,
    required this.isLive,
    required this.hasStarted,
    required this.instructorName,
    this.coverImage,
  });

  String get timeUntilStart {
    final now = DateTime.now();
    final diff = scheduledAt.difference(now);
    if (diff.isNegative || hasStarted) return 'En vivo';
    if (diff.inHours > 0) return 'En ${diff.inHours}h ${diff.inMinutes % 60}min';
    return 'En ${diff.inMinutes}min';
  }
}

// ─── CourseClass Entity ──────────────────────────────────────────────────────
class CourseClass {
  final String id;
  final String title;
  final String category;
  final String instructorName;
  final String? instructorAvatar;
  final String? thumbnailUrl;
  final int durationMinutes;
  final bool isNew;
  final double rating;

  const CourseClass({
    required this.id,
    required this.title,
    required this.category,
    required this.instructorName,
    this.instructorAvatar,
    this.thumbnailUrl,
    required this.durationMinutes,
    required this.isNew,
    required this.rating,
  });
}

// ─── Category Entity ─────────────────────────────────────────────────────────
class Category {
  final String id;
  final String name;
  final String count;
  final int classCount;
  final String icon;

  const Category({
    required this.id,
    required this.name,
    required this.count,
    required this.classCount,
    required this.icon,
  });
}

// ─── UserProgress Entity ─────────────────────────────────────────────────────
class UserProgress {
  final double completionPercent;
  final int completedClasses;
  final int totalClasses;
  final int streakDays;

  const UserProgress({
    required this.completionPercent,
    required this.completedClasses,
    required this.totalClasses,
    required this.streakDays,
  });
}

// ─── User Entity ─────────────────────────────────────────────────────────────
class AppUser {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final UserProgress progress;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.progress,
  });
}
