import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
class StateDialog extends ConsumerWidget {
  final String msg;
  final Color colorBackground;
  final Color colorLetter;
  final Color colorIcon;
  final IconData icon;

  const StateDialog({
    super.key,
    required this.msg,
    required this.colorLetter,
    required this.colorBackground,
    required this.colorIcon,
    required this.icon,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: colorBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: colorIcon,
            size: 30,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              msg,
              style: TextStyle(
                color: colorLetter,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}