import 'dart:async';
import 'package:flutter/material.dart';
import '../design/tokens.dart'; // same tokens as Home

/// =================== MODELS / SEED ===================
class NotificationItem {
  final int id;
  final String title;
  final String message;
  final String time;
  final String type; // appointment, medical, reminder, alert, confirmation, reschedule, cancellation, registration
  final bool unread;
  final String priority; // low, medium, high
  final String? patientId;
  final String? patientName;
  final bool actionRequired;

  const NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    required this.unread,
    required this.priority,
    this.patientId,
    this.patientName,
    this.actionRequired = false,
  });

  NotificationItem copyWith({
    int? id,
    String? title,
    String? message,
    String? time,
    String? type,
    bool? unread,
    String? priority,
    String? patientId,
    String? patientName,
    bool? actionRequired,
  }) {
    return NotificationItem(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      time: time ?? this.time,
      type: type ?? this.type,
      unread: unread ?? this.unread,
      priority: priority ?? this.priority,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      actionRequired: actionRequired ?? this.actionRequired,
    );
  }
}

// ---- Seeds ----
const List<NotificationItem> _adminSeed = [
  NotificationItem(
    id: 1,
    title: "Appointment Confirmed",
    message:
        "Sarah Johnson confirmed her appointment for March 15, 2024 at 10:30 AM",
    time: "15 minutes ago",
    type: "confirmation",
    unread: true,
    priority: "medium",
    patientId: "P348291",
    patientName: "Sarah Johnson",
  ),
  NotificationItem(
    id: 2,
    title: "Reschedule Request",
    message:
        "Maria Santos requested to reschedule her March 14 appointment to March 20, 2024",
    time: "1 hour ago",
    type: "reschedule",
    unread: true,
    priority: "high",
    patientId: "P348290",
    patientName: "Maria Santos",
    actionRequired: true,
  ),
  NotificationItem(
    id: 3,
    title: "Appointment Cancelled",
    message:
        "Lisa Brown cancelled her appointment scheduled for March 16, 2024 at 2:00 PM",
    time: "2 hours ago",
    type: "cancellation",
    unread: true,
    priority: "medium",
    patientId: "P348289",
    patientName: "Lisa Brown",
  ),
  NotificationItem(
    id: 4,
    title: "New Patient Registration",
    message:
        "Jennifer Lee (P348295) completed registration and needs initial appointment scheduling",
    time: "3 hours ago",
    type: "registration",
    unread: false,
    priority: "medium",
    patientId: "P348295",
    patientName: "Jennifer Lee",
    actionRequired: true,
  ),
  NotificationItem(
    id: 5,
    title: "High-Risk Patient Alert",
    message:
        "Patient Anna Wilson (P348285) requires immediate medical attention - vitals concerning",
    time: "4 hours ago",
    type: "alert",
    unread: false,
    priority: "high",
    patientId: "P348285",
    patientName: "Anna Wilson",
    actionRequired: true,
  ),
  NotificationItem(
    id: 6,
    title: "SMS Reply Detected",
    message:
        "Patient P348287 replied 'CONFIRM' to appointment reminder for March 18",
    time: "5 hours ago",
    type: "confirmation",
    unread: false,
    priority: "low",
    patientId: "P348287",
    patientName: "Rachel Chen",
  ),
  NotificationItem(
    id: 7,
    title: "Appointment Reminder Sent",
    message:
        "24-hour reminder sent to 12 patients for tomorrow's appointments",
    time: "6 hours ago",
    type: "reminder",
    unread: false,
    priority: "low",
  ),
  NotificationItem(
    id: 8,
    title: "Patient Response: Reschedule",
    message:
        "Patient P348282 replied to SMS with 'RESCHEDULE' - requires follow-up",
    time: "1 day ago",
    type: "reschedule",
    unread: false,
    priority: "medium",
    patientId: "P348282",
    patientName: "Diana Moore",
    actionRequired: true,
  ),
];

const List<NotificationItem> _patientSeed = [
  NotificationItem(
    id: 1,
    title: "Appointment Reminder",
    message:
        "Your checkup with Dr. Maria Santos is tomorrow at 10:30 AM. Please arrive 15 minutes early.",
    time: "2 hours ago",
    type: "appointment",
    unread: true,
    priority: "high",
  ),
  NotificationItem(
    id: 2,
    title: "Test Results Available",
    message:
        "Your blood test results from March 10th are now available in your medical records.",
    time: "1 day ago",
    type: "medical",
    unread: true,
    priority: "medium",
  ),
  NotificationItem(
    id: 3,
    title: "Weekly Weight Goal",
    message:
        "Congratulations! You've successfully maintained your healthy weight gain this week.",
    time: "2 days ago",
    type: "reminder",
    unread: false,
    priority: "low",
  ),
];

