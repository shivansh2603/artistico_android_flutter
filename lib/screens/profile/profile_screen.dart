import 'dart:ui';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFF9D6DC)),
      home: const ProfileScreen(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedNav = 3; // Profile tab active
  int _selectedTab = 0; // Grid/Bookmark/Pin/Trophy

  static const _navItems = [
    (icon: Icons.explore, label: 'Exploler'),
    (icon: Icons.people, label: 'Connect'),
    (icon: Icons.emoji_events, label: 'Challenges'),
    (icon: Icons.person, label: 'Profile'),
  ];

  static const double _barH = 68;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9D6DC),
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Top bar ──────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: Row(
                      children: [
                        const Text(
                          'Profile',
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A0A0F),
                            letterSpacing: -0.5,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.7),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.more_horiz,
                            color: Color(0xFF1A0A0F),
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ── Avatar ───────────────────────────────────────────
                  Center(
                    child: Container(
                      width: 130,
                      height: 130,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFD0D0D0),
                        border: Border.all(color: Colors.white, width: 4),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Name + Dev badge ─────────────────────────────────
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Prateek Rai',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF8B1A3A),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: const Color(0xFF8B1A3A),
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                Icons.arrow_outward,
                                size: 14,
                                color: Color(0xFF8B1A3A),
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Dev',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF8B1A3A),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Stats ────────────────────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatItem(
                        icon: Icons.people,
                        label: 'Followers',
                        count: 3,
                      ),
                      _StatItem(
                        icon: Icons.person_add_alt,
                        label: 'Following',
                        count: 6,
                      ),
                      _StatItem(
                        icon: Icons.photo_library,
                        label: 'Posts',
                        count: 3,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ── Bio card ─────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.55),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Text(
                          'Head of R&D.',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF8B1A3A),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Content tabs ─────────────────────────────────────
                  _ContentTabs(
                    selected: _selectedTab,
                    onTap: (i) => setState(() => _selectedTab = i),
                  ),

                  const SizedBox(height: 16),

                  // ── Posts grid ───────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 3,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 2,
                            crossAxisSpacing: 2,
                          ),
                      itemBuilder: (_, i) => Container(
                        color: [
                          const Color(0xFFCBD5E0),
                          const Color(0xFF2D2D2D),
                          const Color(0xFFB0BEC5),
                        ][i],
                        child: i == 1
                            ? const Align(
                                alignment: Alignment.topRight,
                                child: Padding(
                                  padding: EdgeInsets.all(6),
                                  child: Icon(
                                    Icons.copy,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── FAB ──────────────────────────────────────────────────────
          Positioned(
            bottom: 110,
            right: 20,
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFF8B1A3A),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF8B1A3A).withOpacity(0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            ),
          ),

          // ── Bottom nav ───────────────────────────────────────────────
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Row(
              children: [
                Expanded(
                  child: _GlassBox(
                    height: _barH,
                    radius: 40,
                    child: _MorphingNavBar(
                      items: _navItems
                          .map((e) => (icon: e.icon, label: e.label))
                          .toList(),
                      selected: _selectedNav,
                      onTap: (i) => setState(() => _selectedNav = i),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                _GlassBox(
                  height: _barH,
                  width: _barH,
                  radius: 40,
                  child: const Icon(
                    Icons.search,
                    color: Color(0xFF1A0A0F),
                    size: 26,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Stat Item ────────────────────────────────────────────────────────────────

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;
  const _StatItem({
    required this.icon,
    required this.label,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: const Color(0xFF1A0A0F)),
            const SizedBox(width: 4),
            Text(
              '$count',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A0A0F),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF6B4C55)),
        ),
      ],
    );
  }
}

// ─── Content Tabs ─────────────────────────────────────────────────────────────

class _ContentTabs extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onTap;
  const _ContentTabs({required this.selected, required this.onTap});

  static const _icons = [
    Icons.grid_view,
    Icons.bookmark_border,
    Icons.push_pin_outlined,
    Icons.emoji_events_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // left divider
        const Expanded(
          child: Divider(
            color: Color(0xFFCCAAB5),
            thickness: 1,
            indent: 20,
            endIndent: 8,
          ),
        ),
        ...List.generate(
          _icons.length,
          (i) => GestureDetector(
            onTap: () => onTap(i),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Icon(
                _icons[i],
                size: 26,
                color: selected == i
                    ? const Color(0xFF1A0A0F)
                    : const Color(0xFFBBA0AA),
              ),
            ),
          ),
        ),
        // right divider
        const Expanded(
          child: Divider(
            color: Color(0xFFCCAAB5),
            thickness: 1,
            indent: 8,
            endIndent: 20,
          ),
        ),
      ],
    );
  }
}

