// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

import '../design/tokens.dart';
import '../models/user_type.dart';

// UI kit pieces
import '../widgets/ui/card.dart';
import '../widgets/ui/badge.dart';
import '../widgets/ui/button.dart';

// Tabs
import 'mom_screen.dart';
import 'discover_screen.dart';
import 'baby_screen.dart';
import 'notification_screen.dart'; // i-import mo muna


// Bottom navigation
import '../widgets/navigation/bottom_nav.dart';

// Header menu (the app bar)
import '../widgets/header/header_menu.dart';

// Floating chatbot
import '../widgets/assistants/floating_chatbot.dart';

// Login screen for logout
import 'login_screen.dart';

// Profile screen
import 'profile_screen.dart';
// Appointments screen
import 'appointments_screen.dart';
// Medical Records screen
import 'medical_records_screen.dart';
// Emergency Contacts screen
import 'emergency_contacts_screen.dart';
// Settings screen
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.userType, this.userData});

  final UserType userType;
  final Map<String, dynamic>? userData;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Track the active bottom-tab
  String _activeTab = 'home';

  @override
  Widget build(BuildContext context) {
    // Decide what to show based on the active tab.
    Widget content = const SizedBox.shrink(); // safe default

    switch (_activeTab) {
      case 'home':
        content = _PatientHome(userData: widget.userData);
        break;

      case 'mom':
        content = const MomScreen();
        break;

      case 'baby':
        content = const BabyScreen(); // ok kahit const, may const constructor ka
        break;

      case 'discover':
        content = const DiscoverScreen();
        break;

      default:
        content = _TabPlaceholder(
          title: _patientLabel(_activeTab),
          subtitle: 'Coming soon',
        );
        break;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: HeaderMenuBar(
  userType: UserType.patient,
  userData: widget.userData,
  onMenuItemClick: (key) {
    if (key == 'notifications') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => NotificationScreen(
            onBack: () => Navigator.pop(context),
            userType: 'patient', // or 'admin' if admin user
          ),
        ),
      );
    }
    // Handle other menu items
    else if (key == 'profile') {
      // Navigate to profile screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProfileScreen(
            userType: widget.userType == UserType.patient ? 'patient' : 'admin',
            userData: widget.userData ?? {},
            onBack: () => Navigator.pop(context),
          ),
        ),
      );
    }
    else if (key == 'appointments') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AppointmentsScreen(
            onBack: () => Navigator.pop(context),
            userType: widget.userType == UserType.patient ? 'patient' : 'admin',
          ),
        ),
      );
    }
    else if (key == 'records') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const MedicalRecordsScreen(),
        ),
      );
    }
    else if (key == 'emergency') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => EmergencyContactsScreen(
            onBack: () => Navigator.pop(context),
          ),
        ),
      );
    }
    else if (key == 'settings') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SettingsScreen(
            onBack: () => Navigator.pop(context),
            userType: widget.userType == UserType.patient ? 'patient' : 'admin',
          ),
        ),
      );
    }
    // ... etc
  },
  onLogout: () {
    // Navigate back to login screen and clear navigation stack
    Navigator.of(context).pushNamedAndRemoveUntil(
      LoginScreen.route,
      (route) => false,
    );
  },
),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(child: content),
            const FloatingChatbot(
              bottomInset: 20,
              rightInset: 16,
              draggable: false,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        activeTab: _activeTab,
        onTabChange: (tab) => setState(() => _activeTab = tab),
      ),
    );
  }

  // helpers to show friendly tab titles in the placeholder
  String _patientLabel(String id) {
    switch (id) {
      case 'baby':
        return 'Baby';
      case 'mom':
        return 'Mom';
      case 'discover':
        return 'Discover';
      default:
        return 'Home';
    }
  }
}

class _TabPlaceholder extends StatelessWidget {
  const _TabPlaceholder({required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              LucideIcons.sparkles,
              size: 36,
              color: AppColors.mutedForeground,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppColors.foreground,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: const TextStyle(color: AppColors.mutedForeground),
            ),
          ],
        ),
      ),
    );
  }
}

/// =========================== PATIENT HOME ===========================
class _PatientHome extends StatelessWidget {
  const _PatientHome({required this.userData});
  final Map<String, dynamic>? userData;

