import 'package:flutter/material.dart';
import '../theme.dart';

enum BubbleSender { user, bot }

class ChatBubble extends StatelessWidget {
  final BubbleSender sender;
  final String text;
  const ChatBubble({super.key, required this.sender, required this.text});

  @override
  Widget build(BuildContext context) {
    final isUser = sender == BubbleSender.user;
    return Align(
      alignment: isUser ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.78),
        decoration: BoxDecoration(
          color: isUser ? RRColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: isUser ? null : Border.all(color: const Color(0xFFEFE8F2)),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isUser ? Colors.white : RRColors.ink,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}

/// A card used for each engine step (Understand / Verify / Explain / Route).
class EngineCard extends StatelessWidget {
  final Widget child;
  const EngineCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEFE8F2)),
        boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: child,
    );
  }
}

class InfoLine extends StatelessWidget {
  final String label;
  final String value;
  const InfoLine({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12, color: RRColors.muted)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 14, color: RRColors.ink, height: 1.4)),
        ],
      ),
    );
  }
}
