enum DhikrTimeSlot {
  waking('Uyanınca', 'Güne şükürle başlangıç', '🌅'),
  morning('Sabah', 'Sabah namazı sonrası korunma ve tesbih', '☀️'),
  afterPrayer('Namaz Sonrası', 'Her farz namazın ardından', '🕌'),
  daytime('Gün İçi', 'Yolda, işte ve boş vakitlerde', '🌿'),
  evening('Akşam', 'İkindi sonrası / akşam girerken', '🌇'),
  sleep('Uyumadan Önce', 'Yatağa girince sünnet zikirler', '🌙');

  const DhikrTimeSlot(this.title, this.subtitle, this.emoji);

  final String title;
  final String subtitle;
  final String emoji;
}

class Dhikr {
  const Dhikr({
    required this.id,
    required this.slot,
    required this.title,
    required this.arabic,
    required this.transliteration,
    required this.meaning,
    required this.virtue,
    required this.source,
    required this.targetCount,
    this.shortNotificationText,
  });

  final String id;
  final DhikrTimeSlot slot;
  final String title;
  final String arabic;
  final String transliteration;
  final String meaning;
  final String virtue;
  final String source;
  final int targetCount;
  final String? shortNotificationText;
}
