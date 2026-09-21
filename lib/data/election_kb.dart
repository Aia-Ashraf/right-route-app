/// Mock "official record" the Verify step checks against.
/// Clearly demo data, modeled on real IEBC / Media Council of Kenya public statements —
/// NOT a live API call. In production, this step should call the official IEBC
/// verification endpoint / registration portal directly.
enum ElectionClaimType { pollingChanged, registration, resultsLeak, other }

enum Confidence { ok, unclear, false_ }

class ElectionClaimInfo {
  final String claim;
  final String missing;
  final Confidence confidence;
  final String found;
  final String why;
  final List<String> route;

  const ElectionClaimInfo({
    required this.claim,
    required this.missing,
    required this.confidence,
    required this.found,
    required this.why,
    required this.route,
  });
}

const Map<ElectionClaimType, ElectionClaimInfo> electionKB = {
  ElectionClaimType.pollingChanged: ElectionClaimInfo(
    claim: 'تغيير مركز تصويت',
    missing: 'المنطقة/الدائرة الانتخابية غير محددة',
    confidence: Confidence.unclear,
    found:
        'لا يوجد إعلان رسمي من IEBC بتغيير مراكز التصويت بهذا الشكل حتى تاريخ آخر تحديث في الـDemo.',
    why:
        'IEBC هي الجهة الوحيدة دستوريًا (Article 88) المخوّلة بإدارة الانتخابات والإعلان عن أي تغييرات، وبتنشرها عبر قنواتها الرسمية.',
    route: [
      '🔎 تحققي مباشرة عبر IEBC',
      '💾 احفظي الدليل (رسالة/منشور)',
      '🚫 متشاركيش المعلومة لحد ما تتأكدي',
    ],
  ),
  ElectionClaimType.registration: ElectionClaimInfo(
    claim: 'حالة القيد في سجل الناخبين',
    missing: 'رقم الهوية غير مُدخل (الـDemo لا يطلب بيانات حقيقية)',
    confidence: Confidence.unclear,
    found:
        'التحقق الفعلي من القيد بيتم فقط عبر بوابة IEBC الرسمية أو مراكز التسجيل (Huduma Centres)، مش عبر تخمين النموذج.',
    why:
        'بيانات الناخبين حساسة؛ RightRoute ما بيخزنش ولا بيتحقق منها بنفسه — بيوجّهك للمصدر المخوّل بس.',
    route: [
      '🔎 تحققي من قيدك على iebc.or.ke',
      '📍 أو زوري أقرب مركز تسجيل',
      '✓ خدي لقطة تأكيد بعد التحقق',
    ],
  ),
  ElectionClaimType.resultsLeak: ElectionClaimInfo(
    claim: 'نتائج انتخابية "متسربة"',
    missing: 'لا يوجد انتخابات معلنة رسميًا في الوقت الحالي',
    confidence: Confidence.false_,
    found:
        'IEBC صرّحت إنه لا يوجد إعلان رسمي لتاريخ انتخابات 2027 حتى الآن، وحذّرت من ادعاءات تلاعب أو نتائج قبل أي إعلان رسمي.',
    why:
        'أي "نتيجة" قبل انتخابات معلنة ومنعقدة فعليًا لا يمكن التحقق منها بالتعريف، وده نمط معروف من المعلومات المضللة حسب تحذيرات IEBC وMedia Council of Kenya.',
    route: [
      '🔎 راجعي بيانات IEBC الرسمية',
      '📵 متشاركيش الادعاء',
      '📣 لو منتشر بشكل واسع، بلّغي MCK',
    ],
  ),
  ElectionClaimType.other: ElectionClaimInfo(
    claim: 'ادعاء انتخابي عام',
    missing: 'النوع غير محدد بدقة',
    confidence: Confidence.unclear,
    found: 'محتاجين تفاصيل أكتر عشان نقارنه بمصدر رسمي محدد.',
    why: 'من غير مصدر رسمي مطابق، RightRoute بيفضّل يقول "مش متأكد" بدل ما يخمّن.',
    route: [
      '🔎 افتحي IEBC مباشرة',
      '❓ قوليلي تفاصيل أكتر',
      '💾 احفظي مصدر الادعاء الأصلي',
    ],
  ),
};

/// Very simple keyword classifier — mirrors the web PoC. In production this
/// step should be a real LLM/NLP classification call, not string matching.
ElectionClaimType classifyElectionClaim(String text) {
  final s = text.toLowerCase();
  if (RegExp(r'مركز|تصويت|centre|station|اتغير').hasMatch(s)) {
    return ElectionClaimType.pollingChanged;
  }
  if (RegExp(r'سجل|قيد|register|اسمي|هويت').hasMatch(s)) {
    return ElectionClaimType.registration;
  }
  if (RegExp(r'نتيج|تسرب|result|فاز|كسب').hasMatch(s)) {
    return ElectionClaimType.resultsLeak;
  }
  return ElectionClaimType.other;
}
