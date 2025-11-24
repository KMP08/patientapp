import 'dart:ui';
import 'package:flutter/material.dart';
import '../design/tokens.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({
    super.key,
    required this.onBack,
    required this.userType,
  });

  final VoidCallback onBack;
  final String userType; // 'patient' | 'admin'

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen>
    with TickerProviderStateMixin {
  String selectedTab = 'upcoming'; // 'upcoming' | 'past'

  late final AnimationController _headerIn;
  late final AnimationController _listIn;
  late final Animation<double> _headerOpacity;
  late final Animation<Offset> _headerSlide;

  @override
  void initState() {
    super.initState();
    _headerIn = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();

    _listIn = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    )..forward();

    _headerOpacity = CurvedAnimation(parent: _headerIn, curve: Curves.easeOut);
    _headerSlide = Tween<Offset>(begin: const Offset(0, -.12), end: Offset.zero)
        .animate(CurvedAnimation(parent: _headerIn, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _headerIn.dispose();
    _listIn.dispose();
    super.dispose();
  }

  // ===== Mock data (mirrors your TS version) =====
  final List<_Appt> upcomingAppointments = const [
    _Appt(
      id: 1,
      date: '2024-01-20',
      time: '10:30 AM',
      doctor: 'Dr. Maria Santos',
      type: 'Regular Checkup',
      location: 'Room 201',
      status: 'confirmed',
      notes: 'Bring previous test results',
    ),
    _Appt(
      id: 2,
      date: '2024-01-27',
      time: '2:15 PM',
      doctor: 'Dr. Sarah Johnson',
      type: 'Ultrasound',
      location: 'Radiology Department',
      status: 'pending',
      notes: 'Drink water before appointment',
    ),
    _Appt(
      id: 3,
      date: '2024-02-03',
      time: '9:00 AM',
      doctor: 'Dr. Maria Santos',
      type: 'Follow-up',
      location: 'Room 201',
      status: 'confirmed',
      notes: '',
    ),
  ];

  final List<_Appt> pastAppointments = const [
    _Appt(
      id: 4,
      date: '2024-01-13',
      time: '11:00 AM',
      doctor: 'Dr. Maria Santos',
      type: 'Initial Consultation',
      location: 'Room 201',
      status: 'completed',
      notes: 'Blood work ordered',
    ),
    _Appt(
      id: 5,
      date: '2024-01-06',
      time: '3:30 PM',
      doctor: 'Dr. Sarah Johnson',
      type: 'Blood Test',
      location: 'Laboratory',
      status: 'completed',
      notes: 'Results available',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final upCount = upcomingAppointments.length;
    final pastCount = pastAppointments.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // ===== Header (gradient + blobs) =====
          FadeTransition(
            opacity: _headerOpacity,
            child: SlideTransition(
              position: _headerSlide,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.accent, AppColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              _roundIconBtn(
                                onTap: widget.onBack,
                                icon: Icons.arrow_back,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: const [
                                    Text(
                                      'My Appointments',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Manage your prenatal care',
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
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Book new appointment feature coming soon!'),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                },
                                label: 'Book',
                                icon: Icons.add,
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          // segmented control
                          _segmentedTabs(
                            selected: selectedTab,
                            onSelect: (v) => setState(() => selectedTab = v),
                            upcomingCount: upCount,
                            pastCount: pastCount,
                          ),
                        ],
                      ),
                ),
              ),
            ),
          ),

          // ===== Content =====
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              child: selectedTab == 'upcoming'
                  ? _UpcomingList(
                      key: const ValueKey('upcoming'),
                      items: upcomingAppointments,
                    )
                  : _PastList(
                      key: const ValueKey('past'),
                      items: pastAppointments,
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== Small UI helpers =====

  Widget _segmentedTabs({
    required String selected,
    required ValueChanged<String> onSelect,
    required int upcomingCount,
    required int pastCount,
  }) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.10),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          _pillTab(
            label: 'Upcoming ($upcomingCount)',
            active: selected == 'upcoming',
            onTap: () => onSelect('upcoming'),
          ),
          _pillTab(
            label: 'Past ($pastCount)',
            active: selected == 'past',
            onTap: () => onSelect('past'),
          ),
        ],
      ),
    );
  }

  Widget _pillTab({required String label, required bool active, required VoidCallback onTap}) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(.12),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: active ? AppColors.primary : Colors.white.withOpacity(.85),
            ),
          ),
        ),
      ),
    );
  }

  Widget _roundIconBtn({required VoidCallback onTap, required IconData icon}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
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
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(999),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.18),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===============================================================
// Upcoming List and Cards
// ===============================================================
class _UpcomingList extends StatelessWidget {
  const _UpcomingList({super.key, required this.items});
  final List<_Appt> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) => _UpcomingCard(a: items[i], index: i),
    );
  }
}

