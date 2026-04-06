import 'package:flutter/material.dart';
import 'package:artistico_android/widgets/common_widgets.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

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
                  const SizedBox(height: 24),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'Explore',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A0A0F),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SectionHeader(title: 'My Followings'),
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
                  SectionHeader(title: 'Still Life'),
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
        ],
      ),
    );
  }

  Widget _blankCard(double height, Color color) => ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: Container(height: height, color: color),
  );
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
