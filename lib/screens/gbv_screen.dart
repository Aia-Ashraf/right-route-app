import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme.dart';
import '../data/gbv_data.dart';
import '../widgets/chat_bubble.dart';

class GbvScreen extends StatefulWidget {
  const GbvScreen({super.key});
  @override
  State<GbvScreen> createState() => _GbvScreenState();
}

class _GbvScreenState extends State<GbvScreen> {
  final List<Widget> _messages = [];
  final ScrollController _scroll = ScrollController();
  bool _scenarioChosen = false;

  @override
  void initState() {
    super.initState();
    _addBot('أهلاً 👋 أنا هنا أساعدك توصلي للخطوة الصح بسرعة وبأمان. إيه الموقف اللي إنتِ فيه دلوقتي؟');
  }

  void _addBot(String text) {
    setState(() => _messages.add(ChatBubble(sender: BubbleSender.bot, text: text)));
    _scrollDown();
  }

  void _addUser(String text) {
    setState(() => _messages.add(ChatBubble(sender: BubbleSender.user, text: text)));
    _scrollDown();
  }

  void _scrollDown() {
    Future.delayed(const Duration(milliseconds: 80), () {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });
  }

  void _pickScenario(GbvScenario s) {
    _addUser('${s.emoji} ${s.title}');
    setState(() => _scenarioChosen = true);
    Future.delayed(const Duration(milliseconds: 300), () {
      _addBot(s.intro);
      Future.delayed(const Duration(milliseconds: 400), () {
        setState(() {
          _messages.add(_ActionChips(actions: s.nextActions, onTap: (a) {
            _addUser(a);
            Future.delayed(const Duration(milliseconds: 300), () {
              _addBot('✓ Demo: ده هيفتح مسار "$a" في المنتج الكامل. هنا بنعرض الـflow بس.');
            });
          }));
        });
        _scrollDown();
      });
    });
  }

  Future<void> _openSource(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🆘 Demo 1 · GBV / Safety')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              children: [
                ..._messages,
                if (!_scenarioChosen) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: gbvScenarios
                        .map((s) => ActionChip(
                              label: Text('${s.emoji} ${s.title}'),
                              backgroundColor: Colors.white,
                              side: const BorderSide(color: Color(0xFFE5DEE9)),
                              onPressed: () => _pickScenario(s),
                            ))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
            child: Row(
              children: [
                Expanded(
                  child: Text('Trust Layer — مصادر Kenya الرسمية',
                      style: TextStyle(fontSize: 11, color: RRColors.muted)),
                ),
                TextButton(
                  onPressed: () => _showSources(context),
                  child: const Text('عرض المصادر'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showSources(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Trust Layer', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
            const SizedBox(height: 12),
            ...gbvSources.map((s) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                  subtitle: Text(s.description),
                  trailing: const Icon(Icons.open_in_new, size: 16),
                  onTap: () => _openSource(s.url),
                )),
          ],
        ),
      ),
    );
  }
}

class _ActionChips extends StatelessWidget {
  final List<String> actions;
  final void Function(String) onTap;
  const _ActionChips({required this.actions, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: actions
            .map((a) => ActionChip(
                  label: Text(a),
                  backgroundColor: RRColors.blueBg,
                  labelStyle: const TextStyle(color: RRColors.blue, fontWeight: FontWeight.w700),
                  side: BorderSide.none,
                  onPressed: () => onTap(a),
                ))
            .toList(),
      ),
    );
  }
}
