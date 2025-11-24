// lib/widgets/navigation/bottom_nav.dart
import 'package:flutter/material.dart';

import '../../design/tokens.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({
    super.key,
    required this.activeTab,
    required this.onTabChange,
  });

  final String activeTab;
  final ValueChanged<String> onTabChange;

  @override
  Widget build(BuildContext context) {
    final items = _patientNavItems;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: items.map((it) {
          final isActive = activeTab == it.id;
          return _NavButton(
            id: it.id,
            label: it.label,
            icon: it.icon,
            isActive: isActive,
            onTap: () => onTabChange(it.id),
          );
        }).toList(),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({required this.id, required this.label, required this.icon});
  final String id;
  final String label;
  final IconData icon;
}

// NOTE: not const (ok lang), para flexible
final List<_NavItem> _patientNavItems = [
  _NavItem(id: 'home', label: 'Home', icon: Icons.home_rounded),
  _NavItem(id: 'baby', label: 'Baby', icon: Icons.child_friendly_rounded),
  _NavItem(id: 'mom', label: 'Mom', icon: Icons.favorite_rounded),
  _NavItem(id: 'discover', label: 'Discover', icon: Icons.explore_rounded),
];

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.id,
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  final String id;
  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary.withOpacity(0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isActive ? AppColors.primary : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22,
              color: isActive ? AppColors.primary : AppColors.mutedForeground,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive ? AppColors.primary : AppColors.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }
}