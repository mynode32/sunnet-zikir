import '../models/dhikr.dart';

const List<Dhikr> kDhikrCatalog = [
  // 1. UYANINCA
  Dhikr(
    id: 'waking_hamd',
    slot: DhikrTimeSlot.waking,
    title: 'Uyanma Hamdi',
    arabic: 'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ',
    transliteration:
        "Elhamdülillâhillezî ahyânâ ba'de mâ emâtenâ ve ileyhi'n-nüşûr.",
    meaning:
        'Bizi öldürdükten (uyuttuktan) sonra dirilten Allah’a hamdolsun. Dönüş ancak O’nadır.',
    virtue: 'Peygamber Efendimiz (s.a.v.) uyandığında ilk olarak bu hamdi okurdu.',
    source: 'Buhârî, Daavât, 7',
    targetCount: 1,
  ),

  // 2. SABAH
  Dhikr(
    id: 'morning_seyyidul_istigfar',
    slot: DhikrTimeSlot.morning,
    title: 'Seyyidü’l-İstiğfâr (Sabah)',
    arabic:
        'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ',
    transliteration:
        "Allâhümme ente Rabbî lâ ilâhe illâ ente, halaktenî ve ene abdüke ve ene alâ ahdike ve va'dike me'steta'tü, eûzü bike min şerri mâ sana'tü, ebûü leke bi-ni'metike aleyye ve ebûü bi-zenbî, fağfirlî feinnehû lâ yağfiru'z-zünûbe illâ ente.",
    meaning:
        'Allah’ım! Sen benim Rabbimsin, Senden başka ilah yoktur. Beni Sen yarattın, ben Senin kulunum. Gücüm yettiğince Sana verdiğim söz ve vaad üzereyim. Yaptığım kötülüklerin şerrinden Sana sığınırım. Üzerimdeki nimetlerini itiraf eder, günahımı da ikrar ederim. Beni bağışla; zira günahları Senden başka bağışlayacak yoktur.',
    virtue:
        'İnanarak sabah okuyup akşam olmadan vefat eden kimse cennet ehlindendir.',
    source: 'Buhârî, Daavât, 2, 16',
    targetCount: 1,
  ),
  Dhikr(
    id: 'morning_korunma',
    slot: DhikrTimeSlot.morning,
    title: 'Korunma Zikri (Sabah)',
    arabic:
        'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ',
    transliteration:
        "Bismillâhillezî lâ yedurru mea'smihî şey'ün fi'l-ardı velâ fi's-semâi ve hüve's-Semîu'l-Alîm.",
    meaning:
        'İsmiyle birlikte yerde ve gökte hiçbir şeyin zarar veremeyeceği Allah’ın adıyla. O hakkıyla işiten ve bilendir.',
    virtue: 'Sabah üç defa okuyana akşama kadar ansızın bir bela ve zarar dokunmaz.',
    source: 'Ebû Dâvûd, Edeb, 101; Tirmizî, Daavât, 13 (Sahih)',
    targetCount: 3,
  ),
  Dhikr(
    id: 'morning_riza',
    slot: DhikrTimeSlot.morning,
    title: 'Rıza Zikri',
    arabic:
        'رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ نَبِيًّا',
    transliteration:
        "Radîtü billâhi Rabben ve bi'l-İslâmi dînen ve bi-Muhammedin (s.a.v.) nebiyyen.",
    meaning:
        'Rab olarak Allah’tan, din olarak İslam’dan, peygamber olarak Muhammed’den (s.a.v.) razı oldum.',
    virtue: 'Sabah-akşam üçer defa söyleyenin kıyamet günü razı edilmesi Allah üzerine bir hak olur.',
    source: 'Ebû Dâvûd, Edeb, 101; Müslim, İmâre, 116',
    targetCount: 3,
  ),
  Dhikr(
    id: 'morning_tevhid_100',
    slot: DhikrTimeSlot.morning,
    title: 'Günde 100 Tevhid',
    arabic:
        'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ',
    transliteration:
        "Lâ ilâhe illallâhü vahdehû lâ şerîke leh, lehü'l-mülkü ve lehü'l-hamdü ve hüve alâ külli şey'in kadîr.",
    meaning:
        'Allah’tan başka ilah yoktur, O tektir, ortağı yoktur. Mülk O’nundur, hamd O’nadır. O her şeye kadirdir.',
    virtue:
        'Günde 100 defa okuyana 10 köle azat etmiş gibi sevap verilir, 100 iyilik yazılır, 100 günahı silinir ve akşama kadar şeytandan korunur.',
    source: 'Buhârî, Daavât, 64; Müslim, Zikir, 28',
    targetCount: 100,
    shortNotificationText:
        'Lâ ilâhe illallâhü vahdehû lâ şerîke leh... (Mülk ve hamd O’nadır, O her şeye kadirdir.)',
  ),
  Dhikr(
    id: 'morning_subhanallahi_ve_bihamdihi',
    slot: DhikrTimeSlot.morning,
    title: 'Sabah Tesbihi (100)',
    arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
    transliteration: 'Sübhânallâhi ve bi-hamdihî.',
    meaning: 'Allah’ı hamdiyle tesbih eder, her türlü eksiklikten tenzih ederim.',
    virtue:
        'Sabah ve akşam yüz defa okuyanın günahları deniz köpüğü kadar çok olsa bile bağışlanır.',
    source: 'Buhârî, Daavât, 65; Müslim, Zikir, 28-29',
    targetCount: 100,
    shortNotificationText:
        'Sübhânallâhi ve bi-hamdihî — Allah’ı hamdiyle tesbih ederim.',
  ),

  // 3. NAMAZ SONRASI
  Dhikr(
    id: 'prayer_istigfar_selam',
    slot: DhikrTimeSlot.afterPrayer,
    title: 'Selam Sonrası İstiğfar',
    arabic:
        'أَسْتَغْفِرُ اللَّهَ (٣) اللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ، تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
    transliteration:
        "Estağfirullâh (3 defa) — Allâhümme ente's-selâmü ve minke's-selâm, tebârekte yâ ze'l-celâli ve'l-ikrâm.",
    meaning:
        'Allah’tan bağışlanma dilerim (3). Allah’ım! Sen Selâm’sın, esenlik Sendendir. Ey celâl ve ikram sahibi, Sen ne yücesin.',
    virtue: 'Peygamber Efendimiz (s.a.v.) namazdan selam verir vermez bunu okurdu.',
    source: 'Müslim, Mesâcid, 135',
    targetCount: 3,
  ),
  Dhikr(
    id: 'prayer_subhanallah_33',
    slot: DhikrTimeSlot.afterPrayer,
    title: '33 Sübhânallâh',
    arabic: 'سُبْحَانَ اللَّهِ',
    transliteration: 'Sübhânallâh',
    meaning: 'Allah bütün eksikliklerden münezzehtir.',
    virtue: 'Her farz namazın ardından 33 defa okunur.',
    source: 'Müslim, Mesâcid, 146',
    targetCount: 33,
  ),
  Dhikr(
    id: 'prayer_elhamdulillah_33',
    slot: DhikrTimeSlot.afterPrayer,
    title: '33 Elhamdülillâh',
    arabic: 'الْحَمْدُ لِلَّهِ',
    transliteration: 'Elhamdülillâh',
    meaning: 'Bütün hamd ve övgüler Allah’a mahsustur.',
    virtue: 'Her farz namazın ardından 33 defa okunur.',
    source: 'Müslim, Mesâcid, 146',
    targetCount: 33,
  ),
  Dhikr(
    id: 'prayer_allahuekber_33',
    slot: DhikrTimeSlot.afterPrayer,
    title: '33 Allâhü Ekber',
    arabic: 'اللَّهُ أَكْبَرُ',
    transliteration: 'Allâhü ekber',
    meaning: 'Allah en büyüktür.',
    virtue:
        '33’er tesbih, tahmid ve tekbirle birlikte yüzüncüyü Tevhid ile tamamlayanın günahları deniz köpüğü kadar olsa da bağışlanır.',
    source: 'Müslim, Mesâcid, 146',
    targetCount: 33,
  ),

  // 4. GÜN İÇİ
  Dhikr(
    id: 'day_dile_hafif',
    slot: DhikrTimeSlot.daytime,
    title: 'Mizanda Ağır İki Kelime',
    arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ',
    transliteration: "Sübhânallâhi ve bi-hamdihî, Sübhânallâhi'l-azîm.",
    meaning:
        'Allah’ı hamdiyle tesbih ederim, yüce Allah’ı her türlü eksiklikten tenzih ederim.',
    virtue: 'Dile hafif, mizanda (terazide) ağır ve Rahmân’a en sevgili iki kelime.',
    source: 'Buhârî, Daavât, 65; Müslim, Zikir, 31',
    targetCount: 33,
    shortNotificationText:
        "Sübhânallâhi ve bi-hamdihî, Sübhânallâhi'l-azîm — Dile hafif, mizanda ağır zikir.",
  ),
  Dhikr(
    id: 'day_istigfar',
    slot: DhikrTimeSlot.daytime,
    title: 'Günlük İstiğfar',
    arabic: 'أَسْتَغْفِرُ اللَّهَ وَأَتُوبُ إِلَيْهِ',
    transliteration: 'Estağfirullâh ve etûbü ileyh.',
    meaning: 'Allah’tan bağışlanma diler ve O’na tövbe ederim.',
    virtue:
        'Efendimiz (s.a.v.): "Vallahi ben günde yetmişten fazla (başka rivayette yüz defa) Allah’a istiğfar edip tövbe ediyorum." buyurmuştur.',
    source: 'Buhârî, Daavât, 3; Müslim, Zikir, 41',
    targetCount: 100,
    shortNotificationText:
        'Estağfirullâh ve etûbü ileyh — Allah’tan bağışlanma diler ve O’na tövbe ederim.',
  ),
  Dhikr(
    id: 'day_salavat',
    slot: DhikrTimeSlot.daytime,
    title: 'Salavât-ı Şerîfe',
    arabic: 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ',
    transliteration: 'Allâhümme salli alâ Muhammedin ve alâ âli Muhammed.',
    meaning: 'Allah’ım! Muhammed’e ve Muhammed’in âline rahmet eyle.',
    virtue: 'Kim bana bir defa salât getirirse, Allah ona on defa rahmet eder.',
    source: 'Müslim, Salât, 70',
    targetCount: 33,
    shortNotificationText:
        'Allâhümme salli alâ Muhammed — Bir salavata Allah’tan on rahmet.',
  ),
  Dhikr(
    id: 'day_havkale',
    slot: DhikrTimeSlot.daytime,
    title: 'Cennet Hazinesi (Havkale)',
    arabic: 'لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
    transliteration: 'Lâ havle velâ kuvvete illâ billâh.',
    meaning: 'Güç ve kuvvet yalnızca Allah’tandır.',
    virtue: 'Cennet hazinelerinden bir hazinedir; özellikle yorgunluk ve darlık anında okunur.',
    source: 'Buhârî, Daavât, 50; Müslim, Zikir, 44',
    targetCount: 33,
    shortNotificationText:
        'Lâ havle velâ kuvvete illâ billâh — Güç ve kuvvet yalnızca Allah’tandır.',
  ),
  Dhikr(
    id: 'day_dort_soz',
    slot: DhikrTimeSlot.daytime,
    title: 'Allah’a En Sevimli Dört Söz',
    arabic: 'سُبْحَانَ اللَّهِ، وَالْحَمْدُ لِلَّهِ، وَلَا إِلَهَ إِلَّا اللَّهُ، وَاللَّهُ أَكْبَرُ',
    transliteration:
        'Sübhânallâhi velhamdülillâhi ve lâ ilâhe illallâhü vallâhü ekber.',
    meaning:
        'Allah noksanlardan münezzehtir, hamd Allah’adır, Allah’tan başka ilah yoktur ve Allah en büyüktür.',
    virtue: 'Üzerine güneşin doğduğu her şeyden daha sevimli dört mübarek söz.',
    source: 'Müslim, Zikir, 32; Âdâb, 12',
    targetCount: 33,
    shortNotificationText:
        'Sübhânallâhi velhamdülillâhi ve lâ ilâhe illallâhü vallâhü ekber.',
  ),

  // 5. AKŞAM
  Dhikr(
    id: 'evening_seyyidul_istigfar',
    slot: DhikrTimeSlot.evening,
    title: 'Seyyidü’l-İstiğfâr (Akşam)',
    arabic:
        'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ',
    transliteration:
        "Allâhümme ente Rabbî lâ ilâhe illâ ente, halaktenî ve ene abdüke ve ene alâ ahdike ve va'dike me'steta'tü, eûzü bike min şerri mâ sana'tü, ebûü leke bi-ni'metike aleyye ve ebûü bi-zenbî, fağfirlî feinnehû lâ yağfiru'z-zünûbe illâ ente.",
    meaning:
        'Allah’ım! Sen benim Rabbimsin, Senden başka ilah yoktur. Beni Sen yarattın, ben Senin kulunum. Gücüm yettiğince Sana verdiğim söz ve vaad üzereyim. Yaptığım kötülüklerin şerrinden Sana sığınırım. Üzerimdeki nimetlerini itiraf eder, günahımı da ikrar ederim. Beni bağışla; zira günahları Senden başka bağışlayacak yoktur.',
    virtue:
        'İnanarak akşam okuyup sabah olmadan vefat eden kimse cennet ehlindendir.',
    source: 'Buhârî, Daavât, 2, 16',
    targetCount: 1,
  ),
  Dhikr(
    id: 'evening_korunma',
    slot: DhikrTimeSlot.evening,
    title: 'Korunma Zikri (Akşam)',
    arabic:
        'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ',
    transliteration:
        "Bismillâhillezî lâ yedurru mea'smihî şey'ün fi'l-ardı velâ fi's-semâi ve hüve's-Semîu'l-Alîm.",
    meaning:
        'İsmiyle birlikte yerde ve gökte hiçbir şeyin zarar veremeyeceği Allah’ın adıyla. O hakkıyla işiten ve bilendir.',
    virtue: 'Akşam üç defa okuyana sabaha kadar ansızın bir bela ve zarar dokunmaz.',
    source: 'Ebû Dâvûd, Edeb, 101; Tirmizî, Daavât, 13 (Sahih)',
    targetCount: 3,
  ),
  Dhikr(
    id: 'evening_tesbih_100',
    slot: DhikrTimeSlot.evening,
    title: 'Akşam Tesbihi (100)',
    arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
    transliteration: 'Sübhânallâhi ve bi-hamdihî.',
    meaning: 'Allah’ı hamdiyle tesbih eder, her türlü eksiklikten tenzih ederim.',
    virtue: 'Akşam yüz defa okuyanın günahları bağışlanır.',
    source: 'Müslim, Zikir, 29',
    targetCount: 100,
  ),

  // 6. UYUMADAN ÖNCE
  Dhikr(
    id: 'sleep_fatima_tesbihi',
    slot: DhikrTimeSlot.sleep,
    title: 'Hz. Fâtıma Tesbihi (33-33-34)',
    arabic: 'سُبْحَانَ اللَّهِ (٣٣) • الْحَمْدُ لِلَّهِ (٣٣) • اللَّهُ أَكْبَرُ (٣٤)',
    transliteration: '33 Sübhânallâh, 33 Elhamdülillâh, 34 Allâhü ekber.',
    meaning:
        'Allah noksanlardan münezzehtir (33), hamd Allah’adır (33), Allah en büyüktür (34).',
    virtue:
        'Efendimiz (s.a.v.), Hz. Fâtıma ve Hz. Ali’ye yatağa girdiklerinde bunu okumalarının bir hizmetçiden daha hayırlı olduğunu müjdelemiştir.',
    source: 'Buhârî, Fedâilü’l-ashâb, 9; Müslim, Zikir, 80',
    targetCount: 100,
  ),
  Dhikr(
    id: 'sleep_dua',
    slot: DhikrTimeSlot.sleep,
    title: 'Uyku Zikri',
    arabic: 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا',
    transliteration: 'Bismikellâhümme emûtü ve ahyâ.',
    meaning: 'Allah’ım! Senin adınla ölür (uyur) ve dirilirim (uyanırım).',
    virtue: 'Peygamber Efendimizin (s.a.v.) uyumadan önce okuduğu sünnet duası.',
    source: 'Buhârî, Daavât, 7',
    targetCount: 1,
  ),
];

List<Dhikr> get kIntervalReminderDhikrs => kDhikrCatalog
    .where((d) => d.shortNotificationText != null)
    .toList(growable: false);
