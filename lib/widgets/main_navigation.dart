import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:artistico_android/screens/explore/explore_screen.dart';
import 'package:artistico_android/screens/connect/connect_screen.dart';
import 'package:artistico_android/screens/challenges/challenges_screen.dart';
import 'package:artistico_android/screens/profile/profile_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selected = 0;

  static const _navItems = [
    (icon: Icons.explore, label: 'Explore'),
    (icon: Icons.people, label: 'Connect'),
    (icon: Icons.emoji_events, label: 'Challenges'),
    (icon: Icons.person, label: 'Profile'),
  ];

  static const double _barH = 64;

  final List<Widget> _screens = [
    const ExploreScreen(),
    const ConnectScreen(),
    const ChallengesScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9D6DC),
      body: Stack(
        children: [
          _screens[_selected],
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
        builder: (_, __) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: Color.lerp(
              Colors.transparent,
              const Color(0xFF8B1A3A).withOpacity(0.15), // 🔥 soft fill
              _fill.value,
            ),
            borderRadius: BorderRadius.circular(30), // 🔥 pill shape
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.scale(
                scale: _scale.value,
                child: Icon(
                  widget.icon,
                  size: 20,
                  color: Color.lerp(
                    const Color(0xFF4A2030),
                    const Color(0xFF8B1A3A),
                    _fill.value,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 11,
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
