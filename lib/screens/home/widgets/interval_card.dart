import 'package:flutter/material.dart';

class IntervalCard extends StatelessWidget {
  final String title;
  final bool isSelected;
  const IntervalCard({
    required this.title,
    required this.isSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: isSelected
          ? BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(30),
            )
          : null,
      margin: EdgeInsets.symmetric(horizontal: 4),
      padding: EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 20,
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.amber.shade700 : Colors.grey.shade600,
          fontSize: 18,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }
}
