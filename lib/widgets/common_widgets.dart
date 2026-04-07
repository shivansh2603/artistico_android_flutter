import 'package:flutter/material.dart';
import 'package:artistico_android/utils/responsive_extension.dart';

/// Reusable FAB (Floating Action Button)
class FloatingAddButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const FloatingAddButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: context.getWidth(64),
        height: context.getHeight(64),
        decoration: BoxDecoration(
          color: const Color(0xFF8B1A3A),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF8B1A3A).withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Icon(Icons.add, color: Colors.white, size: context.getWidth(32)),
      ),
    );
  }
}

/// Reusable Screen Title
class ScreenTitle extends StatelessWidget {
  final String title;
  final IconData? rightIcon;
  final VoidCallback? onRightIconTap;

  const ScreenTitle({
    super.key,
    required this.title,
    this.rightIcon,
    this.onRightIconTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        context.getWidth(20),
        context.getHeight(12),
        context.getWidth(20),
        0,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: context.getFontSize(34),
              fontWeight: FontWeight.w800,
              color: const Color(0xFF1A0A0F),
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          if (rightIcon != null)
            GestureDetector(
              onTap: onRightIconTap,
              child: Container(
                width: context.getWidth(42),
                height: context.getHeight(42),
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
                child: Icon(
                  rightIcon,
                  color: const Color(0xFF1A0A0F),
                  size: context.getWidth(22),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Reusable Section Header
class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const SectionHeader({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.getWidth(20)),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: context.getFontSize(20),
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A0A0F),
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: context.getWidth(22),
              color: const Color(0xFF1A0A0F),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable Tab Filter with dividers
class TabFilter extends StatefulWidget {
  final List<({IconData icon, String label})> tabs;
  final ValueChanged<int>? onTabChanged;

  const TabFilter({super.key, required this.tabs, this.onTabChanged});

  @override
  State<TabFilter> createState() => _TabFilterState();
}

class _TabFilterState extends State<TabFilter> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.getWidth(20)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Left divider
          const Expanded(
            child: Divider(
              color: Color(0xFF1A0A0F),
              thickness: 1.5,
              endIndent: 16,
            ),
          ),
          ...List.generate(
            widget.tabs.length,
            (i) => Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.getWidth(i == 0 ? 0 : 20),
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() => _selectedTab = i);
                  widget.onTabChanged?.call(i);
                },
                child: Icon(
                  widget.tabs[i].icon,
                  size: context.getWidth(28),
                  color: _selectedTab == i
                      ? const Color(0xFF8B1A3A)
                      : const Color(0xFFBBA0AA),
                ),
              ),
            ),
          ),
          // Right divider
          const Expanded(
            child: Divider(
              color: Color(0xFF1A0A0F),
              thickness: 1.5,
              indent: 16,
            ),
          ),
        ],
      ),
    );
  }
}

/// Reusable Countdown Box
class CountdownBox extends StatelessWidget {
  final String value;
  final String label;

  const CountdownBox({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: context.getWidth(70),
          height: context.getHeight(70),
          decoration: BoxDecoration(
            color: const Color(0xFFDDDDDD),
            borderRadius: BorderRadius.circular(context.getWidth(16)),
          ),
          child: Center(
            child: Text(
              value,
              style: TextStyle(
                fontSize: context.getFontSize(32),
                fontWeight: FontWeight.w800,
                color: const Color(0xFF1A0A0F),
              ),
            ),
          ),
        ),
        SizedBox(height: context.getHeight(8)),
        Text(
          label,
          style: TextStyle(
            fontSize: context.getFontSize(13),
            fontWeight: FontWeight.w600,
            color: const Color(0xFF6B4C55),
          ),
        ),
      ],
    );
  }
}
