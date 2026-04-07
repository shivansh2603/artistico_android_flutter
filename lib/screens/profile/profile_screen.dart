import 'package:flutter/material.dart';
import 'package:artistico_android/widgets/common_widgets.dart';
import 'package:artistico_android/utils/responsive_extension.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9D6DC),

      // ✅ MAIN BODY
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ScreenTitle(title: 'Profile', rightIcon: Icons.more_horiz),

              const SizedBox(height: 24),

              // 🔵 Profile Image
              Center(
                child: Container(
                  width: context.getWidth(130),
                  height: context.getHeight(130),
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

              // 🔴 Name + Tag
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Prateek Rai',
                      style: TextStyle(
                        fontSize: context.getFontSize(22),
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF8B1A3A),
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
                        children: [
                          Icon(
                            Icons.arrow_outward,
                            size: context.getWidth(14),
                            color: const Color(0xFF8B1A3A),
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Dev',
                            style: TextStyle(
                              fontSize: context.getFontSize(13),
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF8B1A3A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 📊 Stats
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _StatItem(icon: Icons.people, label: 'Followers', count: 3),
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

              // 🧾 Bio
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.getWidth(20)),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    vertical: context.getHeight(18),
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(context.getWidth(16)),
                  ),
                  child: Center(
                    child: Text(
                      'Head of R&D.',
                      style: TextStyle(
                        fontSize: context.getFontSize(16),
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF8B1A3A),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 🧭 Tabs
              TabFilter(
                tabs: const [
                  (icon: Icons.grid_view, label: ''),
                  (icon: Icons.bookmark_border, label: ''),
                  (icon: Icons.push_pin_outlined, label: ''),
                  (icon: Icons.emoji_events_outlined, label: ''),
                ],
              ),

              const SizedBox(height: 20),

              // 🖼️ Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 9,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 2,
                    crossAxisSpacing: 2,
                  ),
                  itemBuilder: (_, i) => ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(color: const Color(0xFFDDDDDD)),
                  ),
                ),
              ),

              const SizedBox(height: 100), // 🔥 space for FAB
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 60),
        child: FloatingAddButton(onPressed: () {}),
      ),
    );
  }
}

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