  @override
  Widget build(BuildContext context) {
    final firstName =
        (userData?['name'] as String?)?.split(' ').first ?? 'User';

    const currentWeek = 24;

    final stats = const [
      _PatientStat(
        label: 'Weeks Pregnant',
        value: '$currentWeek',
        color: AppColors.primary,
        icon: LucideIcons.calendar,
      ),
      _PatientStat(
        label: 'Days to Go',
        value: '112',
        color: AppColors.secondary,
        icon: LucideIcons.clock,
      ),
      _PatientStat(
        label: 'Baby Weight',
        value: '1.3 lbs',
        color: AppColors.accent,
        icon: LucideIcons.baby,
      ),
    ];

    final activities = const [
      _Activity(
        title: 'Weight Recorded',
        detail: '65.2 kg',
        time: '2 hours ago',
        emoji: '📊',
      ),
      _Activity(
        title: 'Vitamins Taken',
        detail: 'Prenatal vitamins',
        time: '8 hours ago',
        emoji: '💊',
      ),
      _Activity(
        title: 'Water Intake',
        detail: '1.2L today',
        time: '1 day ago',
        emoji: '💧',
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24 + 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good Morning, $firstName!',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.foreground,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'How are you feeling today?',
                    style: TextStyle(
                      color: AppColors.mutedForeground,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Next Appointment (gradient card)
          UiCard(
            child: UiCardContent(
              padding: EdgeInsets.zero,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(AppRadius.lg)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title + Week badge
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            'Next Appointment',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          UiBadge(
                            text: 'Week $currentWeek',
                            variant: UiBadgeVariant.secondary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: const [
                          Icon(
                            LucideIcons.calendar,
                            color: Colors.white70,
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'March 15, 2024',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: const [
                          Icon(
                            LucideIcons.clock,
                            color: Colors.white70,
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            '10:30 AM',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'with Dr. Maria Santos',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Regular Checkup',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 36,
                            child: UiButton(
                              variant: UiButtonVariant.secondary,
                              onPressed: () {},
                              child: const Text('View Details'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Quick stats (3 cards)
          Row(
            children: [
              for (final s in stats) ...[
                Expanded(child: _StatCard(stat: s)),
                if (s != stats.last) const SizedBox(width: 8),
              ],
            ],
          ),
          const SizedBox(height: 12),

          // Recent Activity
          UiCard(
            child: UiCardContent(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const UiCardTitle('Recent Activity'),
                  const SizedBox(height: 6),
                  for (final a in activities) ...[
                    _ActivityTile(a),
                    if (a != activities.last)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 6),
                        child: Divider(height: 1, color: AppColors.border),
                      ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PatientStat {
  const _PatientStat({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });
  final String label;
  final String value;
  final Color color;
  final IconData icon;
}

class _Activity {
  const _Activity({
    required this.title,
    required this.detail,
    required this.time,
    required this.emoji,
  });
  final String title;
  final String detail;
  final String time;
  final String emoji;
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.stat});
  final _PatientStat stat;

  @override
  Widget build(BuildContext context) {
    const double cardHeight = 124;
    const double labelHeight = 30;

    return UiCard(
      child: UiCardContent(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: SizedBox(
          height: cardHeight,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Icon bubble
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: stat.color,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(stat.icon, color: Colors.white, size: 20),
              ),
              const SizedBox(height: 8),
              // Value
              Text(
                stat.value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.foreground,
                ),
              ),
              const SizedBox(height: 4),
              // Label
              SizedBox(
                height: labelHeight,
                child: Center(
                  child: Text(
                    stat.label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.2,
                      color: AppColors.mutedForeground,
                    ),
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

class _ActivityTile extends StatelessWidget {
  const _ActivityTile(this.a);
  final _Activity a;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // icon bubble
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: AppColors.muted,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(a.emoji, style: const TextStyle(fontSize: 16)),
          ),
          const SizedBox(width: 10),
          // title + subtitle
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  a.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.foreground,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  a.detail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.mutedForeground,
                    height: 1.15,
                  ),
                ),
              ],
            ),
          ),
          // time
          Text(
            a.time,
            style: const TextStyle(
              fontSize: 12.5,
              color: AppColors.mutedForeground,
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}

