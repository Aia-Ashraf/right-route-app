import 'package:flutter/material.dart';
import '../theme.dart';

/// Visual indicator of the shared RightRoute engine:
/// Understand → Verify → Explain → Route
/// [active] is the index (0-3) of the furthest step reached so far.
class StepBar extends StatelessWidget {
  final int active;
  const StepBar({super.key, required this.active});

  static const steps = ['Understand', 'Verify', 'Explain', 'Route'];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(steps.length, (i) {
        final on = i <= active;
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 2),
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: on ? RRColors.primary : const Color(0xFFF1EDF3),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              steps[i],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: on ? Colors.white : RRColors.muted,
              ),
            ),
          ),
        );
      }),
    );
  }
}