/// =================== SCREEN ===================
class NotificationScreen extends StatefulWidget {
  final VoidCallback onBack;
  final String userType; // 'patient' | 'admin'

  const NotificationScreen({
    Key? key,
    required this.onBack,
    this.userType = 'patient',
  }) : super(key: key);

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late List<NotificationItem> notifications;

  @override
  void initState() {
    super.initState();
    notifications =
        widget.userType == 'admin' ? List.of(_adminSeed) : List.of(_patientSeed);
  }

  int get unreadCount => notifications.where((n) => n.unread).length;

  void markAsRead(int id) {
    setState(() {
      notifications = notifications
          .map((n) => n.id == id ? n.copyWith(unread: false) : n)
          .toList();
    });
  }

  void markAllAsRead() {
    setState(() {
      notifications = notifications.map((n) => n.copyWith(unread: false)).toList();
    });
  }

  void deleteNotification(int id) {
    setState(() {
      notifications = notifications.where((n) => n.id != id).toList();
    });
  }

  void handleAction(NotificationItem item, String action) {
    debugPrint('$action for ${item.title}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // transparent para makita ang gradient container sa likod
      backgroundColor: Colors.transparent,
      body: Container(
        // VERY LIGHT GREEN BACKGROUND (minty gradient like the screenshot)
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFEFFBF4), // light mint
              Color(0xFFE9F9F1), // even lighter
              Color(0xFFEAFBF8), // hint of teal
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ===== Bigger sticky header (centered title always) =====
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                child: SizedBox(
                  height: 72,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: _softButton(
                          onTap: widget.onBack,
                          icon: Icons.arrow_back,
                          label: 'Back',
                          textColor: Colors.white,
                          bg: Colors.white.withOpacity(.18),
                        ),
                      ),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              widget.userType == 'admin'
                                  ? 'Admin Notifications'
                                  : 'Notifications',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 20,
                                letterSpacing: .2,
                              ),
                            ),
                            if (unreadCount > 0)
                              Text(
                                '$unreadCount unread',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(.85),
                                  fontSize: 12.5,
                                ),
                              ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeIn,
                          child: unreadCount > 0
                              ? _softButton(
                                  key: const ValueKey('mark-all'),
                                  onTap: markAllAsRead,
                                  label: 'Mark all read',
                                  textColor: Colors.white,
                                  bg: Colors.white.withOpacity(.18),
                                )
                              : const SizedBox(width: 110, key: ValueKey('spacer')),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Content
              Expanded(
                child: notifications.isEmpty
                    ? _emptyView()
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                        itemCount: notifications.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final n = notifications[i];
                          return _NotificationCard(
                            item: n,
                            isAdmin: widget.userType == 'admin',
                            onMarkRead: () => markAsRead(n.id),
                            onDelete: () => deleteNotification(n.id),
                            onAction: (a) => handleAction(n, a),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _softButton({
    required VoidCallback onTap,
    IconData? icon,
    String? label,
    required Color textColor,
    Color? bg,
    Key? key,
  }) {
    return InkWell(
      key: key,
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: label != null ? 12 : 10,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18, color: textColor),
              if (label != null) const SizedBox(width: 6),
            ],
            if (label != null)
              Text(label, style: TextStyle(color: textColor, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _emptyView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.notifications_none, size: 64, color: AppColors.mutedForeground),
            SizedBox(height: 16),
            Text(
              'No notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.foreground,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "You're all caught up!",
              style: TextStyle(color: AppColors.mutedForeground),
            ),
          ],
        ),
      ),
    );
  }
}

