import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const RightRouteApp());

class RightRouteApp extends StatelessWidget {
  const RightRouteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RightRoute',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF246B5B)),
        scaffoldBackgroundColor: const Color(0xFFF7F8F6),
        cardTheme: const CardThemeData(
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = TextEditingController();
  bool loading = false;
  String? selectedMode;

  final examples = [
    'Someone is threatening me online. I do not know who I can trust or where to report it.',
    'I heard my government service now needs a new document. Is that true?',
    'I received a message saying my polling station has changed. Can I verify it?',
  ];

  Future<void> analyze() async {
    if (controller.text.trim().isEmpty) return;
    setState(() => loading = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => loading = false);
    Navigator.push(context, MaterialPageRoute(builder: (_) => TrustResultScreen(input: controller.text.trim())));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 700;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Row(children: [
          Icon(Icons.route_rounded, size: 28), SizedBox(width: 8),
          Text('RightRoute', style: TextStyle(fontWeight: FontWeight.w800)),
        ]),
        actions: [
          Padding(padding: const EdgeInsets.only(right: 16), child: Chip(label: Text('KENYA • DEMO'))),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: compact ? 20 : 56, vertical: 20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('From confusing information\nto the right action.', style: TextStyle(fontSize: 42, height: 1.05, fontWeight: FontWeight.w900)),
              const SizedBox(height: 14),
              Text('RightRoute helps people understand what they heard, verify it against trusted local sources, and reach the right next step.', style: TextStyle(fontSize: 17, height: 1.45, color: Colors.grey.shade700)),
              const SizedBox(height: 28),
              Card(color: Colors.white, child: Padding(padding: const EdgeInsets.all(22), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('What happened?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                TextField(
                  controller: controller,
                  minLines: 4,
                  maxLines: 7,
                  decoration: InputDecoration(
                    hintText: 'Tell us in your own words. No need to know the official terms.',
                    filled: true,
                    fillColor: const Color(0xFFF4F6F3),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(spacing: 8, runSpacing: 8, children: examples.map((e) => ActionChip(label: Text(e.length > 54 ? '${e.substring(0, 54)}…' : e), onPressed: () => setState(() => controller.text = e))).toList()),
                const SizedBox(height: 18),
                SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: loading ? null : analyze, icon: loading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.search_rounded), label: Text(loading ? 'Checking trusted routes…' : 'Understand & verify'))),
              ]))),
              const SizedBox(height: 24),
              Wrap(spacing: 12, runSpacing: 12, children: [
                _ModeCard(icon: Icons.verified_user_rounded, title: 'Verify something', text: 'Check a claim or announcement.', onTap: () => setState(() => controller.text = examples[2])),
                _ModeCard(icon: Icons.account_balance_rounded, title: 'Find a service', text: 'Navigate a public service.', onTap: () => setState(() => controller.text = examples[1])),
                _ModeCard(icon: Icons.shield_rounded, title: 'Safety & support', text: 'Find a safe reporting route.', onTap: () => setState(() => controller.text = examples[0])),
              ]),
              const SizedBox(height: 28),
              Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: const Color(0xFFEAF3EF), borderRadius: BorderRadius.circular(18)), child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.lock_outline_rounded), SizedBox(width: 12),
                Expanded(child: Text('Privacy-first demo: RightRoute does not ask for your identity to explain a route. For real deployments, sensitive cases should use secure, jurisdiction-specific reporting systems.', style: TextStyle(height: 1.4))),
              ])),
            ]),
          ),
        ),
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  final IconData icon; final String title; final String text; final VoidCallback onTap;
  const _ModeCard({required this.icon, required this.title, required this.text, required this.onTap});
  @override Widget build(BuildContext context) => SizedBox(width: 300, child: Card(child: InkWell(borderRadius: BorderRadius.circular(20), onTap: onTap, child: Padding(padding: const EdgeInsets.all(18), child: Row(children: [Icon(icon, size: 30), const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w800)), const SizedBox(height: 4), Text(text, style: TextStyle(color: Colors.grey.shade700))]))])))));
}

class TrustResultScreen extends StatelessWidget {
  final String input;
  const TrustResultScreen({super.key, required this.input});

  bool get safety => input.toLowerCase().contains('threat') || input.toLowerCase().contains('report') || input.toLowerCase().contains('harass');

