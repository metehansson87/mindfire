# 🔥 Mindfire — think fast. win hard.

Flutter ile geliştirilmiş multiplayer mini oyun platformu.

## Kurulum

```bash
cd mindfire
flutter pub get
flutter run
```

## Proje Yapısı

```
lib/
├── main.dart                    # Uygulama giriş noktası
├── theme/
│   └── app_theme.dart           # Renkler ve tema
├── widgets/
│   ├── mf_button.dart           # Özel buton bileşeni
│   └── mf_game_header.dart      # Oyun başlığı bileşeni
├── screens/
│   ├── splash_screen.dart       # Açılış ekranı
│   ├── onboarding_screen.dart   # Tanıtım (3 sayfa)
│   ├── home_screen.dart         # Ana menü
│   ├── matchmaking_screen.dart  # Rakip arama
│   ├── result_screen.dart       # Sonuç ekranı
│   ├── auth/
│   │   ├── login_screen.dart
│   │   ├── register_screen.dart
│   │   └── forgot_password_screen.dart
│   └── games/
│       ├── wordsnap_screen.dart
│       ├── numduel_screen.dart
│       ├── anagram_screen.dart
│       ├── cardflip_screen.dart
│       ├── targetword_screen.dart
│       └── colormemory_screen.dart
└── data/
    ├── wordsnap_categories.dart  # 100+ kategori, 6 dil
    ├── numduel_questions.dart    # 100 soru
    ├── anagram_words.dart        # 500 kelime
    └── target_word_questions.dart # 500 soru

engine/
    ├── seen_queue.dart           # Tekrarsızlık motoru
    ├── color_memory_engine.dart  # Dinamik renk üretimi
    └── game_session_manager.dart # Oturum yöneticisi
```

## Renk Paleti

| Renk | Hex | Kullanım |
|------|-----|----------|
| Purple | #7F77DD | Ana renk, WordSnap |
| Pink | #D4537E | Rakip, Target Word |
| Green | #1D9E75 | Başarı, Card Flip |
| Amber | #EF9F27 | Uyarı, Anagram |
| Red | #E24B4A | Hata, ColorMemory |
| Background | #0F0F14 | Arka plan |

## Sonraki Adımlar (Cursor'da)

1. `flutter pub get` çalıştır
2. Firebase bağlantısı ekle (firebase_core, firebase_auth)
3. Google Sign-In entegrasyonu
4. Socket.IO multiplayer backend
5. Gerçek veri bağlantıları (SeenQueue ile)