class _UpcomingCard extends StatelessWidget {
  const _UpcomingCard({required this.a, required this.index});
  final _Appt a;
  final int index;

  bool get isConfirmed => a.status == 'confirmed';

  @override
  Widget build(BuildContext context) {
    final topBar = isConfirmed
        ? const LinearGradient(colors: [AppColors.primary, AppColors.accent])
        : const LinearGradient(colors: [AppColors.secondary, AppColors.muted]);

    final iconBg = isConfirmed
        ? const LinearGradient(colors: [Color(0x1A22C55E), Color(0x1A06B6D4)]) // primary/10 → accent/10
        : const LinearGradient(colors: [Color(0x1A0EA5E9), Color(0x1A9CA3AF)]); // secondary/10 → muted/20

    final iconColor = isConfirmed ? AppColors.primary : AppColors.secondary;

    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 300 + index * 80),
      curve: Curves.easeOut,
      tween: Tween(begin: 0, end: 1),
      builder: (_, v, child) => Transform.translate(
        offset: Offset(0, (1 - v) * 16),
        child: Opacity(opacity: v, child: child),
      ),
      child: Card(
        elevation: 7,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            children: [
              // top colored bar
              Container(height: 4, decoration: BoxDecoration(gradient: topBar)),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // header + status badge
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: iconBg,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(.08),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Icon(Icons.calendar_month, color: iconColor, size: 26),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(a.type,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                    color: AppColors.foreground,
                                  )),
                              const SizedBox(height: 2),
                              Text('👩‍⚕️ ${a.doctor}',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: AppColors.mutedForeground,
                                  )),
                            ],
                          ),
                        ),
                        _badge(
                          isConfirmed ? 'Confirmed' : 'Pending',
                          fg: isConfirmed ? AppColors.primary : AppColors.secondary,
                          bg: (isConfirmed ? AppColors.primary : AppColors.secondary)
                              .withOpacity(.10),
                          border: (isConfirmed ? AppColors.primary : AppColors.secondary)
                              .withOpacity(.20),
                          icon: isConfirmed ? Icons.check_circle : Icons.error_outline,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // date + time cards
                    Row(
                      children: [
                        Expanded(
                          child: _miniInfo(
                            label: 'Date',
                            icon: Icons.calendar_today,
                            iconBg: AppColors.primary.withOpacity(.1),
                            iconColor: AppColors.primary,
                            value: _formatDate(a.date),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _miniInfo(
                            label: 'Time',
                            icon: Icons.schedule,
                            iconBg: AppColors.accent.withOpacity(.1),
                            iconColor: AppColors.accent,
                            value: a.time,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // location
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary.withOpacity(.05),
                            AppColors.accent.withOpacity(.05),
                          ],
                        ),
                        border: Border.all(color: AppColors.primary.withOpacity(.10)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.location_on, color: AppColors.primary, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              a.location,
                              style: const TextStyle(
                                color: AppColors.foreground,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (a.notes.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.secondary.withOpacity(.10),
                              AppColors.accent.withOpacity(.10),
                            ],
                          ),
                          border: Border.all(color: AppColors.secondary.withOpacity(.20)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: AppColors.secondary.withOpacity(.20),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              margin: const EdgeInsets.only(top: 2),
                              child: const Text('💡', style: TextStyle(fontSize: 12)),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    const TextSpan(
                                      text: 'Reminder: ',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.foreground,
                                      ),
                                    ),
                                    TextSpan(
                                      text: a.notes,
                                      style: const TextStyle(
                                        color: AppColors.foreground,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    // actions
                    Row(
                      children: [
                        Expanded(
                          child: _ghostBtn(
                            label: 'Reschedule',
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _ghostBtn(
                            label: 'Cancel',
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _filledBtn(
                            label: 'Details',
                            onTap: () {},
                          ),
                        ),
                      ],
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

  Widget _badge(
    String text, {
    required Color fg,
    required Color bg,
    required Color border,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: fg, size: 14),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: fg,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniInfo({
    required String label,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.muted.withOpacity(.30),
            AppColors.muted.withOpacity(.10),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: AppColors.border.withOpacity(.50)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: Icon(icon, color: iconColor, size: 14),
            ),
            const SizedBox(width: 6),
            Text(label,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.mutedForeground,
                )),
          ]),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.foreground,
              fontSize: 13.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _ghostBtn({required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.foreground,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _filledBtn({required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.accent],
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.12),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            'Details',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(String iso) {
    // Format to "Jan 20, 2024" without intl dependency
    DateTime dt;
    try {
      dt = DateTime.parse(iso);
    } catch (_) {
      return iso;
    }
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final m = months[dt.month - 1];
    return '$m ${dt.day}, ${dt.year}';
  }
}

// ===============================================================
// Past List and Cards
// ===============================================================
class _PastList extends StatelessWidget {
  const _PastList({super.key, required this.items});
  final List<_Appt> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) => _PastCard(a: items[i], index: i),
    );
  }
}

class _PastCard extends StatelessWidget {
  const _PastCard({required this.a, required this.index});
  final _Appt a;
  final int index;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 300 + index * 80),
      curve: Curves.easeOut,
      tween: Tween(begin: 0, end: 1),
      builder: (_, v, child) => Transform.translate(
        offset: Offset(0, (1 - v) * 16),
        child: Opacity(opacity: v, child: child),
      ),
      child: Card(
        elevation: 5,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            children: [
              Container(
                height: 4,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.muted, Color(0xFF9CA3AF)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Header
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.muted.withOpacity(.20),
                                AppColors.muted.withOpacity(.10),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(Icons.check_circle,
                              color: AppColors.mutedForeground, size: 26),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(a.type,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                    color: AppColors.foreground,
                                  )),
                              const SizedBox(height: 2),
                              Text('👩‍⚕️ ${a.doctor}',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: AppColors.mutedForeground,
                                  )),
                            ],
                          ),
                        ),
                        _badge(
                          'Completed',
                          fg: AppColors.mutedForeground,
                          bg: AppColors.muted.withOpacity(.50),
                          border: AppColors.muted,
                          icon: Icons.check_circle,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // date + time (simple row)
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_today,
                                  color: AppColors.mutedForeground, size: 16),
                              const SizedBox(width: 6),
                              Text(_formatDate(a.date),
                                  style: const TextStyle(
                                      color: AppColors.mutedForeground)),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const Icon(Icons.schedule,
                                  color: AppColors.mutedForeground, size: 16),
                              const SizedBox(width: 6),
                              Text(a.time,
                                  style: const TextStyle(
                                      color: AppColors.mutedForeground)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // actions
                    Row(
                      children: [
                        Expanded(
                          child: _ghostBtn(
                            label: 'Summary',
                            onTap: () {},
                            icon: Icons.description,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _filledBtn(
                            label: 'Report',
                            onTap: () {},
                            icon: Icons.description,
                          ),
                        ),
                      ],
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

  Widget _badge(
    String text, {
    required Color fg,
    required Color bg,
    required Color border,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: fg, size: 14),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: fg,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _ghostBtn({
    required String label,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: AppColors.foreground),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: const TextStyle(
                color: AppColors.foreground,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filledBtn({
    required String label,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.accent],
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.12),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: Colors.white),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String iso) {
    DateTime dt;
    try {
      dt = DateTime.parse(iso);
    } catch (_) {
      return iso;
    }
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final m = months[dt.month - 1];
    return '$m ${dt.day}';
  }
}

// ===============================================================
// Shared blobs + model
// ===============================================================
class _BlurBlob extends StatelessWidget {
  const _BlurBlob({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
        child: Container(width: size, height: size, color: color),
      ),
    );
  }
}

class _Appt {
  const _Appt({
    required this.id,
    required this.date,
    required this.time,
    required this.doctor,
    required this.type,
    required this.location,
    required this.status,
    required this.notes,
  });

  final int id;
  final String date;
  final String time;
  final String doctor;
  final String type;
  final String location;
  final String status; // confirmed | pending | completed
  final String notes;
}
