import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme.dart';
import '../data/election_kb.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/step_bar.dart';
import '../widgets/confidence_badge.dart';

class ElectionScreen extends StatefulWidget {
  const ElectionScreen({super.key});
  @override
  State<ElectionScreen> createState() => _ElectionScreenState();
}

class _ElectionScreenState extends State<ElectionScreen> {
  final List<Widget> _messages = [];
  final ScrollController _scroll = ScrollController();
  final TextEditingController _input = TextEditingController();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _addBot('أهلاً 👋 اكتبي أي معلومة انتخابية سمعتيها، وأنا أوضحلك إيه المؤكد وإيه لأ، وإيه الخطوة الجاية.');
  }

  void _addBot(String text) => setState(() {
        _messages.add(ChatBubble(sender: BubbleSender.bot, text: text));
        _scrollDown();
      });

  void _addUser(String text) => setState(() {
        _messages.add(ChatBubble(sender: BubbleSender.user, text: text));
        _scrollDown();
      });

  void _addCard(Widget w) => setState(() {
        _messages.add(w);
        _scrollDown();
      });

  void _scrollDown() {
    Future.delayed(const Duration(milliseconds: 80), () {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });
  }

  Future<void> _openIebc() async {
    final uri = Uri.parse('https://www.iebc.or.ke/');
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _send() async {
    final text = _input.text.trim();
    if (text.isEmpty || _busy) return;
    _input.clear();
    _addUser(text);
    final type = classifyElectionClaim(text);
    final info = electionKB[type]!;
    setState(() => _busy = true);

    // Step 1 — Understand
    _addCard(EngineCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StepBar(active: 0),
          const SizedBox(height: 10),
          const Text('① Understand', style: TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text('صنّفنا الادعاء كـ"${info.claim}". الناقص: ${info.missing}.',
              style: const TextStyle(height: 1.5)),
        ],
      ),
    ));

    await Future.delayed(const Duration(milliseconds: 500));
    // Step 2 — Verify
    _addCard(EngineCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StepBar(active: 1),
          const SizedBox(height: 10),
          const Text('② Verify', style: TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          const Text('بنقارن الادعاء بسجلات IEBC العلنية بدل ما الـAI يحكم بنفسه.', style: TextStyle(height: 1.5)),
          const SizedBox(height: 8),
          const InfoLine(label: 'Checked against', value: 'IEBC public statements (demo)'),
          const InfoLine(label: 'Last checked', value: 'Demo timestamp · الآن'),
        ],
      ),
    ));

    await Future.delayed(const Duration(milliseconds: 550));
    // Step 3 — Explain
    _addCard(EngineCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StepBar(active: 2),
          const SizedBox(height: 10),
          const Text('③ Explain', style: TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          ConfidenceBadge(confidence: info.confidence),
          const SizedBox(height: 8),
          InfoLine(label: 'إيه اللي نعرفه', value: info.found),
          InfoLine(label: 'إيه اللي لسه مش معروف', value: info.missing),
          InfoLine(label: 'ليه المصدر ده معتمد', value: info.why),
        ],
      ),
    ));

    await Future.delayed(const Duration(milliseconds: 400));
    // Step 4 — Right Route
    _addCard(EngineCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StepBar(active: 3),
          const SizedBox(height: 10),
          const Text('④ Right Route', style: TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          const Text('الخطوة الجاية بدل ما تفضلي بس "عارفة معلومة" من غير ما تعرفي تعملي إيه بيها.',
              style: TextStyle(height: 1.5)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...info.route.map((r) => ActionChip(
                    label: Text(r),
                    backgroundColor: RRColors.blueBg,
                    labelStyle: const TextStyle(color: RRColors.blue, fontWeight: FontWeight.w700),
                    side: BorderSide.none,
                    onPressed: () => ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text('Demo: $r'))),
                  )),
              ActionChip(
                label: const Text('🔗 iebc.or.ke'),
                backgroundColor: RRColors.okBg,
                labelStyle: const TextStyle(color: RRColors.ok, fontWeight: FontWeight.w700),
                side: BorderSide.none,
                onPressed: _openIebc,
              ),
            ],
          ),
        ],
      ),
    ));

    setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🗳️ Demo 2 · Election Trust')),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: RRColors.blueBg,
            padding: const EdgeInsets.all(10),
            child: const Text(
              'الـVerify هنا بيستخدم demo data ثابتة مبنية على تصريحات IEBC العلنية، مش API حي. '
              'في الإنتاج هيتصل ببوابة IEBC الرسمية مباشرة.',
              style: TextStyle(fontSize: 11, color: RRColors.blue, height: 1.5),
            ),
          ),
          Expanded(
            child: ListView(controller: _scroll, padding: const EdgeInsets.all(16), children: _messages),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      decoration: const InputDecoration(
                        hintText: 'مثال: قالولي إن مركز التصويت اتغير في منطقتي',
                        border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
                        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      ),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _busy ? null : _send,
                    icon: const Icon(Icons.send),
                    style: IconButton.styleFrom(backgroundColor: RRColors.primary, foregroundColor: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
