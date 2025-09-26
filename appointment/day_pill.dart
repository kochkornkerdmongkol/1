import 'package:flutter/material.dart';
import 'app_colors.dart';

class DayPill extends StatelessWidget {
  final String text; // เช่น "8\nWed"
  final bool selected;
  const DayPill({super.key, required this.text, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54,
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(vertical: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? AppColors.pillSel : Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          height: 1.2,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : Colors.black87,
        ),
      ),
    );
  }
}
