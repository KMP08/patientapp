import 'package:flutter/material.dart';
import '../design/tokens.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.onBack,
    required this.userType,
  });

  final VoidCallback onBack;
  final String userType; // 'patient' | 'admin'

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // ----- Profile -----
  final _nameCtrl = TextEditingController(text: 'Sarah Dela Cruz');
  final _emailCtrl = TextEditingController(text: 'sarah.delacruz@email.com');
  final _phoneCtrl = TextEditingController(text: '+63 917 123-4567');
  final _patientIdCtrl = TextEditingController(text: 'P089');

  // ----- Notifications toggles -----
  bool _apptReminders = true;
  bool _testResults = true;
  bool _healthTips = true;
  bool _emergencyAlerts = true;

  bool _push = true;
  bool _email = true;
  bool _sms = false;

  // ----- App preferences -----
  String _language = 'english';
  String _timezone = 'asia-manila';
  bool _darkMode = false;
  bool _soundFx = true;

  // ----- Privacy & Security -----
  bool _biometric = true;
  bool _autoLock = true;
  String _autoLockTimer = '5min';

  // ----- Admin -----
  bool _systemNotifications = true;
  bool _auditLogging = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _patientIdCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // page bg to match your app
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF0FDF4), Color(0xFFECFDF5), Color(0xFFE6FFFB)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ===== Header (gradient) =====
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.accent],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Row(
                  children: [
                    _ghostHeaderBtn(
                      icon: Icons.arrow_back,
                      onTap: widget.onBack,
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Settings',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Manage your preferences and account',
                          style: TextStyle(color: Colors.white70, fontSize: 12.5),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ===== Content =====
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Column(
                    children: [
                      // --- Profile Information ---
                      _SectionCard(
                        title: _titleRow(Icons.person_outline, 'Profile Information'),
                        child: Column(
                          children: [
                            _field('Full Name', _nameCtrl),
                            const SizedBox(height: 12),
                            _field('Email Address', _emailCtrl, keyboard: TextInputType.emailAddress),
                            const SizedBox(height: 12),
                            _field('Phone Number', _phoneCtrl, keyboard: TextInputType.phone),
                            if (widget.userType == 'patient') ...[
                              const SizedBox(height: 12),
                              _field('Patient ID', _patientIdCtrl, enabled: false),
                            ],
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 44,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text('Update Profile'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // --- Notifications ---
                      _SectionCard(
                        title: _titleRow(Icons.notifications_none, 'Notifications'),
                        child: Column(
                          children: [
                            _switchRow(
                              title: 'Appointment Reminders',
                              subtitle: 'Get notified about upcoming appointments',
                              value: _apptReminders,
                              onChanged: (v) => setState(() => _apptReminders = v),
                            ),
                            const SizedBox(height: 12),
                            _switchRow(
                              title: 'Test Results',
                              subtitle: 'Notifications when results are available',
                              value: _testResults,
                              onChanged: (v) => setState(() => _testResults = v),
                            ),
                            const SizedBox(height: 12),
                            _switchRow(
                              title: 'Health Tips',
                              subtitle: 'Weekly pregnancy health insights',
                              value: _healthTips,
                              onChanged: (v) => setState(() => _healthTips = v),
                            ),
                            const SizedBox(height: 12),
                            _switchRow(
                              title: 'Emergency Alerts',
                              subtitle: 'Critical health notifications',
                              value: _emergencyAlerts,
                              onChanged: (v) => setState(() => _emergencyAlerts = v),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: Divider(color: AppColors.border),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text('Notification Methods',
                                  style: TextStyle(
                                      color: AppColors.foreground.withOpacity(.9),
                                      fontWeight: FontWeight.w700)),
                            ),
                            const SizedBox(height: 10),
                            _methodToggle(
                              icon: Icons.smartphone_outlined,
                              label: 'Push Notifications',
                              value: _push,
                              onChanged: (v) => setState(() => _push = v),
                            ),
                            const SizedBox(height: 8),
                            _methodToggle(
                              icon: Icons.mail_outline,
                              label: 'Email Notifications',
                              value: _email,
                              onChanged: (v) => setState(() => _email = v),
                            ),
                            const SizedBox(height: 8),
                            _methodToggle(
                              icon: Icons.sms_outlined,
                              label: 'SMS Notifications',
                              value: _sms,
                              onChanged: (v) => setState(() => _sms = v),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // --- App Preferences ---
                      _SectionCard(
                        title: _titleRow(Icons.palette_outlined, 'App Preferences'),
                        child: Column(
                          children: [
                            _dropdown(
                              label: 'Language',
                              value: _language,
                              items: const [
                                DropdownMenuItem(value: 'english', child: Text('English')),
                                DropdownMenuItem(value: 'filipino', child: Text('Filipino')),
                                DropdownMenuItem(value: 'tagalog', child: Text('Tagalog')),
                              ],
                              onChanged: (v) => setState(() => _language = v ?? _language),
                            ),
                            const SizedBox(height: 12),
                            _dropdown(
                              label: 'Timezone',
                              value: _timezone,
                              items: const [
                                DropdownMenuItem(value: 'asia-manila', child: Text('Asia/Manila (GMT+8)')),
                                DropdownMenuItem(value: 'utc', child: Text('UTC (GMT+0)')),
                              ],
                              onChanged: (v) => setState(() => _timezone = v ?? _timezone),
                            ),
                            const SizedBox(height: 12),
                            _switchRow(
                              title: 'Dark Mode',
                              subtitle: 'Use dark theme for the app',
                              value: _darkMode,
                              onChanged: (v) => setState(() => _darkMode = v),
                            ),
                            const SizedBox(height: 12),
                            _switchRow(
                              title: 'Sound Effects',
                              subtitle: 'Play sounds for notifications',
                              value: _soundFx,
                              onChanged: (v) => setState(() => _soundFx = v),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // --- Privacy & Security ---
                      _SectionCard(
                        title: _titleRow(Icons.shield_outlined, 'Privacy & Security'),
                        child: Column(
                          children: [
                            _switchRow(
                              title: 'Biometric Authentication',
                              subtitle: 'Use fingerprint or face ID to unlock',
                              value: _biometric,
                              onChanged: (v) => setState(() => _biometric = v),
                            ),
                            const SizedBox(height: 12),
                            _switchRow(
                              title: 'Auto Lock',
                              subtitle: 'Automatically lock app when inactive',
                              value: _autoLock,
                              onChanged: (v) => setState(() => _autoLock = v),
                            ),
                            const SizedBox(height: 12),
                            _dropdown(
                              label: 'Auto Lock Timer',
                              value: _autoLockTimer,
                              items: const [
                                DropdownMenuItem(value: '1min', child: Text('1 minute')),
                                DropdownMenuItem(value: '5min', child: Text('5 minutes')),
                                DropdownMenuItem(value: '15min', child: Text('15 minutes')),
                                DropdownMenuItem(value: '30min', child: Text('30 minutes')),
                                DropdownMenuItem(value: 'never', child: Text('Never')),
                              ],
                              onChanged: (v) => setState(() => _autoLockTimer = v ?? _autoLockTimer),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: Divider(color: AppColors.border),
                            ),
                            _outlineAction(Icons.lock_outline, 'Change Password', onTap: () {}),
                            const SizedBox(height: 8),
                            _outlineAction(Icons.privacy_tip_outlined, 'Privacy Policy', onTap: () {}),
                            const SizedBox(height: 8),
                            _outlineAction(Icons.public, 'Terms of Service', onTap: () {}),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // --- Admin Settings (conditional) ---
                      if (widget.userType == 'admin') ...[
                        _SectionCard(
                          title: _titleRow(Icons.admin_panel_settings_outlined, 'Admin Settings'),
                          child: Column(
                            children: [
                              _switchRow(
                                title: 'System Notifications',
                                subtitle: 'Receive system alerts and updates',
                                value: _systemNotifications,
                                onChanged: (v) => setState(() => _systemNotifications = v),
                              ),
                              const SizedBox(height: 12),
                              _switchRow(
                                title: 'Audit Logging',
                                subtitle: 'Log all administrative actions',
                                value: _auditLogging,
                                onChanged: (v) => setState(() => _auditLogging = v),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                child: Divider(color: AppColors.border),
                              ),
                              _outlineAction(Icons.group_outlined, 'Manage User Roles', onTap: () {}),
                              const SizedBox(height: 8),
                              _outlineAction(Icons.security, 'System Security', onTap: () {}),
                              const SizedBox(height: 8),
                              _outlineAction(Icons.notifications_active_outlined, 'Notification Templates', onTap: () {}),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // --- Support & About ---
                      _SectionCard(
                        title: _titleRow(Icons.support_agent, 'Support & About'),
                        child: Column(
                          children: [
                            _outlineAction(Icons.phone_outlined, 'Contact Support', onTap: () {}),
                            const SizedBox(height: 8),
                            _outlineAction(Icons.help_outline, 'Help Center', onTap: () {}),
                            const SizedBox(height: 8),
                            _outlineAction(Icons.info_outline, 'About BHMCI Care', onTap: () {}),
                            const SizedBox(height: 12),
                            const Text(
                              'Version 1.0.0 • BHMCI Care App',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppColors.mutedForeground, fontSize: 12.5),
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
        ),
      ),
    );
  }

  // ================= helpers =================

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

  Widget _titleRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: AppColors.foreground,
          ),
        ),
      ],
    );
  }

  Widget _field(String label, TextEditingController controller,
      {bool enabled = true, TextInputType? keyboard}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
              fontSize: 12.5,
              color: AppColors.mutedForeground,
              fontWeight: FontWeight.w600,
            )),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          enabled: enabled,
          keyboardType: keyboard,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.border.withOpacity(.8)),
            ),
          ),
          style: const TextStyle(color: AppColors.foreground),
        ),
      ],
    );
  }

  Widget _switchRow({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: _twoLine(title, subtitle),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.white,
          activeTrackColor: AppColors.primary,
        ),
      ],
    );
  }

  Widget _twoLine(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.foreground,
            )),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: const TextStyle(color: AppColors.mutedForeground, fontSize: 12.5),
        ),
      ],
    );
  }

  Widget _methodToggle({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.mutedForeground),
        const SizedBox(width: 8),
        Expanded(
          child: Text(label, style: const TextStyle(color: AppColors.foreground)),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.white,
          activeTrackColor: AppColors.primary,
        ),
      ],
    );
  }

  Widget _dropdown<T>({
    required String label,
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style:
                const TextStyle(fontSize: 12.5, color: AppColors.mutedForeground, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        DropdownButtonFormField<T>(
          value: value,
          items: items,
          onChanged: onChanged,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
          ),
        ),
      ],
    );
  }

  Widget _outlineAction(IconData icon, String text, {required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 18, color: AppColors.foreground),
        label: Text(text, style: const TextStyle(color: AppColors.foreground)),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});
  final Widget title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 7,
      margin: EdgeInsets.zero,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          // subtle header bg
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            decoration: BoxDecoration(
              color: AppColors.muted.withOpacity(.30),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: DefaultTextStyle(
              style: const TextStyle(),
              child: Row(
                children: [title],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: child,
          ),
        ],
      ),
    );
  }
}