// ─── Morphing Nav Bar ─────────────────────────────────────────────────────────

class _MorphingNavBar extends StatefulWidget {
  final List<({IconData icon, String label})> items;
  final int selected;
  final ValueChanged<int> onTap;
  const _MorphingNavBar({
    required this.items,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_MorphingNavBar> createState() => _MorphingNavBarState();
}

class _MorphingNavBarState extends State<_MorphingNavBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _pos;
  late Animation<double> _stretch;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _resetAnims(widget.selected.toDouble(), widget.selected.toDouble());
    _ctrl.value = 1.0;
  }

  void _resetAnims(double from, double to) {
    _pos = Tween(
      begin: from,
      end: to,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOutCubic));
    _stretch = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.35), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.35, end: 1.0), weight: 60),
    ]).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOutCubic));
  }

  @override
  void didUpdateWidget(covariant _MorphingNavBar old) {
    super.didUpdateWidget(old);
    if (widget.selected != old.selected) {
      _resetAnims(old.selected.toDouble(), widget.selected.toDouble());
      _ctrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final slotW = constraints.maxWidth / widget.items.length;
        return AnimatedBuilder(
          animation: _ctrl,
          builder: (_, __) {
            final pos = _pos.value;
            return Stack(
              children: [
                Positioned.fill(
                  child: Row(
                    children: List.generate(widget.items.length, (i) {
                      final t = (1.0 - (i - pos).abs()).clamp(0.0, 1.0);
                      return Expanded(
                        child: Center(
                          child: Container(
                            width:
                                slotW *
                                0.82 *
                                (i == pos.round() ? _stretch.value : 1.0),
                            height: 46,
                            decoration: BoxDecoration(
                              color: Color.lerp(
                                Colors.transparent,
                                const Color(0xFF8B1A3A),
                                t > 0.5 ? (t - 0.5) * 2 : 0,
                              ),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: t > 0.9
                                  ? [
                                      BoxShadow(
                                        color: const Color(
                                          0xFF8B1A3A,
                                        ).withOpacity(0.3),
                                        blurRadius: 10,
                                        offset: const Offset(0, 3),
                                      ),
                                    ]
                                  : [],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                Row(
                  children: List.generate(widget.items.length, (i) {
                    final dist = (i - pos).abs();
                    final active = dist < 0.5;
                    final labelT = ((0.5 - dist) * 2).clamp(0.0, 1.0);
                    final iconColor = Color.lerp(
                      const Color(0xFF1A0A0F),
                      Colors.white,
                      active ? labelT : 0.0,
                    )!;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => widget.onTap(i),
                        behavior: HitTestBehavior.opaque,
                        child: SizedBox(
                          height: 68,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                widget.items[i].icon,
                                size: 28,
                                color: iconColor,
                              ),
                              const SizedBox(height: 3),
                              Opacity(
                                opacity: labelT,
                                child: Text(
                                  widget.items[i].label,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

// ─── Glass Box ────────────────────────────────────────────────────────────────

class _GlassBox extends StatelessWidget {
  final double height;
  final double? width;
  final double radius;
  final Widget child;
  const _GlassBox({
    required this.height,
    this.width,
    required this.radius,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.35),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: Colors.white.withOpacity(0.5),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
