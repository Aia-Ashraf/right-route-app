import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/election_kb.dart';

class ConfidenceBadge extends StatelessWidget {
  final Confidence confidence;
  const ConfidenceBadge({super.key, required this.confidence});

  @override
  Widget build(BuildContext context) {
    late Color bg, fg;
    late String label;
    switch (confidence) {
      case Confidence.ok:
        bg = RRColors.okBg;
        fg = RRColors.ok;
        label = '✓ مؤكد';
        break;
      case Confidence.false_:
        bg = RRColors.dangerBg;
        fg = RRColors.danger;
        label = '✗ الأرجح غير صحيح';
        break;
      case Confidence.unclear:
        bg = RRColors.blueBg;
        fg = RRColors.blue;
        label = '⚠️ غير مؤكد بعد';
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(99)),
      child: Text(label, style: TextStyle(color: fg, fontWeight: FontWeight.w900, fontSize: 12)),
    );
  }
}