/// =================== CARD ===================
class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    required this.isAdmin,
    required this.onMarkRead,
    required this.onDelete,
    required this.onAction,
  });

  final NotificationItem item;
  final bool isAdmin;
  final VoidCallback onMarkRead;
  final VoidCallback onDelete;
  final void Function(String action) onAction;

  Color get _ringColor => AppColors.primary.withOpacity(.18);
  Color get _cardBg => Colors.white.withOpacity(.92);

  @override
  Widget build(BuildContext context) {
    final ring = item.unread ? _ringColor : Colors.transparent;

    return Container(
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ring, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            offset: const Offset(0, 8),
            blurRadius: 22,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          children: [
            if (item.actionRequired)
              Positioned.fill(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: 4,
                    color: AppColors.accent,
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: _typeIcon(item.type),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title + badges + unread dot
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                  height: 1.2,
                                  color: AppColors.foreground,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Row(
                              children: [
                                _chip(
                                  item.priority,
                                  bg: _priorityBg(item.priority),
                                  fg: _priorityFg(item.priority),
                                ),
                                if (isAdmin) ...[
                                  const SizedBox(width: 6),
                                  _chip(
                                    item.type,
                                    bg: _typeBg(item.type),
                                    fg: _typeFg(item.type),
                                  ),
                                ],
                                if (item.unread) ...[
                                  const SizedBox(width: 6),
                                  const _UnreadDot(),
                                ],
                              ],
                            ),
                          ],
                        ),

                        // Patient id/name (admin only)
                        if (isAdmin && item.patientId != null) ...[
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _outlinedChip(item.patientId!),
                              const SizedBox(width: 8),
                              Text(
                                item.patientName ?? '',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.secondary,
                                ),
                              ),
                            ],
                          ),
                        ],

                        const SizedBox(height: 12),
                        Text(
                          item.message,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.45,
                            color: AppColors.mutedForeground,
                          ),
                        ),

                        if (item.actionRequired && isAdmin) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withOpacity(.1),
                              border: Border.all(
                                  color: AppColors.accent.withOpacity(.35)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '⚠️ Action Required',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppColors.accent.withOpacity(.95),
                              ),
                            ),
                          ),
                        ],

                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item.time,
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.mutedForeground,
                              ),
                            ),
                            Row(
                              children: [
                                if (isAdmin && item.actionRequired) ...[
                                  if (item.type == 'reschedule') ...[
                                    _actionBtn(
                                      label: 'Approve',
                                      onTap: () => onAction('approve'),
                                      bg: AppColors.primary.withOpacity(.08),
                                      fg: AppColors.primary.withOpacity(.95),
                                      border: AppColors.primary.withOpacity(.25),
                                    ),
                                    const SizedBox(width: 8),
                                    _actionBtn(
                                      label: 'Call',
                                      onTap: () => onAction('call'),
                                      icon: Icons.phone,
                                    ),
                                  ],
                                  if (item.type == 'registration')
                                    _actionBtn(
                                      label: 'Schedule Appointment',
                                      onTap: () => onAction('schedule'),
                                      bg: AppColors.secondary.withOpacity(.08),
                                      fg: AppColors.secondary.withOpacity(.95),
                                      border: AppColors.secondary.withOpacity(.25),
                                    ),
                                  if (item.type == 'alert')
                                    _actionBtn(
                                      label: 'Urgent Call',
                                      onTap: () => onAction('urgent_call'),
                                      icon: Icons.phone,
                                      bg: Colors.red.withOpacity(.06),
                                      fg: const Color(0xFF991B1B),
                                      border: Colors.red.withOpacity(.25),
                                    ),
                                  const SizedBox(width: 8),
                                ],

                                // READ with green flash
                                if (item.unread) ...[
                                  _FlashActionButton(
                                    label: 'Read',
                                    icon: Icons.check,
                                    onTriggered: onMarkRead,
                                  ),
                                  const SizedBox(width: 8),
                                ],

                                // DELETE with green flash then remove
                                _FlashActionButton(
                                  icon: Icons.close,
                                  onTriggered: onDelete,
                                  destructive: true,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---- Small UI helpers ----
  Widget _actionBtn({
    String? label,
    required VoidCallback onTap,
    IconData? icon,
    Color? bg,
    Color? fg,
    Color? border,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 28,
        padding: EdgeInsets.symmetric(horizontal: label != null ? 10 : 8),
        decoration: BoxDecoration(
          color: bg ?? Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: border ?? AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 12, color: fg ?? AppColors.mutedForeground),
              if (label != null) const SizedBox(width: 4),
            ],
            if (label != null)
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: fg ?? AppColors.mutedForeground,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String text, {required Color bg, required Color fg}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: fg,
          fontWeight: FontWeight.w800,
          fontSize: 10.5,
          letterSpacing: .2,
        ),
      ),
    );
  }

  Widget _outlinedChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 10.5, color: AppColors.foreground),
      ),
    );
  }

  // Icons & color maps aligned to tokens
  Widget _typeIcon(String type) {
    switch (type) {
      case 'appointment':
        return const Icon(Icons.calendar_today, color: AppColors.secondary, size: 20);
      case 'medical':
        return const Icon(Icons.description, color: AppColors.primary, size: 20);
      case 'reminder':
        return const Icon(Icons.notifications, color: AppColors.accent, size: 20);
      case 'alert':
        return const Icon(Icons.error_outline, color: Color(0xFFEF4444), size: 20);
      case 'confirmation':
        return const Icon(Icons.check_circle_outline, color: AppColors.primary, size: 20);
      case 'reschedule':
        return const Icon(Icons.access_time, color: AppColors.accent, size: 20);
      case 'cancellation':
        return const Icon(Icons.cancel_outlined, color: Color(0xFFEF4444), size: 20);
      case 'registration':
        return const Icon(Icons.person_add_alt_1_outlined, color: AppColors.secondary, size: 20);
      default:
        return const Icon(Icons.notifications, color: AppColors.primary, size: 20);
    }
  }

  Color _priorityBg(String p) {
    switch (p) {
      case 'high':
        return Colors.red.withOpacity(.12);
      case 'medium':
        return AppColors.accent.withOpacity(.12);
      case 'low':
        return AppColors.primary.withOpacity(.12);
      default:
        return AppColors.muted.withOpacity(.25);
    }
  }

  Color _priorityFg(String p) {
    switch (p) {
      case 'high':
        return const Color(0xFF991B1B);
      case 'medium':
        return AppColors.accent.withOpacity(.95);
      case 'low':
        return AppColors.primary.withOpacity(.95);
      default:
        return AppColors.foreground;
    }
  }

  Color _typeBg(String t) {
    switch (t) {
      case 'confirmation':
        return AppColors.primary.withOpacity(.12);
      case 'reschedule':
        return AppColors.accent.withOpacity(.12);
      case 'cancellation':
        return Colors.red.withOpacity(.12);
      case 'registration':
        return AppColors.secondary.withOpacity(.12);
      case 'alert':
        return Colors.red.withOpacity(.12);
      default:
        return AppColors.muted.withOpacity(.25);
    }
  }

  Color _typeFg(String t) {
    switch (t) {
      case 'confirmation':
        return AppColors.primary.withOpacity(.95);
      case 'reschedule':
        return AppColors.accent.withOpacity(.95);
      case 'cancellation':
        return const Color(0xFF991B1B);
      case 'registration':
        return AppColors.secondary.withOpacity(.95);
      case 'alert':
        return const Color(0xFF991B1B);
      default:
        return AppColors.foreground;
    }
  }
}

