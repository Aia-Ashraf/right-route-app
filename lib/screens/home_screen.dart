import 'package:flutter/material.dart';
import '../theme.dart';
import 'gbv_screen.dart';
import 'election_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(color: RRColors.primary, borderRadius: BorderRadius.circular(10)),
              alignment: Alignment.center,
              child: const Text('RR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('RightRoute', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                Text('Africa-first · Kenya · GBV + Election PoC',
                    style: TextStyle(fontSize: 10, color: RRColors.muted)),
              ],
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'مش لازم تعرفي النظام كله.\nاعرفي الخطوة الجاية.',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, height: 1.4),
            ),
            const SizedBox(height: 10),
            const Text(
              'RightRoute محرك واحد — Understand → Verify → Explain → Right Route — '
              'بيتطبق على مواقف مختلفة. Demo 1: أمان النساء والزوار. '
              'Demo 2: التحقق من معلومة انتخابية. نفس المحرك، سياقين مختلفين.',
              style: TextStyle(fontSize: 14, height: 1.6, color: RRColors.muted),
            ),
            const SizedBox(height: 24),
            const _SectionLabel('اختاري الدولة'),
            const SizedBox(height: 10),
            _CountryRow(),
            const SizedBox(height: 28),
            const _SectionLabel('الـDemos'),
            const SizedBox(height: 10),
            _DemoCard(
              emoji: '🆘',
              title: 'Demo 1 · GBV / Safety',
              subtitle: 'أمان النساء، الزوار، الصحفيين، والخدمات المحلية.',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GbvScreen())),
            ),
            const SizedBox(height: 12),
            _DemoCard(
              emoji: '🗳️',
              title: 'Demo 2 · Election Trust',
              subtitle: 'تحقق من ادعاءات انتخابية مقابل مصادر IEBC الرسمية.',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ElectionScreen())),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);
  @override
  Widget build(BuildContext context) =>
      Text(text, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: RRColors.muted));
}

class _CountryRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final countries = [
      ('🇰🇪', 'Kenya', true),
      ('🇬🇭', 'Ghana', false),
      ('🇳🇬', 'Nigeria', false),
      ('🇷🇼', 'Rwanda', false),
    ];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: countries.map((c) {
        final (flag, name, active) = c;
        return Opacity(
          opacity: active ? 1 : 0.45,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: active ? RRColors.primary : const Color(0xFFE5DEE9), width: active ? 2 : 1),
            ),
            child: Column(
              children: [
                Text('$flag $name', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                if (!active)
                  const Text('architecture only', style: TextStyle(fontSize: 9, color: RRColors.muted)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _DemoCard extends StatelessWidget {
  final String emoji, title, subtitle;
  final VoidCallback onTap;
  const _DemoCard({required this.emoji, required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEFE8F2)),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(fontSize: 12, color: RRColors.muted, height: 1.4)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: RRColors.muted),
          ],
        ),
      ),
    );
  }
}
