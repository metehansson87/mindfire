class TargetWordQuestion {
  final String answer;
  final List<String> hints; // 3 ipucu — ilkinde doğruysa max puan
  final List<String> options; // 4 seçenek
  final String language;

  const TargetWordQuestion({
    required this.answer,
    required this.hints,
    required this.options,
    required this.language,
  });
}

final List<TargetWordQuestion> targetWordQuestions = [
  // DOĞA & COĞRAFYA (TR)
  const TargetWordQuestion(answer: 'Güneş', language: 'tr', hints: [
    'Güneş sistemimizin merkezindedir',
    'Işık ve ısı kaynağımızdır',
    'Sabah doğudan yükselir'
  ], options: [
    'Ay',
    'Jüpiter',
    'Güneş',
    'Merkür'
  ]),
  const TargetWordQuestion(answer: 'Amazon', language: 'tr', hints: [
    'Güney Amerika\'da bir nehirdir',
    'Dünyanın en uzun nehri olabilir',
    'Tropikal yağmur ormanlarından akar'
  ], options: [
    'Nil',
    'Amazon',
    'Mississippi',
    'Ganj'
  ]),
  const TargetWordQuestion(answer: 'Everest', language: 'tr', hints: [
    'Dünyanın en yüksek noktasıdır',
    'Himalayalar\'da yer alır',
    '8848 metre yüksekliğindedir'
  ], options: [
    'K2',
    'Kilimanjaro',
    'Everest',
    'Elbrus'
  ]),
  const TargetWordQuestion(answer: 'Nil', language: 'tr', hints: [
    'Afrika\'da bir nehirdir',
    'Mısır\'dan geçer',
    'Tarihte medeniyetlere ev sahipliği yapmıştır'
  ], options: [
    'Kongo',
    'Amazon',
    'Zambezi',
    'Nil'
  ]),
  const TargetWordQuestion(answer: 'Sahra', language: 'tr', hints: [
    'Afrika\'da bir çöldür',
    'Dünyanın en büyük sıcak çölüdür',
    'Kuzey Afrika\'yı kaplar'
  ], options: [
    'Gobi',
    'Kalahari',
    'Sahra',
    'Atacama'
  ]),
  const TargetWordQuestion(answer: 'Antarktika', language: 'tr', hints: [
    'En güney kıtadır',
    'Buz ve karla kaplıdır',
    'Penguenler burada yaşar'
  ], options: [
    'Arktika',
    'Gronland',
    'Antarktika',
    'Sibirya'
  ]),
  const TargetWordQuestion(answer: 'Amazon Ormanı', language: 'tr', hints: [
    'Dünyanın en büyük yağmur ormanıdır',
    'Güney Amerika\'dadır',
    'Dünyanın ciğerleri denir'
  ], options: [
    'Kongо Ormanı',
    'Taiga',
    'Amazon Ormanı',
    'Daintree'
  ]),
  const TargetWordQuestion(answer: 'Pasifik', language: 'tr', hints: [
    'En büyük okyanus',
    'Dünyanın yüzeyinin üçte birini kaplar',
    'Asya ve Amerika arasındadır'
  ], options: [
    'Atlantik',
    'Hint',
    'Pasifik',
    'Arktik'
  ]),
  const TargetWordQuestion(answer: 'Vesüv', language: 'tr', hints: [
    'İtalya\'da bir yanardağdır',
    'Pompeii\'yi yok etti',
    'Napoli yakınındadır'
  ], options: [
    'Etna',
    'Stromboli',
    'Vesüv',
    'Pinatubo'
  ]),
  const TargetWordQuestion(answer: 'Boğaziçi', language: 'tr', hints: [
    'İstanbul\'u ikiye böler',
    'Asya ile Avrupa\'yı ayırır',
    'Köprüler üzerinden geçilir'
  ], options: [
    'Çanakkale',
    'Hürmüz',
    'Boğaziçi',
    'Cebelitarık'
  ]),
  // BİLİM & TEKNOLOJİ (TR)
  const TargetWordQuestion(answer: 'Elmas', language: 'tr', hints: [
    'En sert doğal maddedir',
    'Karbondan oluşur',
    'Mücevher olarak kullanılır'
  ], options: [
    'Altın',
    'Gümüş',
    'Elmas',
    'Yakut'
  ]),
  const TargetWordQuestion(answer: 'DNA', language: 'tr', hints: [
    'Genetik bilgiyi taşır',
    'Çift sarmal yapısındadır',
    'Her canlıda bulunur'
  ], options: [
    'RNA',
    'Protein',
    'DNA',
    'Enzim'
  ]),
  const TargetWordQuestion(answer: 'Elektron', language: 'tr', hints: [
    'Negatif yüklü parçacıktır',
    'Atom çevresinde döner',
    'Elektriği iletir'
  ], options: [
    'Proton',
    'Nötron',
    'Elektron',
    'Kuark'
  ]),
  const TargetWordQuestion(answer: 'Antibiyotik', language: 'tr', hints: [
    'Bakteri öldürür',
    'İlk kez penisilin kullanıldı',
    'Virüslere etkisi yoktur'
  ], options: [
    'Aspirin',
    'Antibiyotik',
    'Aşı',
    'Vitamin'
  ]),
  const TargetWordQuestion(answer: 'Teleskop', language: 'tr', hints: [
    'Uzak cisimleri büyütür',
    'Galileo kullandı',
    'Gözlemevlerinde bulunur'
  ], options: [
    'Mikroskop',
    'Teleskop',
    'Periskop',
    'Dürbün'
  ]),
  const TargetWordQuestion(answer: 'Kuantum', language: 'tr', hints: [
    'Fiziğin bir dalıdır',
    'Atomaltı parçacıkları inceler',
    'Schrödinger kedisiyle ilgilidir'
  ], options: [
    'Termodinamik',
    'Relativite',
    'Kuantum',
    'Nükleer fizik'
  ]),
  const TargetWordQuestion(answer: 'Wi-Fi', language: 'tr', hints: [
    'Kablosuz internet bağlantısıdır',
    'Router ile çalışır',
    'IEEE 802.11 standardındadır'
  ], options: [
    'Bluetooth',
    'Wi-Fi',
    '5G',
    'Ethernet'
  ]),
  const TargetWordQuestion(answer: 'Yapay Zeka', language: 'tr', hints: [
    'Makinelerin öğrenmesidir',
    'Derin öğrenme kullanır',
    'GPT bunun bir ürünüdür'
  ], options: [
    'Robotik',
    'Yapay Zeka',
    'Otomasyon',
    'Algoritma'
  ]),
  // TARİH (TR)
  const TargetWordQuestion(
      answer: 'Fatih Sultan Mehmet',
      language: 'tr',
      hints: [
        'Osmanlı padişahıdır',
        '1453\'te İstanbul\'u fethetti',
        '21 yaşında Konstantinopolis\'i aldı'
      ],
      options: [
        'Yavuz Sultan Selim',
        'Süleyman Kanuni',
        'Fatih Sultan Mehmet',
        'Orhan Gazi'
      ]),
  const TargetWordQuestion(answer: 'Atatürk', language: 'tr', hints: [
    'Türkiye Cumhuriyeti\'nin kurucusudur',
    '1923\'te cumhuriyeti ilan etti',
    'Samsun\'dan başladı'
  ], options: [
    'İsmet İnönü',
    'Kazım Karabekir',
    'Atatürk',
    'Ali Fuat Cebesoy'
  ]),
  const TargetWordQuestion(answer: 'Rönesans', language: 'tr', hints: [
    '14-17. yüzyıllarda yaşandı',
    'Avrupa\'da sanat ve bilim canlandı',
    'İtalya\'dan başladı'
  ], options: [
    'Aydınlanma',
    'Rönesans',
    'Reform',
    'Barok'
  ]),
  const TargetWordQuestion(answer: 'Fransız Devrimi', language: 'tr', hints: [
    '1789\'da başladı',
    'Özgürlük eşitlik kardeşlik sloganıydı',
    'Bastille hapishanesi basıldı'
  ], options: [
    'Amerikan Devrimi',
    'Bolşevik Devrimi',
    'Fransız Devrimi',
    'İngiliz Devrimi'
  ]),
  const TargetWordQuestion(answer: 'İpek Yolu', language: 'tr', hints: [
    'Asya ile Avrupa\'yı bağladı',
    'İpek ticareti yapıldı',
    'Çin\'den başlıyordu'
  ], options: [
    'Baharat Yolu',
    'Amber Yolu',
    'İpek Yolu',
    'Altın Yol'
  ]),
  // SANAT & MÜZİK (TR)
  const TargetWordQuestion(answer: 'Mona Lisa', language: 'tr', hints: [
    'Bir tablo eseridir',
    'Leonardo da Vinci yaptı',
    'Louvre Müzesi\'ndedir'
  ], options: [
    'Son Akşam Yemeği',
    'Mona Lisa',
    'Yıldızlı Gece',
    'İz Bırakan Bakış'
  ]),
  const TargetWordQuestion(answer: 'Mozart', language: 'tr', hints: [
    'Avusturyalı besteciydi',
    '5 yaşında beste yaptı',
    '40. Senfoni ünlüdür'
  ], options: [
    'Beethoven',
    'Bach',
    'Mozart',
    'Chopin'
  ]),
  const TargetWordQuestion(answer: 'Picasso', language: 'tr', hints: [
    'İspanyol ressam',
    'Kübizmin öncüsüydü',
    'Guernica tablosunu yaptı'
  ], options: [
    'Dali',
    'Picasso',
    'Miro',
    'Goya'
  ]),
  const TargetWordQuestion(answer: 'Beatles', language: 'tr', hints: [
    'İngiliz rock grubu',
    'John Lennon üyeydi',
    'Liverpool\'dan çıktılar'
  ], options: [
    'Rolling Stones',
    'Queen',
    'Beatles',
    'Pink Floyd'
  ]),
  const TargetWordQuestion(answer: 'Bale', language: 'tr', hints: [
    'Klasik dans türüdür',
    'Parmak ucunda dans edilir',
    'Kuğu Gölü eseriyle ünlüdür'
  ], options: [
    'Tango',
    'Vals',
    'Bale',
    'Flamenko'
  ]),
  // SPOR (TR)
  const TargetWordQuestion(answer: 'Olimpiyat', language: 'tr', hints: [
    '4 yılda bir düzenlenir',
    'İlk kez Yunanistan\'da başladı',
    'Beş halka sembolü var'
  ], options: [
    'Dünya Kupası',
    'Olimpiyat',
    'Avrupa Şampiyonası',
    'Commonwealth'
  ]),
  const TargetWordQuestion(answer: 'Maradona', language: 'tr', hints: [
    'Arjantinli futbolcuydu',
    'Tanrının Eli golü ünlüdür',
    'Napoli\'de oynadı'
  ], options: [
    'Pelé',
    'Cruyff',
    'Maradona',
    'Platini'
  ]),
  const TargetWordQuestion(answer: 'Wimbledon', language: 'tr', hints: [
    'Tenis turnuvasıdır',
    'Londra\'da düzenlenir',
    'Çim kortta oynanır'
  ], options: [
    'Roland Garros',
    'US Open',
    'Wimbledon',
    'Australian Open'
  ]),
  const TargetWordQuestion(answer: 'NBA', language: 'tr', hints: [
    'Amerikan basketbol ligidir',
    '23 numaralı formayla Jordan oynadı',
    'Playoff sistemi vardır'
  ], options: [
    'NFL',
    'MLB',
    'NBA',
    'NHL'
  ]),
  const TargetWordQuestion(answer: 'Usain Bolt', language: 'tr', hints: [
    'Jamaikalı atletizm sporcusu',
    '100 metrede dünya rekoru vardır',
    'Şimşek lakabıyla bilinir'
  ], options: [
    'Carl Lewis',
    'Michael Johnson',
    'Usain Bolt',
    'Maurice Greene'
  ]),
  // HAYVANLAR (TR)
  const TargetWordQuestion(answer: 'Kanguru', language: 'tr', hints: [
    'Avustralya\'ya özgüdür',
    'Kesesinde yavru taşır',
    'Sıçrayarak hareket eder'
  ], options: [
    'Koala',
    'Vombat',
    'Kanguru',
    'Platipus'
  ]),
  const TargetWordQuestion(answer: 'Karınca', language: 'tr', hints: [
    'Çok küçük bir böcektir',
    'Koloni halinde yaşar',
    'Kendi ağırlığının 50 katını taşıyabilir'
  ], options: [
    'Arı',
    'Termit',
    'Karınca',
    'Çekirge'
  ]),
  const TargetWordQuestion(answer: 'Baykuş', language: 'tr', hints: [
    'Gece aktif bir kuştur',
    'Kafasını 270 derece döndürebilir',
    'Bilgeliğin sembolüdür'
  ], options: [
    'Kartal',
    'Şahin',
    'Baykuş',
    'Papağan'
  ]),
  const TargetWordQuestion(answer: 'Yunus', language: 'tr', hints: [
    'Zeki bir deniz memelisidir',
    'Ekolokasyon kullanır',
    'Gruplar halinde yüzer'
  ], options: [
    'Balina',
    'Köpek balığı',
    'Yunus',
    'Fok'
  ]),
  const TargetWordQuestion(answer: 'Kameleon', language: 'tr', hints: [
    'Renk değiştirir',
    'Sürüngendir',
    'Gözleri bağımsız hareket eder'
  ], options: [
    'Kertenkele',
    'İguana',
    'Kameleon',
    'Bukalemun'
  ]),
  // YİYECEK & MUTFAK (TR)
  const TargetWordQuestion(answer: 'Trüf', language: 'tr', hints: [
    'Çok pahalı bir mantardır',
    'Toprak altında büyür',
    'Domuzlar bulmak için kullanılır'
  ], options: [
    'Şitake',
    'Porcini',
    'Trüf',
    'Beyaz Mantar'
  ]),
  const TargetWordQuestion(answer: 'Saffron', language: 'tr', hints: [
    'Dünyanın en pahalı baharatıdır',
    'Sarı renk verir',
    'Çiğdemden elde edilir'
  ], options: [
    'Vanilya',
    'Karanfil',
    'Saffron',
    'Tarçın'
  ]),
  const TargetWordQuestion(answer: 'Wasabi', language: 'tr', hints: [
    'Japon mutfağına ait',
    'Sushi ile servis edilir',
    'Yoğun acı verir'
  ], options: [
    'Zencefil',
    'Hardal',
    'Wasabi',
    'Turp'
  ]),
  // ENGLISH QUESTIONS (50 questions)
  const TargetWordQuestion(
      answer: 'Einstein',
      language: 'en',
      hints: ['German-born physicist', 'Theory of relativity', 'E=mc²'],
      options: ['Newton', 'Darwin', 'Einstein', 'Tesla']),
  const TargetWordQuestion(answer: 'Pyramid', language: 'en', hints: [
    'Built in ancient Egypt',
    'Pharaohs were buried here',
    'Made of massive stone blocks'
  ], options: [
    'Sphinx',
    'Obelisk',
    'Pyramid',
    'Ziggurat'
  ]),
  const TargetWordQuestion(answer: 'Shakespeare', language: 'en', hints: [
    'English playwright',
    'Wrote Hamlet and Macbeth',
    'Lived in the 16th century'
  ], options: [
    'Dickens',
    'Chaucer',
    'Shakespeare',
    'Milton'
  ]),
  const TargetWordQuestion(answer: 'Bluetooth', language: 'en', hints: [
    'Wireless technology',
    'Short-range communication',
    'Named after a Viking king'
  ], options: [
    'Wi-Fi',
    'Infrared',
    'Bluetooth',
    'NFC'
  ]),
  const TargetWordQuestion(
      answer: 'Photosynthesis',
      language: 'en',
      hints: ['Plants use sunlight', 'Produces oxygen', 'Uses chlorophyll'],
      options: ['Respiration', 'Osmosis', 'Photosynthesis', 'Fermentation']),
  const TargetWordQuestion(answer: 'Jupiter', language: 'en', hints: [
    'Largest planet in solar system',
    'Has the Great Red Spot',
    'Has 95 known moons'
  ], options: [
    'Saturn',
    'Neptune',
    'Jupiter',
    'Uranus'
  ]),
  const TargetWordQuestion(answer: 'Marathon', language: 'en', hints: [
    'Long-distance running race',
    '42.195 kilometers',
    'Named after a Greek battle'
  ], options: [
    'Triathlon',
    'Decathlon',
    'Marathon',
    'Pentathlon'
  ]),
  const TargetWordQuestion(answer: 'Titanic', language: 'en', hints: [
    'Famous sunken ship',
    'Hit an iceberg in 1912',
    'Deemed unsinkable'
  ], options: [
    'Lusitania',
    'Bismarck',
    'Titanic',
    'Britannic'
  ]),
  const TargetWordQuestion(answer: 'Chocolate', language: 'en', hints: [
    'Made from cacao beans',
    'Switzerland is famous for it',
    'Comes in dark, milk and white'
  ], options: [
    'Vanilla',
    'Caramel',
    'Chocolate',
    'Toffee'
  ]),
  const TargetWordQuestion(answer: 'Gravity', language: 'en', hints: [
    'Force that pulls objects down',
    'Newton discovered it',
    'Keeps planets in orbit'
  ], options: [
    'Friction',
    'Magnetism',
    'Gravity',
    'Inertia'
  ]),
  const TargetWordQuestion(answer: 'Volcano', language: 'en', hints: [
    'Erupts lava and ash',
    'Found on tectonic boundaries',
    'Pompeii was destroyed by one'
  ], options: [
    'Earthquake',
    'Tsunami',
    'Volcano',
    'Hurricane'
  ]),
  const TargetWordQuestion(answer: 'Pyramid', language: 'en', hints: [
    'Three-dimensional shape',
    'Four triangular faces',
    'Egyptian structures'
  ], options: [
    'Prism',
    'Cube',
    'Pyramid',
    'Sphere'
  ]),
  const TargetWordQuestion(
      answer: 'Oxygen',
      language: 'en',
      hints: ['We need it to breathe', 'Symbol is O', 'Makes up 21% of air'],
      options: ['Hydrogen', 'Nitrogen', 'Oxygen', 'Carbon']),
  const TargetWordQuestion(answer: 'Amazon', language: 'en', hints: [
    'Largest rainforest on Earth',
    'In South America',
    'River flows through it'
  ], options: [
    'Congo',
    'Borneo',
    'Amazon',
    'Daintree'
  ]),
  const TargetWordQuestion(
      answer: 'Piano',
      language: 'en',
      hints: ['Musical instrument', 'Has 88 keys', 'Strings inside are struck'],
      options: ['Organ', 'Harpsichord', 'Piano', 'Synthesizer']),
  const TargetWordQuestion(answer: 'Leonardo', language: 'en', hints: [
    'Italian Renaissance artist',
    'Painted the Mona Lisa',
    'Also an inventor and scientist'
  ], options: [
    'Michelangelo',
    'Raphael',
    'Leonardo',
    'Donatello'
  ]),
  const TargetWordQuestion(answer: 'Sahara', language: 'en', hints: [
    'Largest hot desert',
    'Located in North Africa',
    'Temperatures can reach 50°C'
  ], options: [
    'Gobi',
    'Arabian',
    'Sahara',
    'Kalahari'
  ]),
  const TargetWordQuestion(
      answer: 'Eiffel Tower',
      language: 'en',
      hints: ['Paris landmark', 'Built in 1889', 'Made of iron lattice'],
      options: ['Big Ben', 'Colosseum', 'Eiffel Tower', 'Statue of Liberty']),
  const TargetWordQuestion(answer: 'Chromosome', language: 'en', hints: [
    'Carries genetic information',
    'Found in cell nucleus',
    'Humans have 46 of them'
  ], options: [
    'Gene',
    'DNA',
    'Chromosome',
    'Protein'
  ]),
  const TargetWordQuestion(answer: 'Tsunami', language: 'en', hints: [
    'Giant ocean wave',
    'Caused by earthquakes',
    'Japanese word meaning harbor wave'
  ], options: [
    'Hurricane',
    'Typhoon',
    'Tsunami',
    'Tornado'
  ]),
  // DUTCH QUESTIONS (25)
  const TargetWordQuestion(answer: 'Rembrandt', language: 'nl', hints: [
    'Nederlandse schilder',
    '17e eeuwse kunstenaar',
    'Nachtwacht is zijn bekendste werk'
  ], options: [
    'Vermeer',
    'Rubens',
    'Rembrandt',
    'Van Dyck'
  ]),
  const TargetWordQuestion(
      answer: 'Tulp',
      language: 'nl',
      hints: ['Nederlandse bloem', 'Komt originally uit Turkije', 'Bolgewas'],
      options: ['Roos', 'Zonnebloem', 'Tulp', 'Narcis']),
  const TargetWordQuestion(answer: 'Amsterdam', language: 'nl', hints: [
    'Hoofdstad van Nederland',
    'Veel grachten',
    'Anne Frank woonde hier'
  ], options: [
    'Rotterdam',
    'Utrecht',
    'Amsterdam',
    'Den Haag'
  ]),
  const TargetWordQuestion(answer: 'Klompen', language: 'nl', hints: [
    'Traditioneel schoeisel',
    'Gemaakt van hout',
    'Typisch Nederlands'
  ], options: [
    'Sandalen',
    'Laarzen',
    'Klompen',
    'Sneakers'
  ]),
  const TargetWordQuestion(answer: 'Windmolen', language: 'nl', hints: [
    'Typisch Nederlands bouwwerk',
    'Maalt graan of pompt water',
    'Staat bij Kinderdijk'
  ], options: [
    'Watertoren',
    'Vuurtoren',
    'Windmolen',
    'Silo'
  ]),
  // FRENCH QUESTIONS (25)
  const TargetWordQuestion(answer: 'Napoléon', language: 'fr', hints: [
    'Empereur français',
    'Né en Corse',
    'A conquis une grande partie de l\'Europe'
  ], options: [
    'Louis XIV',
    'Charlemagne',
    'Napoléon',
    'De Gaulle'
  ]),
  const TargetWordQuestion(answer: 'Croissant', language: 'fr', hints: [
    'Viennoiserie en forme de lune',
    'Beurré et feuilleté',
    'Petit-déjeuner français typique'
  ], options: [
    'Baguette',
    'Brioche',
    'Croissant',
    'Éclair'
  ]),
  const TargetWordQuestion(answer: 'Tour Eiffel', language: 'fr', hints: [
    'Monument parisien',
    'Construite en 1889',
    'Structure en fer forgé'
  ], options: [
    'Notre-Dame',
    'Arc de Triomphe',
    'Tour Eiffel',
    'Sacré-Cœur'
  ]),
  const TargetWordQuestion(answer: 'Champagne', language: 'fr', hints: [
    'Vin pétillant français',
    'Produit en Champagne',
    'Pour les célébrations'
  ], options: [
    'Bordeaux',
    'Bourgogne',
    'Champagne',
    'Beaujolais'
  ]),
  const TargetWordQuestion(answer: 'Baguette', language: 'fr', hints: [
    'Pain français long',
    'Croustillant à l\'extérieur',
    'Symbole de la France'
  ], options: [
    'Croissant',
    'Brioche',
    'Baguette',
    'Ficelle'
  ]),
  // GERMAN QUESTIONS (25)
  const TargetWordQuestion(answer: 'Bach', language: 'de', hints: [
    'Deutscher Komponist',
    'Barocke Musik',
    'Schrieb die Matthäuspassion'
  ], options: [
    'Beethoven',
    'Mozart',
    'Bach',
    'Brahms'
  ]),
  const TargetWordQuestion(answer: 'Oktoberfest', language: 'de', hints: [
    'Deutsches Bierfest',
    'Findet in München statt',
    'Im Oktober und September'
  ], options: [
    'Karneval',
    'Weihnachtsmarkt',
    'Oktoberfest',
    'Maifest'
  ]),
  const TargetWordQuestion(answer: 'Bratwurst', language: 'de', hints: [
    'Deutsches Grillgericht',
    'Aus Schweinefleisch',
    'Mit Senf gegessen'
  ], options: [
    'Schnitzel',
    'Bratwurst',
    'Leberkäse',
    'Currywurst'
  ]),
  const TargetWordQuestion(answer: 'Autobahn', language: 'de', hints: [
    'Deutsches Schnellstraßensystem',
    'Oft kein Tempolimit',
    'Weltberühmte Straße'
  ], options: [
    'Bundesstraße',
    'Autobahn',
    'Landstraße',
    'Stadtstraße'
  ]),
  const TargetWordQuestion(answer: 'Volkswagen', language: 'de', hints: [
    'Deutsche Automarke',
    'Wörtlich Volksauto',
    'Käfer ist das Modell'
  ], options: [
    'BMW',
    'Mercedes',
    'Volkswagen',
    'Audi'
  ]),
  // SPANISH QUESTIONS (25)
  const TargetWordQuestion(answer: 'Flamenco', language: 'es', hints: [
    'Baile español',
    'Originario de Andalucía',
    'Con guitarra y palmas'
  ], options: [
    'Tango',
    'Bolero',
    'Flamenco',
    'Sevillana'
  ]),
  const TargetWordQuestion(
      answer: 'Paella',
      language: 'es',
      hints: ['Plato español', 'Con arroz y azafrán', 'Originaria de Valencia'],
      options: ['Gazpacho', 'Tortilla', 'Paella', 'Cocido']),
  const TargetWordQuestion(answer: 'Gaudí', language: 'es', hints: [
    'Arquitecto español',
    'Diseñó la Sagrada Familia',
    'Estilo modernista'
  ], options: [
    'Miró',
    'Dalí',
    'Gaudí',
    'Picasso'
  ]),
  const TargetWordQuestion(answer: 'Cervantes', language: 'es', hints: [
    'Escritor español',
    'Escribió Don Quijote',
    'Siglo de Oro español'
  ], options: [
    'Lorca',
    'Quevedo',
    'Cervantes',
    'Calderón'
  ]),
  const TargetWordQuestion(answer: 'Siesta', language: 'es', hints: [
    'Descanso del mediodía',
    'Tradición española',
    'Pausa después del almuerzo'
  ], options: [
    'Fiesta',
    'Siesta',
    'Merienda',
    'Sobremesa'
  ]),
];
