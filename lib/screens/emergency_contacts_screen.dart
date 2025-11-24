import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart' as launcher; // add url_launcher in pubspec
import '../design/tokens.dart';

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key, required this.onBack});
  final VoidCallback onBack;

  // ===== Mock data (1:1 with your TS) =====
  List<Map<String, dynamic>> get emergencyContacts => [
        {
          "id": 1,
          "name": "BHMCI Emergency",
          "role": "24/7 Maternity Emergency",
          "phone": "+63 2 8123-4567",
          "address": "Bubukal Highway, Batangas",
          "priority": "primary",
          "available": "24/7",
          "description": "For immediate pregnancy-related emergencies",
        },
        {
          "id": 2,
          "name": "Dr. Maria Santos",
          "role": "Primary OB-GYN",
          "phone": "+63 917 123-4567",
          "address": "BHMCI, Room 201",
          "priority": "high",
          "available": "Mon-Fri 8AM-5PM",
          "description": "Your primary care physician",
        },
        {
          "id": 3,
          "name": "Emergency Ambulance",
          "role": "Medical Transport",
          "phone": "911",
          "address": "City-wide Service",
          "priority": "emergency",
          "available": "24/7",
          "description": "For medical transport emergencies",
        },
      ];

  List<Map<String, dynamic>> get personalContacts => [
        {
          "id": 1,
          "name": "Juan Dela Cruz",
          "relationship": "Spouse",
          "phone": "+63 917 987-6543",
          "priority": "primary",
        },
        {
          "id": 2,
          "name": "Maria Dela Cruz",
          "relationship": "Mother",
          "phone": "+63 917 876-5432",
          "priority": "secondary",
        },
        {
          "id": 3,
          "name": "Ana Rodriguez",
          "relationship": "Sister",
          "phone": "+63 917 765-4321",
          "priority": "secondary",
        },
      ];

  final List<_QuickAction> quickActions = const [
    _QuickAction(
      title: 'Call Emergency',
      subtitle: 'Immediate medical help',
      color: _QuickColor.red,
      action: _QuickType.emergency,
      icon: Icons.warning_amber_outlined,
    ),
    _QuickAction(
      title: 'Contact Doctor',
      subtitle: 'Reach your OB-GYN',
      color: _QuickColor.blue,
      action: _QuickType.doctor,
      icon: Icons.favorite_outline,
    ),
    _QuickAction(
      title: 'Call Spouse',
      subtitle: 'Notify family',
      color: _QuickColor.green,
      action: _QuickType.family,
      icon: Icons.phone_in_talk_outlined,
    ),
  ];

  // ===== Phone / SMS helpers =====
  Future<void> _call(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    await launcher.launchUrl(uri);
  }

  Future<void> _sms(String phone) async {
    final uri = Uri(scheme: 'sms', path: phone);
    await launcher.launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // light green gradient vibe (like your app)
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF0FDF4), Color(0xFFECFDF5), Color(0xFFE6FFFB)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              // ===== Header =====
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.accent, AppColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          _ghostHeaderBtn(
                            icon: Icons.arrow_back,
                            onTap: onBack,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: const [
                                Text(
                                  'Emergency Contacts',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Quick access to help',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          _roundedPillBtn(
                            onTap: () {},
                            label: 'Add',
                            icon: Icons.add,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // ===== Content =====
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---- Emergency Alert banner ----
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE4E6),
                        border: Border.all(color: const Color(0xFFFCA5A5)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Icon(Icons.warning_amber_rounded,
                              color: Color(0xFFDC2626), size: 20),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'In case of severe bleeding, severe abdominal pain, or loss of consciousness, call 911 immediately.',
                              style: TextStyle(
                                color: Color(0xFF991B1B),
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // ---- Quick Emergency Actions ----
                    Row(
                      children: const [
                        Icon(Icons.warning_amber_outlined,
                            color: Color(0xFFEF4444)),
                        SizedBox(width: 8),
                        Text(
                          'Quick Emergency Actions',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.foreground,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children: quickActions.map((qa) {
                        final style = qa.colorStyle;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ElevatedButton(
                            onPressed: () {
                              if (qa.action == _QuickType.emergency) {
                                _call('911');
                              } else if (qa.action == _QuickType.doctor) {
                                _call('+63 917 123-4567');
                              } else {
                                _call('+63 917 987-6543');
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: style.bg,
                              foregroundColor: Colors.white,
                              minimumSize: const Size.fromHeight(60),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 6,
                            ),
                            child: Row(
                              children: [
                                Icon(qa.icon, size: 28),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(qa.title,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w700)),
                                      Text(
                                        qa.subtitle,
                                        style: const TextStyle(
                                            color: Colors.white70),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.chevron_right,
                                    color: Colors.white70),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),

                    // ---- Medical Emergency Contacts ----
                    Row(
                      children: const [
                        Icon(Icons.favorite_border, color: AppColors.primary),
                        SizedBox(width: 8),
                        Text(
                          'Medical Emergency Contacts',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.foreground,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children: emergencyContacts.map((c) {
                        final circleBg = _contactCircleBg(c['priority']);
                        final circleFg = _contactCircleFg(c['priority']);
                        final badge = _BadgeColors.forPriority(c['priority']);

                        return _Card(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              // header
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: circleBg,
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(Icons.phone, color: circleFg),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('${c["name"]}',
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.foreground,
                                            )),
                                        const SizedBox(height: 2),
                                        Text('${c["role"]}',
                                            style: const TextStyle(
                                                color:
                                                    AppColors.mutedForeground)),
                                      ],
                                    ),
                                  ),
                                  _Badge(
                                    text: '${c["priority"]}',
                                    bg: badge.bg,
                                    fg: badge.fg,
                                    border: badge.border,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              // details
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _iconLine(
                                    icon: Icons.phone_outlined,
                                    text: '${c["phone"]}',
                                    mono: true,
                                  ),
                                  const SizedBox(height: 6),
                                  _iconLine(
                                    icon: Icons.place_outlined,
                                    text: '${c["address"]}',
                                  ),
                                  const SizedBox(height: 6),
                                  _iconLine(
                                    icon: Icons.schedule_outlined,
                                    text: '${c["available"]}',
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '${c["description"]}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.mutedForeground,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () => _call('${c["phone"]}'),
                                      icon: const Icon(Icons.phone, size: 18),
                                      label: const Text('Call Now'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF16A34A),
                                        foregroundColor: Colors.white,
                                        minimumSize:
                                            const Size.fromHeight(44),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  OutlinedButton.icon(
                                    onPressed: () => _sms('${c["phone"]}'),
                                    icon: const Icon(Icons.sms_outlined, size: 18),
                                    label: const Text('SMS'),
                                    style: OutlinedButton.styleFrom(
                                      minimumSize: const Size(90, 44),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),

                    // ---- Personal Emergency Contacts ----
                    Row(
                      children: const [
                        Icon(Icons.phone_outlined, color: AppColors.primary),
                        SizedBox(width: 8),
                        Text(
                          'Personal Emergency Contacts',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.foreground,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children: personalContacts.map((c) {
                        return _Card(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(.10),
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: const Icon(Icons.favorite_border,
                                        color: AppColors.primary),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('${c["name"]}',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.foreground,
                                            )),
                                        const SizedBox(height: 2),
                                        Text('${c["relationship"]}',
                                            style: const TextStyle(
                                                color:
                                                    AppColors.mutedForeground)),
                                      ],
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text('${c["phone"]}',
                                          style: const TextStyle(
                                              fontFamily: 'monospace',
                                              fontSize: 12.5,
                                              color: AppColors.foreground)),
                                      const SizedBox(height: 6),
                                      _Badge(
                                        text: '${c["priority"]}',
                                        bg: Colors.transparent,
                                        fg: AppColors.foreground,
                                        border: AppColors.border,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: () =>
                                          _call('${c["phone"]}'),
                                      icon: const Icon(Icons.phone_outlined,
                                          size: 18),
                                      label: const Text('Call'),
                                      style: OutlinedButton.styleFrom(
                                        minimumSize:
                                            const Size.fromHeight(44),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: () =>
                                          _sms('${c["phone"]}'),
                                      icon: const Icon(Icons.sms_outlined,
                                          size: 18),
                                      label: const Text('Message'),
                                      style: OutlinedButton.styleFrom(
                                        minimumSize:
                                            const Size.fromHeight(44),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),

                    // ---- Emergency Guidelines ----
                    _Card(
                      color: const Color(0xFFEFF6FF),
                      borderColor: const Color(0xFFBFDBFE),
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          _TitleRow(
                            icon: Icons.warning_amber_outlined,
                            text: 'Emergency Guidelines',
                            iconColor: Color(0xFF1D4ED8),
                            textColor: Color(0xFF1D4ED8),
                          ),
                          SizedBox(height: 10),
                          _Bullet('• For severe bleeding: Call 911 immediately'),
                          _Bullet('• For severe abdominal pain: Contact your doctor or emergency'),
                          _Bullet('• For decreased fetal movement: Call your OB-GYN'),
                          _Bullet('• For signs of preterm labor: Seek immediate medical attention'),
                          _Bullet('• Always inform your emergency contact about your pregnancy status'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== Small UI helpers =====

  Widget _ghostHeaderBtn({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.2),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _roundedPillBtn({
    required VoidCallback onTap,
    required String label,
    required IconData icon,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.2),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white.withOpacity(.3), width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconLine({required IconData icon, required String text, bool mono = false}) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.mutedForeground),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13.5,
              color: AppColors.foreground,
              fontFamily: mono ? 'monospace' : null,
            ),
          ),
        ),
      ],
    );
  }

  Color _contactCircleBg(String? priority) {
    switch (priority) {
      case 'primary':
        return const Color(0xFFFFE4E6); // red-100
      case 'emergency':
        return const Color(0xFFFFEDD5); // orange-100
      default:
        return const Color(0xFFDBEAFE); // blue-100
    }
  }

  Color _contactCircleFg(String? priority) {
    switch (priority) {
      case 'primary':
        return const Color(0xFFDC2626); // red-600
      case 'emergency':
        return const Color(0xFFEA580C); // orange-600
      default:
        return const Color(0xFF2563EB); // blue-600
    }
  }
}

// ======================= Reusable bits =======================

class _Card extends StatelessWidget {
  const _Card({
    required this.child,
    this.padding,
    this.color,
    this.borderColor,
  });
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 7,
      margin: const EdgeInsets.only(bottom: 12),
      color: color ?? Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor ?? Colors.transparent),
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(0),
        child: child,
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.text,
    required this.bg,
    required this.fg,
    required this.border,
  });
  final String text;
  final Color bg;
  final Color fg;
  final Color border;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: fg,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _TitleRow extends StatelessWidget {
  const _TitleRow({
    required this.icon,
    required this.text,
    this.iconColor,
    this.textColor,
  });
  final IconData icon;
  final String text;
  final Color? iconColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor ?? AppColors.primary, size: 20),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: textColor ?? AppColors.foreground,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13.5,
          color: Color(0xFF1E3A8A),
        ),
      ),
    );
  }
}

// ======================= Quick actions model =======================

enum _QuickType { emergency, doctor, family }
enum _QuickColor { red, blue, green }

class _QuickAction {
  const _QuickAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.action,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final _QuickColor color;
  final _QuickType action;

  _QuickStyle get colorStyle {
    switch (color) {
      case _QuickColor.red:
        return const _QuickStyle(Color(0xFFEF4444), Color(0xFFDC2626));
      case _QuickColor.blue:
        return const _QuickStyle(Color(0xFF3B82F6), Color(0xFF2563EB));
      case _QuickColor.green:
        return const _QuickStyle(Color(0xFF22C55E), Color(0xFF16A34A));
    }
  }
}

class _QuickStyle {
  const _QuickStyle(this.bg, this.dark);
  final Color bg;
  final Color dark;
}

// ======================= Badge color map =======================

class _BadgeColors {
  const _BadgeColors(this.bg, this.fg, this.border);
  final Color bg;
  final Color fg;
  final Color border;

  static _BadgeColors forPriority(String? p) {
    switch (p) {
      case 'primary':
        return _BadgeColors(
          const Color(0xFFFFE4E6),
          const Color(0xFFDC2626),
          const Color(0xFFFCA5A5),
        );
      case 'emergency':
        return _BadgeColors(
          const Color(0xFFFFEDD5),
          const Color(0xFFEA580C),
          const Color(0xFFFCD34D),
        );
      case 'high':
        return _BadgeColors(
          const Color(0xFFDBEAFE),
          const Color(0xFF2563EB),
          const Color(0xFF93C5FD),
        );
      default:
        return _BadgeColors(
          Colors.transparent,
          AppColors.foreground,
          AppColors.border,
        );
    }
  }
}
