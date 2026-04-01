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
      home: const ExploreScreen(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  int _selected = 0;

  static const _navItems = [
    (icon: Icons.explore, label: 'Exploler'),
    (icon: Icons.people, label: 'Connect'),
    (icon: Icons.emoji_events, label: 'Challenges'),
    (icon: Icons.person, label: 'Profile'),
  ];

  static const double _barH = 64;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9D6DC),
      body: Stack(
        children: [
          // ── Scrollable content ──────────────────────────────────────────
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  _sectionTitle('Explore', fontSize: 34, bold: true),
                  const SizedBox(height: 20),

                  // My Followings
                  _sectionHeader('My Followings'),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 380,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.only(left: 20),
                      physics: const BouncingScrollPhysics(),
                      children: [
                        _FollowingCard(
                          username: 'Artistica',
                          timeAgo: '5mo ago',
                          isCrown: true,
                          color: const Color(0xFFE8E8E8),
                        ),
                        const SizedBox(width: 12),
                        _FollowingCard(
                          username: 'NatureLens',
                          timeAgo: '2mo ago',
                          isCrown: false,
                          color: const Color(0xFFDDE8E0),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Still Life
                  _sectionHeader('Still Life'),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: _blankCard(220, const Color(0xFFCFE8D8)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _blankCard(220, const Color(0xFFCFD8DC)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Bottom bar ──────────────────────────────────────────────────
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        _navItems.length,
                        (i) => _NavTab(
                          icon: _navItems[i].icon,
                          label: _navItems[i].label,
                          isActive: _selected == i,
                          onTap: () => setState(() => _selected = i),
                        ),
                      ),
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
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(
    String text, {
    double fontSize = 20,
    bool bold = false,
  }) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: bold ? FontWeight.w800 : FontWeight.w700,
        color: const Color(0xFF1A0A0F),
        letterSpacing: bold ? -0.5 : 0,
      ),
    ),
  );

  Widget _sectionHeader(String text) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Row(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A0A0F),
          ),
        ),
        const Icon(Icons.chevron_right, size: 22, color: Color(0xFF1A0A0F)),
      ],
    ),
  );

  Widget _blankCard(double height, Color color) => ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: Container(height: height, color: color),
  );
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

// ─── Following Card ───────────────────────────────────────────────────────────

class _FollowingCard extends StatelessWidget {
  final String username, timeAgo;
  final bool isCrown;
  final Color color;

  const _FollowingCard({
    required this.username,
    required this.timeAgo,
    required this.isCrown,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width - 60,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(color: color),
                  Positioned(
                    bottom: 14,
                    right: 14,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.85),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.favorite_border,
                        color: Color(0xFF8B1A3A),
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFF8B1A3A),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.people, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 8),
              Text(
                username,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A0A0F),
                ),
              ),
              if (isCrown) ...[
                const SizedBox(width: 4),
                const Text('👑', style: TextStyle(fontSize: 14)),
              ],
              const Spacer(),
              Text(
                timeAgo,
                style: const TextStyle(fontSize: 13, color: Color(0xFF6B4C55)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Nav Tab ──────────────────────────────────────────────────────────────────

class _NavTab extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavTab({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavTab> createState() => _NavTabState();
}

class _NavTabState extends State<_NavTab> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );
  late final Animation<double> _scale = Tween(
    begin: 1.0,
    end: 1.2,
  ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
  late final Animation<double> _fill = Tween(
    begin: 0.0,
    end: 1.0,
  ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

  @override
  void initState() {
    super.initState();
    if (widget.isActive) _ctrl.value = 1.0;
  }

  @override
  void didUpdateWidget(covariant _NavTab old) {
    super.didUpdateWidget(old);
    widget.isActive ? _ctrl.forward(from: 0) : _ctrl.reverse();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Transform.scale(
                scale: _scale.value,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Color.lerp(
                      Colors.transparent,
                      const Color(0xFF8B1A3A),
                      _fill.value,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    widget.icon,
                    size: 20,
                    color: Color.lerp(
                      const Color(0xFF4A2030),
                      Colors.white,
                      _fill.value,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: widget.isActive
                      ? FontWeight.w700
                      : FontWeight.w400,
                  color: Color.lerp(
                    const Color(0xFF4A2030),
                    const Color(0xFF8B1A3A),
                    _fill.value,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
