import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../design/tokens.dart';
import '../../models/user_type.dart';

/// ─────────────────────────────────────────────────────────────────────────
/// APP BAR (menu + title + bell badge + avatar)
/// ─────────────────────────────────────────────────────────────────────────
class HeaderMenuBar extends StatelessWidget implements PreferredSizeWidget {
  const HeaderMenuBar({
    super.key,
    required this.userType,
    required this.userData,
    required this.onMenuItemClick,
    required this.onLogout,
  });

  final UserType userType;
  final Map<String, dynamic>? userData;
  final void Function(String key) onMenuItemClick;
  final VoidCallback onLogout;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  // Notifications for patient users only
  List<Map<String, dynamic>> _notifications() {
    return [
      {'title': 'Appointment Reminder', 'message': 'Your checkup is tomorrow at 10:30 AM', 'time': '2 hours ago', 'unread': true, 'type': 'reminder'},
      {'title': 'Test Results Ready', 'message': 'Your blood test results are available', 'time': '1 day ago', 'unread': true, 'type': 'results'},
      {'title': 'Weight Goal Achieved', 'message': 'Congratulations on reaching your target!', 'time': '2 days ago', 'unread': false, 'type': 'achievement'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final unread = _notifications().where((n) => n['unread'] == true).length;

    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.background,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(LucideIcons.menu, color: AppColors.foreground),
        onPressed: () => openHeaderMenu(
          context,
          userType: userType,
          userData: userData,
          onMenuItemClick: onMenuItemClick,
          onLogout: onLogout,
        ),
      ),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'B',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'BHMCI',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.foreground,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        // Bell with unread badge
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: () => onMenuItemClick('notifications'),
              icon: const Icon(
                LucideIcons.bell,
                color: AppColors.foreground,
              ),
            ),
            if (unread > 0)
              Positioned(
                right: 6,
                top: 6,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: AppColors.destructive,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    unread.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 4),
        // Avatar (first letter)
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.primary,
            child: Text(
              (userData?['name'] as String?)?.characters.firstOrNull
                      ?.toUpperCase() ??
                  'U',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────
/// SLIDING LEFT PANEL (drawer-like) with backdrop + spring slide
/// Call this from the AppBar menu button
/// ─────────────────────────────────────────────────────────────────────────
Future<void> openHeaderMenu(
  BuildContext context, {
  required UserType userType,
  required Map<String, dynamic>? userData,
  required void Function(String key) onMenuItemClick,
  required VoidCallback onLogout,
}) {
  // Menu items for patient users only
  final List<_MenuItem> patientItems = [
    _MenuItem(Icons.person, 'My Profile', 'profile'),
    _MenuItem(Icons.event, 'Appointments', 'appointments'),
    _MenuItem(Icons.folder, 'Medical Records', 'records'),
    _MenuItem(Icons.phone, 'Emergency Contacts', 'emergency'),
    _MenuItem(Icons.settings, 'Settings', 'settings'),
  ];

  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Menu',
    transitionDuration: const Duration(milliseconds: 280),
    pageBuilder: (ctx, __, ___) {
      return Stack(
        children: [
          // Backdrop
          GestureDetector(
            onTap: () => Navigator.of(ctx).pop(),
            child: Container(color: Colors.black.withOpacity(0.5)),
          ),
          // Panel
          Align(
            alignment: Alignment.centerLeft,
            child: _SlideIn(
              child: Material(
                color: AppColors.card,
                borderRadius: BorderRadius.zero,
                child: SizedBox(
                  width: 320,
                  height: MediaQuery.of(ctx).size.height,
                  child: Column(
                    children: [
                      // Gradient header
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(16, 18, 8, 16),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.primary, AppColors.accent],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Menu',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => Navigator.of(ctx).pop(),
                                  icon: const Icon(
                                    Icons.close_rounded,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: Colors.white,
                                  child: Text(
                                    (userData?['name'] as String?)
                                            ?.characters
                                            .firstOrNull
                                            ?.toUpperCase() ??
                                        'U',
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        (userData?['name'] as String?) ??
                                            'User',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Patient ID: ${userData?['id'] ?? '—'}',
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Items
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.all(12),
                          itemCount: patientItems.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 6),
                          itemBuilder: (context, i) {
                            final it = patientItems[i];
                            return _MenuButton(
                              icon: it.icon,
                              label: it.label,
                              onTap: () {
                                Navigator.of(ctx).pop();
                                onMenuItemClick(it.key);
                              },
                            );
                          },
                        ),
                      ),

                      const Divider(height: 1, color: AppColors.border),

                      // Footer Sign Out
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.destructive,
                              side: const BorderSide(
                                color: AppColors.destructive,
                                width: 1,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              backgroundColor: AppColors.destructive
                                  .withOpacity(.06),
                            ),
                            onPressed: () {
                              Navigator.of(ctx).pop();
                              onLogout();
                            },
                            icon: const Icon(LucideIcons.logOut),
                            label: const Text(
                              'Sign Out',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    },
    transitionBuilder: (ctx, anim, _, child) {
      // Fade backdrop handled by Stack; slide handled inside _SlideIn
      return FadeTransition(opacity: anim, child: child);
    },
  );
}

class _MenuItem {
  const _MenuItem(this.icon, this.label, this.key);
  final IconData icon;
  final String label;
  final String key;
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.accent.withOpacity(.16),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(width: 12),
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Simple slide-in wrapper (springy)
class _SlideIn extends StatelessWidget {
  const _SlideIn({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: -1, end: 0),
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return Transform.translate(
          offset: Offset(value * 320, 0),
          child: child,
        );
      },
    );
  }
}
