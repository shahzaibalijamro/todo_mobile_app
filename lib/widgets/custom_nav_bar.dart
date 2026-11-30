import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:ticked/constants/colors.dart';

/// A single nav bar item descriptor — no dependency on BottomNavigationBarItem.
class NavBarItemData {
  final IconData icon;
  final String label;

  const NavBarItemData({required this.icon, required this.label});
}

/// The four nav tabs.
const List<NavBarItemData> kNavItems = [
  NavBarItemData(icon: Icons.home_filled, label: 'Home'),
  NavBarItemData(icon: Icons.calendar_today_outlined, label: 'Calendar'),
  NavBarItemData(icon: PhosphorIconsBold.crosshair, label: 'Focus'),
  NavBarItemData(icon: Icons.person, label: 'Profile'),
];

/// Custom bottom nav bar that visually replicates the original design but is
/// fully self-contained (no BottomNavigationBar, no forced label workaround).
///
/// Designed to be used with [floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked]
/// so the FAB sits in the natural gap between the two pairs of items.
class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // padding: EdgeInsets.zero removes BottomAppBar's default Material 3
    // vertical padding, so the SizedBox height is the actual bar height.
    return BottomAppBar(
      color: AppColors.whiteCards,
      elevation: 8,
      notchMargin: 6,
      padding: EdgeInsets.zero,
      shape: const CircularNotchedRectangle(),
      child: SizedBox(
        height: 64,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left pair (Home, Calendar).
            _NavItem(
              data: kNavItems[0],
              isSelected: currentIndex == 0,
              onTap: () => _handleTap(0),
            ),
            _NavItem(
              data: kNavItems[1],
              isSelected: currentIndex == 1,
              onTap: () => _handleTap(1),
            ),

            // Centre gap — the FAB notch occupies this space.
            const SizedBox(width: 10),

            // Right pair (Focus, Profile).
            _NavItem(
              data: kNavItems[2],
              isSelected: currentIndex == 2,
              onTap: () => _handleTap(2),
            ),
            _NavItem(
              data: kNavItems[3],
              isSelected: currentIndex == 3,
              onTap: () => _handleTap(3),
            ),
          ],
        ),
      ),
    );
  }

  void _handleTap(int index) {
    HapticFeedback.selectionClick();
    onTap(index);
  }
}

/// A single tappable nav item: icon → label → pill indicator.
class _NavItem extends StatelessWidget {
  final NavBarItemData data;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primaryPurple : AppColors.mutedText;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 80,
        // No explicit height — fills the Row's height (64px from SizedBox above).
        // MainAxisAlignment.center vertically centers children inside that space.
        // No mainAxisSize: min, so the Column expands to fill and centers properly.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Icon(data.icon, color: color, size: 28),

            const SizedBox(height: 2),

            // Label
            Text(
              data.label,
              style: GoogleFonts.googleSansFlex(
                fontWeight: const FontWeight(600),
                fontSize: 11,
                color: color,
              ),
            ),

            const SizedBox(height: 3),

            // Pill indicator
            Container(
              width: 25,
              height: 4,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryPurple
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
