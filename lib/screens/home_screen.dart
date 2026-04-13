import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;
  int _selectedGame = -1; // -1 = karışık mod

  final _games = [
    {
      'id': 'wordsnap',
      'name': 'WordSnap',
      'color': AppColors.purple,
      'bg': AppColors.bgCardPurple,
      'border': AppColors.borderPurple,
      'route': '/game/wordsnap'
    },
    {
      'id': 'targetword',
      'name': 'Target Word',
      'color': AppColors.pink,
      'bg': AppColors.bgCardPink,
      'border': AppColors.borderPink,
      'route': '/game/targetword'
    },
    {
      'id': 'cardflip',
      'name': 'Card Flip',
      'color': AppColors.green,
      'bg': AppColors.bgCardGreen,
      'border': AppColors.borderGreen,
      'route': '/game/cardflip'
    },
    {
      'id': 'anagram',
      'name': 'Anagram',
      'color': AppColors.amber,
      'bg': AppColors.bgCardAmber,
      'border': AppColors.borderAmber,
      'route': '/game/anagram'
    },
    {
      'id': 'numduel',
      'name': 'NumDuel',
      'color': AppColors.purpleLight,
      'bg': AppColors.bgCardPurple,
      'border': AppColors.borderPurple,
      'route': '/game/numduel'
    },
    {
      'id': 'colormemory',
      'name': 'ColorMemory',
      'color': AppColors.red,
      'bg': AppColors.bgCardRed,
      'border': AppColors.borderRed,
      'route': '/game/colormemory'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Stack(children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _topBar(),
              const SizedBox(height: 18),
              _playCard(),
              const SizedBox(height: 20),
              _sectionHeader('Oyun seç', null),
              const SizedBox(height: 10),
              _gameGrid(),
              const SizedBox(height: 20),
              _sectionHeader('Bugünkü istatistikler', null),
              const SizedBox(height: 10),
              _statsRow(),
              const SizedBox(height: 20),
              _sectionHeader('Haftalık sıralama', 'tümü'),
              const SizedBox(height: 10),
              _leaderboard(),
            ]),
          ),
          Positioned(bottom: 0, left: 0, right: 0, child: _bottomNav()),
        ]),
      ),
    );
  }

  Widget _topBar() {
    return Row(children: [
      Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.bgCardPurple,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.borderPurple, width: 1.5),
        ),
        child: Center(
            child: Text('M',
                style: GoogleFonts.inter(
                    color: AppColors.purpleLight,
                    fontSize: 14,
                    fontWeight: FontWeight.w500))),
      ),
      const SizedBox(width: 10),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Metehan',
            style: GoogleFonts.inter(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w500)),
        Text('Rank #142 · Silver II',
            style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 10)),
      ]),
      const Spacer(),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: AppColors.borderPurple, width: 0.5),
        ),
        child: Row(children: [
          const CircleAvatar(radius: 3, backgroundColor: AppColors.purple),
          const SizedBox(width: 5),
          Text('1,240 xp',
              style: GoogleFonts.inter(
                  color: AppColors.purpleLight,
                  fontSize: 11,
                  fontWeight: FontWeight.w500)),
        ]),
      ),
      const SizedBox(width: 8),
      Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
            color: AppColors.bgCard,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border, width: 0.5)),
        child: const Icon(Icons.notifications_none,
            color: AppColors.textMuted, size: 16),
      ),
    ]);
  }

  Widget _playCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderPurple, width: 0.5),
      ),
      child: Stack(children: [
        Positioned(
            right: -10,
            top: -10,
            child: Opacity(
                opacity: 0.06,
                child: CustomPaint(
                    size: const Size(120, 120), painter: _HexBgPainter()))),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('HIZLI OYNA',
              style: GoogleFonts.inter(
                  color: AppColors.purple, fontSize: 10, letterSpacing: 1)),
          const SizedBox(height: 6),
          Text('Savaşa hazır mısın?',
              style: GoogleFonts.inter(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text('Karışık mod — 6 oyun rastgele sırayla.',
              style: GoogleFonts.inter(
                  color: AppColors.textFaint, fontSize: 11, height: 1.5)),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(
                child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/matchmaking'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                    color: AppColors.purple,
                    borderRadius: BorderRadius.circular(10)),
                child: Center(
                    child: Text('1v1 Oyna',
                        style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500))),
              ),
            )),
            const SizedBox(width: 8),
            Expanded(
                child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/matchmaking'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.bgCardDark,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border, width: 0.5),
                ),
                child: Center(
                    child: Text('AI ile oyna',
                        style: GoogleFonts.inter(
                            color: AppColors.textMuted, fontSize: 12))),
              ),
            )),
          ]),
        ]),
      ]),
    );
  }

  Widget _sectionHeader(String title, String? action) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(title,
          style: GoogleFonts.inter(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3)),
      if (action != null)
        Text(action,
            style: GoogleFonts.inter(color: AppColors.purple, fontSize: 11)),
    ]);
  }

  Widget _gameGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 7,
        mainAxisSpacing: 7,
        childAspectRatio: 0.9,
      ),
      itemCount: _games.length,
      itemBuilder: (_, i) {
        final g = _games[i];
        final selected = _selectedGame == i;
        return GestureDetector(
          onTap: () => setState(() => _selectedGame = selected ? -1 : i),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            decoration: BoxDecoration(
              color: selected ? (g['bg'] as Color) : AppColors.bgCard,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: selected ? (g['border'] as Color) : AppColors.border,
                  width: selected ? 1 : 0.5),
            ),
            child:
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: (g['bg'] as Color),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: g['border'] as Color, width: 0.5),
                ),
                child: Icon(_gameIcon(g['id'] as String),
                    color: g['color'] as Color, size: 18),
              ),
              const SizedBox(height: 6),
              Text(g['name'] as String,
                  style: GoogleFonts.inter(
                      color: selected
                          ? AppColors.textSecondary
                          : AppColors.textMuted,
                      fontSize: 9),
                  textAlign: TextAlign.center),
            ]),
          ),
        );
      },
    );
  }

  IconData _gameIcon(String id) {
    switch (id) {
      case 'wordsnap':
        return Icons.edit_outlined;
      case 'targetword':
        return Icons.access_time;
      case 'cardflip':
        return Icons.grid_view;
      case 'anagram':
        return Icons.shuffle;
      case 'numduel':
        return Icons.attach_money;
      case 'colormemory':
        return Icons.palette_outlined;
      default:
        return Icons.games;
    }
  }

  Widget _statsRow() {
    return Row(children: [
      _statCard('12', 'Maç', AppColors.purple),
      const SizedBox(width: 7),
      _statCard('8', 'Galibiyet', AppColors.green),
      const SizedBox(width: 7),
      _statCard('67%', 'Oran', AppColors.amber),
    ]);
  }

  Widget _statCard(String num, String label, Color color) {
    return Expanded(
        child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: 0.5)),
      child: Column(children: [
        Text(num,
            style: GoogleFonts.inter(
                color: color, fontSize: 20, fontWeight: FontWeight.w500)),
        const SizedBox(height: 3),
        Text(label,
            style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 9)),
      ]),
    ));
  }

  Widget _leaderboard() {
    final rows = [
      {
        'rank': '1',
        'initials': 'AF',
        'name': 'Apex Flame',
        'xp': '2,840 xp',
        'isMe': false,
        'rankColor': AppColors.amber
      },
      {
        'rank': '2',
        'initials': 'BS',
        'name': 'BrainStorm',
        'xp': '2,210 xp',
        'isMe': false,
        'rankColor': AppColors.pink
      },
      {
        'rank': '3',
        'initials': 'QM',
        'name': 'QuickMind',
        'xp': '1,980 xp',
        'isMe': false,
        'rankColor': AppColors.textMuted
      },
      {
        'rank': '142',
        'initials': 'M',
        'name': 'Metehan',
        'xp': '1,240 xp',
        'isMe': true,
        'rankColor': AppColors.purple
      },
    ];
    return Container(
      decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border, width: 0.5)),
      child: Column(
          children: rows.asMap().entries.map((e) {
        final r = e.value;
        final isMe = r['isMe'] as bool;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isMe ? AppColors.bgCardPurple : Colors.transparent,
            border: e.key < rows.length - 1
                ? const Border(
                    bottom: BorderSide(color: AppColors.bgCardDark, width: 0.5))
                : null,
          ),
          child: Row(children: [
            SizedBox(
                width: 20,
                child: Text(r['rank'] as String,
                    style: GoogleFonts.inter(
                        color: r['rankColor'] as Color,
                        fontSize: 12,
                        fontWeight: FontWeight.w500))),
            const SizedBox(width: 10),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isMe ? AppColors.bgCardPurple : AppColors.bgCard,
                shape: BoxShape.circle,
                border: Border.all(color: r['rankColor'] as Color, width: 1),
              ),
              child: Center(
                  child: Text(r['initials'] as String,
                      style: GoogleFonts.inter(
                          color: r['rankColor'] as Color,
                          fontSize: 11,
                          fontWeight: FontWeight.w500))),
            ),
            const SizedBox(width: 10),
            Expanded(
                child: Row(children: [
              Text(r['name'] as String,
                  style: GoogleFonts.inter(
                      color: isMe
                          ? AppColors.purpleLight
                          : AppColors.textSecondary,
                      fontSize: 12)),
              if (isMe) ...[
                const SizedBox(width: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                      color: AppColors.bgCardPurple,
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(
                          color: AppColors.borderPurple, width: 0.5)),
                  child: Text('sen',
                      style: GoogleFonts.inter(
                          color: AppColors.purple, fontSize: 9)),
                ),
              ],
            ])),
            Text(r['xp'] as String,
                style: GoogleFonts.inter(
                    color: AppColors.textFaint, fontSize: 11)),
          ]),
        );
      }).toList()),
    );
  }

  Widget _bottomNav() {
    final items = [
      {'icon': Icons.home_outlined, 'label': 'Ana Menü'},
      {'icon': Icons.people_outline, 'label': 'Arkadaşlar'},
      {'icon': Icons.show_chart, 'label': 'Sıralama'},
      {'icon': Icons.person_outline, 'label': 'Profil'},
    ];
    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.bgCard, width: 0.5)),
      ),
      child: Row(
          children: items.asMap().entries.map((e) {
        final active = e.key == _navIndex;
        return Expanded(
            child: GestureDetector(
          onTap: () => setState(() => _navIndex = e.key),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(e.value['icon'] as IconData,
                color: active ? AppColors.purple : AppColors.textDim, size: 20),
            const SizedBox(height: 3),
            Text(e.value['label'] as String,
                style: GoogleFonts.inter(
                    color: active ? AppColors.purple : AppColors.textDim,
                    fontSize: 9)),
          ]),
        ));
      }).toList()),
    );
  }
}

class _HexBgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF7F77DD)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final path1 = Path();
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2;
    for (int i = 0; i < 6; i++) {
      final a = (i * 60 - 90) * 3.14159 / 180;
      final x = cx + r * _cos(a);
      final y = cy + r * _sin(a);
      i == 0 ? path1.moveTo(x, y) : path1.lineTo(x, y);
    }
    path1.close();
    canvas.drawPath(path1, paint);
  }

  double _cos(double a) => _sin(a + 3.14159 / 2);
  double _sin(double a) {
    double x = a % (2 * 3.14159);
    if (x < 0) x += 2 * 3.14159;
    return x < 3.14159
        ? (x < 3.14159 / 2
            ? x - x * x * x / 6
            : 1 - (3.14159 - x) * (3.14159 - x) / 2)
        : -(x < 3 * 3.14159 / 2
            ? (x - 3.14159) - (x - 3.14159) * (x - 3.14159) * (x - 3.14159) / 6
            : 1 - (2 * 3.14159 - x) * (2 * 3.14159 - x) / 2);
  }

  @override
  bool shouldRepaint(_) => false;
}
