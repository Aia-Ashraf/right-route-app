class GbvSource {
  final String name;
  final String description;
  final String url;
  const GbvSource(this.name, this.description, this.url);
}

class GbvScenario {
  final String key;
  final String emoji;
  final String title;
  final String intro; // first bot message after the user picks this scenario
  final List<String> nextActions;

  const GbvScenario({
    required this.key,
    required this.emoji,
    required this.title,
    required this.intro,
    required this.nextActions,
  });
}

const List<GbvScenario> gbvScenarios = [
  GbvScenario(
    key: 'travel',
    emoji: '🧳',
    title: 'مسافرة لوحدي / سائحة',
    intro:
        'فهمت. إنتِ مسافرة لوحدك دلوقتي. عايزة نبدأ بـCheck-in سريع (وقت + مكان تقريبي) عشان لو احتجتِ مساعدة يكون في أثر، ولا عندك موقف معين حاصل دلوقتي؟',
    nextActions: ['📍 ابدئي Check-in', '🆘 عندي موقف دلوقتي', '📞 أرقام طوارئ Kenya'],
  ),
  GbvScenario(
    key: 'journalist',
    emoji: '📰',
    title: 'أمان صحفية',
    intro:
        'تمام. الأولوية إنك تبقي آمنة وموثقة. عايزة تبلغي عن تهديد، ولا تعرفي مصادر حماية الصحفيين في كينيا؟',
    nextActions: ['🚨 بلاغ تهديد', '🛡️ مصادر حماية صحفيين', '💾 احفظي دليل بأمان'],
  ),
  GbvScenario(
    key: 'digital',
    emoji: '📱',
    title: 'أمان رقمي / عنف رقمي',
    intro:
        'تحرش رقمي أو انتحال شخصية أو تسريب صور من غير إذن — قوليلي إيه اللي حصل بشكل عام وأقولك الخطوة الأقرب.',
    nextActions: ['🚫 تحرش/تهديد أونلاين', '🖼️ محتوى بدون إذن', '📄 بلاغ رسمي (DCI)'],
  ),
  GbvScenario(
    key: 'local',
    emoji: '🏛️',
    title: 'خدمة عامة متعطلة',
    intro:
        'مؤسسة أو خدمة عامة مش بتستجيب أو موجّهاكي غلط؟ قوليلي نوع الخدمة (صحة/تسجيل مدني/شرطة/غيره) عشان أوجهك للمسار الصح.',
    nextActions: ['🏥 خدمة صحية', '📄 تسجيل/وثائق', '🧾 شكوى متأخرة'],
  ),
  GbvScenario(
    key: 'conflict',
    emoji: '🤝',
    title: 'خلاف محلي / توتر',
    intro:
        'خلاف مع جار أو مجتمع محلي وعايزة تهدّي الموقف قبل ما يتصاعد؟ أقدر أوجهك لمسارات وساطة محلية معروفة.',
    nextActions: ['🕊️ مسار وساطة محلي', '👮 لو فيه تهديد مباشر', '📞 خط دعم مجتمعي'],
  ),
];

const List<GbvSource> gbvSources = [
  GbvSource('Kenya Police Service', 'Emergency line + GBV desks.', 'https://www.nationalpolice.go.ke/'),
  GbvSource('National GBV Hotline (1195)', 'Toll-free 24/7 GBV support line, Kenya.', 'https://gvrc.or.ke/'),
  GbvSource('Media Council of Kenya', 'Journalist safety guidance and reporting.', 'https://mediacouncil.or.ke/'),
  GbvSource('Directorate of Criminal Investigations', 'Cybercrime and digital-abuse reporting.', 'https://www.dci.go.ke/'),
  GbvSource('Immigration Department, Kenya', 'Visitor documentation and status support.', 'https://www.immigration.go.ke/'),
];