class _UnreadDot extends StatelessWidget {
  const _UnreadDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
      ),
    );
  }
}

/// =================== GREEN FLASH BUTTON ===================
class _FlashActionButton extends StatefulWidget {
  const _FlashActionButton({
    this.label,
    this.icon,
    required this.onTriggered,
    this.destructive = false,
  });

  final String? label;
  final IconData? icon;
  final VoidCallback onTriggered;
  final bool destructive;

  @override
  State<_FlashActionButton> createState() => _FlashActionButtonState();
}

class _FlashActionButtonState extends State<_FlashActionButton> {
  bool flashing = false;

  void _activate() {
    if (flashing) return;
    setState(() => flashing = true);
    Timer(const Duration(milliseconds: 180), () {
      widget.onTriggered();
      if (mounted) setState(() => flashing = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color bgOn = AppColors.primary.withOpacity(.10);
    final Color fgOn = AppColors.primary.withOpacity(.95);
    final Color brOn = AppColors.primary.withOpacity(.35);

    final Color bgOff = Colors.transparent;
    final Color fgOff = widget.destructive ? const Color(0xFFEF4444) : AppColors.mutedForeground;
    final Color brOff = AppColors.border;

    return InkWell(
      onTap: _activate,
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        height: 28,
        padding: EdgeInsets.symmetric(horizontal: widget.label != null ? 10 : 8),
        decoration: BoxDecoration(
          color: flashing ? bgOn : bgOff,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: flashing ? brOn : brOff),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.icon != null) ...[
              Icon(widget.icon, size: 12, color: flashing ? fgOn : fgOff),
              if (widget.label != null) const SizedBox(width: 4),
            ],
            if (widget.label != null)
              Text(
                widget.label!,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: flashing ? fgOn : fgOff,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