  Future<void> openUrl(BuildContext context, String url) async {
    final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('The official route could not be opened on this device.')));
  }

  @override
  Widget build(BuildContext context) {
    final sources = safety ? [
      ('Kenya Digital Safe Space', 'Official State Department for Gender & Affirmative Action', 'https://ogbv.gender.go.ke/'),
      ('Kenya Ministry of Gender', 'Official government source • GBV prevention and response: 1195', 'https://www.migecah.go.ke/'),
    ] : [
      ('Kenya eCitizen', 'Official government services portal', 'https://ag.ecitizen.go.ke/'),
      ('Kenya ICT Ministry', 'Official government communication and policy source', 'https://www.ict.go.ke/'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('RightRoute result')), 
      body: SingleChildScrollView(padding: const EdgeInsets.all(22), child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 900), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFFEAF3EF), borderRadius: BorderRadius.circular(20)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(children: [Icon(Icons.auto_awesome_rounded), SizedBox(width: 8), Text('WHAT WE UNDERSTOOD', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .6))]),
          const SizedBox(height: 10), Text(input, style: const TextStyle(fontSize: 18, height: 1.4)),
        ])),
        const SizedBox(height: 18),
        _TrustCard(safety: safety),
        const SizedBox(height: 18),
        _Section(title: 'What this means', child: Text(safety ? 'This may be technology-facilitated gender-based violence. You do not need to decide the legal label yourself before seeking support. The safest next step is to preserve evidence, secure your accounts, and use an official support/reporting route.' : 'Do not rely on a forwarded message alone. Check the official source, confirm the date and scope, and use the official service route when available.', style: const TextStyle(fontSize: 16, height: 1.5))),
        const SizedBox(height: 18),
        _Section(title: 'What we are not sure about', child: Text(safety ? 'A message alone cannot establish the level of immediate danger. If you are in immediate danger, use emergency services rather than waiting for an online verification.' : 'The exact requirement may depend on the service and your circumstances. RightRoute should surface uncertainty instead of inventing an answer.', style: const TextStyle(fontSize: 16, height: 1.5))),
        const SizedBox(height: 18),
        _Section(title: 'Your right route', child: Column(children: [
          _RouteTile(icon: Icons.open_in_new_rounded, title: safety ? 'Digital Safe Space' : 'eCitizen', subtitle: safety ? 'Go to the official reporting and support route.' : 'Go to Kenya’s official government services portal.', onTap: () => openUrl(context, sources[0].$3)),
          const SizedBox(height: 10),
          if (safety) _RouteTile(icon: Icons.phone_in_talk_rounded, title: 'GBV Prevention & Response: 1195', subtitle: 'Kenya Ministry of Gender lists 1195 as a national GBV support route.', onTap: () => openUrl(context, sources[1].$3)),
          if (!safety) _RouteTile(icon: Icons.account_balance_rounded, title: 'Government communication source', subtitle: 'Check the official government communication source.', onTap: () => openUrl(context, sources[1].$3)),
        ])),
        const SizedBox(height: 18),
        _Section(title: 'Why should I trust this?', child: Column(children: sources.map((s) => Padding(padding: const EdgeInsets.only(bottom: 10), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Icon(Icons.verified_rounded, size: 20), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(s.$1, style: const TextStyle(fontWeight: FontWeight.w800)), Text(s.$2, style: TextStyle(color: Colors.grey.shade700)), Text(s.$3, style: TextStyle(color: Colors.grey.shade600, fontSize: 12))]))]))).toList())),
        const SizedBox(height: 18),
        Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(16)), child: const Text('DEMO TRUST MODEL\nSource identified • official domain • last checked: 21 Sep 2026 • uncertainty shown when evidence is incomplete. In production, this layer would retrieve and timestamp live evidence instead of using demo data.', style: TextStyle(height: 1.5))),
      ]))),
    ));
  }
}

class _TrustCard extends StatelessWidget {
  final bool safety; const _TrustCard({required this.safety});
  @override Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(20), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.green.shade50, shape: BoxShape.circle), child: const Icon(Icons.verified_rounded)), const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('TRUST STATUS', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .6)), const SizedBox(height: 6), Text(safety ? 'Official sources identified' : 'Official source identified', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)), const SizedBox(height: 6), Text('Source identified • official domain • last checked 21 Sep 2026 • demo snapshot', style: TextStyle(color: Colors.grey.shade700)), const SizedBox(height: 8), Text('RightRoute does not treat the AI as the source of truth. It uses authoritative evidence to support the route.', style: TextStyle(color: Colors.grey.shade800, height: 1.35))]))])));
}

class _Section extends StatelessWidget { final String title; final Widget child; const _Section({required this.title, required this.child}); @override Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)), const SizedBox(height: 10), child]))); }
class _RouteTile extends StatelessWidget { final IconData icon; final String title, subtitle; final VoidCallback onTap; const _RouteTile({required this.icon, required this.title, required this.subtitle, required this.onTap}); @override Widget build(BuildContext context) => ListTile(contentPadding: const EdgeInsets.all(10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: BorderSide(color: Colors.grey.shade200)), leading: Icon(icon), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)), subtitle: Padding(padding: const EdgeInsets.only(top: 4), child: Text(subtitle)), trailing: const Icon(Icons.arrow_forward_rounded), onTap: onTap); }
