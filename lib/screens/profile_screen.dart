import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../design/tokens.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.userType,
    required this.userData,
    required this.onBack,
  });

  final String userType; // 'patient' | 'admin'
  final Map<String, dynamic> userData;
  final VoidCallback onBack;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  bool isEditing = false;
  late Map<String, dynamic> editedData;
  String? profileImagePath; // <-- picked image (local file path)

  late final AnimationController _fadeIn;
  late final AnimationController _avatarIn;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _avatarScale;

  final _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    editedData = Map<String, dynamic>.from(widget.userData);
    _fadeIn = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    )..forward();
    _avatarIn = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    )..forward();
    _fadeAnim = CurvedAnimation(parent: _fadeIn, curve: Curves.easeOut);
    _avatarScale = CurvedAnimation(parent: _avatarIn, curve: Curves.easeOutBack);
  }

  @override
  void dispose() {
    _fadeIn.dispose();
    _avatarIn.dispose();
    super.dispose();
  }

  // ===== Data (unchanged design) =====
  List<_InfoItem> get patientInfo => [
        _InfoItem('Patient ID', widget.userData['id'] ?? 'P001', Icons.badge),
        _InfoItem('Date of Birth', 'June 15, 1990', Icons.calendar_today),
        _InfoItem('Phone Number', '+63 912 345 6789', Icons.phone),
        _InfoItem('Email', 'sarah.johnson@email.com', Icons.mail),
        _InfoItem('Address', '123 Bubukal Highway, Batangas', Icons.location_on),
        _InfoItem('Emergency Contact', 'John Johnson - +63 912 345 6790',
            Icons.phone_in_talk),
      ];

  final pregnancyInfo = const [
    _InfoItem('Current Week', '24 weeks', Icons.baby_changing_station),
    _InfoItem('Due Date', 'July 15, 2024', Icons.calendar_month),
    _InfoItem('LMP', 'December 18, 2023', Icons.event),
    _InfoItem('Blood Type', 'O+', Icons.favorite),
  ];

  final adminInfo = const [
    _InfoItem('Employee ID', 'DOC001', Icons.verified_user),
    _InfoItem('Department', 'Obstetrics & Gynecology', Icons.badge),
    _InfoItem('License Number', 'MD-12345-2020', Icons.badge_outlined),
    _InfoItem('Years of Experience', '12 years', Icons.calendar_month),
    _InfoItem('Phone Number', '+63 912 555 0123', Icons.phone),
    _InfoItem('Email', 'maria.santos@bhmci.com', Icons.mail),
  ];

  // ===== Image actions =====
  Future<void> _pickFromGallery() async {
    try {
      final XFile? picked =
          await _picker.pickImage(source: ImageSource.gallery, imageQuality: 88, maxWidth: 1600);
      if (picked != null) {
        setState(() => profileImagePath = picked.path);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile picture updated successfully!')),
          );
        }
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick image: $e')),
      );
    }
  }

  void _openImageDialog() async {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _DialogHeader(
                  title: 'Change Profile Picture',
                  desc: 'Choose how you want to update your profile picture',
                ),
                const SizedBox(height: 10),
                _ActionTile(
                  onTap: () {
                    Navigator.pop(context);
                    _pickFromGallery();
                  },
                  leading: _CircleIcon(
                    icon: Icons.photo_library_rounded,
                    bg: AppColors.primary.withOpacity(.1),
                    color: AppColors.primary,
                  ),
                  title: 'Choose from Gallery',
                  subtitle: 'Select a photo from your device',
                  hoverColor: AppColors.primary.withOpacity(.05),
                  borderColor: AppColors.primary.withOpacity(.25),
                ),
                const SizedBox(height: 8),
                _ActionTile(
                  onTap: () {
                    setState(() => profileImagePath = null);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Profile picture removed')),
                    );
                  },
                  leading: _CircleIcon(
                    icon: Icons.person_off_rounded,
                    bg: const Color(0xFFEF4444).withOpacity(.1),
                    color: const Color(0xFFEF4444),
                  ),
                  title: 'Remove Photo',
                  subtitle: 'Use default avatar instead',
                  hoverColor: const Color(0xFFEF4444).withOpacity(.05),
                  borderColor: const Color(0xFFEF4444).withOpacity(.25),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isPatient = widget.userType == 'patient';
    final name = widget.userData['name'] ?? 'User';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: Column(
          children: [
            // ===== Fixed Header (Gradient Header + Avatar + Stats) =====
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.accent, AppColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -120,
                    right: -80,
                    child: _BlurBlob(
                      size: 240,
                      color: Colors.white.withOpacity(.08),
                    ),
                  ),
                  Positioned(
                    bottom: -100,
                    left: -60,
                    child: _BlurBlob(
                      size: 180,
                      color: Colors.white.withOpacity(.08),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    child: SafeArea(
                      bottom: false,
                      child: Column(
                        children: [
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _roundIconBtn(
                                onTap: widget.onBack,
                                icon: Icons.arrow_back,
                              ),
                              const Text(
                                'My Profile',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              _roundIconBtn(
                                onTap: () {
                                  setState(() => isEditing = !isEditing);
                                  showDialog(
                                    context: context,
                                    builder: (_) => _EditDialog(
                                      name: editedData['name'] ?? '',
                                      onSave: (val) {
                                        setState(() => editedData['name'] = val);
                                      },
                                    ),
                                  );
                                },
                                icon: Icons.edit_rounded,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          ScaleTransition(
                            scale: _avatarScale,
                            child: Column(
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      width: 92,
                                      height: 92,
                                      alignment: Alignment.center,
                                      child: Container(
                                        width: 92,
                                        height: 92,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.white.withOpacity(.25),
                                              blurRadius: 40,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    // Avatar
                                    Container(
                                      width: 88,
                                      height: 88,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white.withOpacity(.35),
                                          width: 3,
                                        ),
                                        color: Colors.white,
                                        image: profileImagePath != null
                                            ? DecorationImage(
                                                image: FileImage(File(profileImagePath!)),
                                                fit: BoxFit.cover,
                                              )
                                            : null,
                                      ),
                                      alignment: Alignment.center,
                                      child: profileImagePath == null
                                          ? Text(
                                              (name as String).isNotEmpty ? name[0] : 'U',
                                              style: const TextStyle(
                                                fontSize: 32,
                                                fontWeight: FontWeight.w800,
                                                color: AppColors.primary,
                                              ),
                                            )
                                          : null,
                                    ),
                                    Positioned(
                                      right: 0,
                                      bottom: 0,
                                      child: GestureDetector(
                                        onTap: _openImageDialog,
                                        child: Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(100),
                                            border: Border.all(color: Colors.white, width: 2),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(.1),
                                                blurRadius: 10,
                                              ),
                                            ],
                                          ),
                                          child: const Icon(
                                            Icons.camera_alt_rounded,
                                            color: AppColors.primary,
                                            size: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  editedData['name'] ?? name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 6),
                                _pillBadge(
                                  icon: isPatient
                                      ? Icons.child_friendly
                                      : Icons.shield_rounded,
                                  text: isPatient
                                      ? '24 Weeks Pregnant'
                                      : (widget.userData['role'] ?? 'Administrator'),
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

            // Stats Row (Fixed, not scrollable)
            if (widget.userType == 'patient') ...[
              Container(
                color: AppColors.background,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: _statsRow(),
              ),
            ],

            // ===== Scrollable Body (starts from Personal Information) =====
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  children: [
                    _SectionCard(
                      topBar: const LinearGradient(
                        colors: [AppColors.primary, AppColors.accent],
                      ),
                      headerBg: LinearGradient(
                        colors: [
                          AppColors.muted.withOpacity(.3),
                          AppColors.background
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      titleIcon: Icons.person,
                      title: 'Personal Information',
                      child: Column(
                        children: (widget.userType == 'patient' ? patientInfo : adminInfo)
                            .asMap()
                            .entries
                            .map((e) {
                          final i = e.key;
                          final item = e.value;
                          final total = widget.userType == 'patient'
                              ? patientInfo.length
                              : adminInfo.length;
                          return Padding(
                            padding: EdgeInsets.only(bottom: i == total - 1 ? 0 : 8),
                            child: _InfoTile(
                              icon: item.icon,
                              label: item.label,
                              value: item.value,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (widget.userType == 'patient') ...[
                      _SectionCard(
                        topBar: const LinearGradient(
                          colors: [AppColors.secondary, AppColors.accent],
                        ),
                        headerBg: LinearGradient(
                          colors: [
                            AppColors.secondary.withOpacity(.12),
                            AppColors.accent.withOpacity(.05),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        titleIcon: Icons.favorite,
                        title: 'Pregnancy Journey',
                        child: GridView.count(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          children: pregnancyInfo
                              .map(
                                (p) => _InfoCard(
                                  icon: p.icon,
                                  label: p.label,
                                  value: p.value,
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _SectionCard(
                        topBar: const LinearGradient(
                          colors: [AppColors.accent, AppColors.primary],
                        ),
                        headerBg: LinearGradient(
                          colors: [
                            AppColors.accent.withOpacity(.12),
                            AppColors.primary.withOpacity(.06),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        titleIcon: Icons.description,
                        title: 'Medical History',
                        child: Column(
                          children: const [
                            _HistoryRow('👶', 'Previous Pregnancies', '0'),
                            _HistoryRow('🌸', 'Allergies', 'None reported'),
                            _HistoryRow('💊', 'Chronic Conditions', 'None'),
                            _HistoryRow('📋', 'Last Physical Exam', 'March 1, 2024'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    _SectionCard(
                      topBar: const LinearGradient(
                        colors: [AppColors.primary, AppColors.accent, AppColors.secondary],
                      ),
                      headerBg: LinearGradient(
                        colors: [
                          AppColors.muted.withOpacity(.3),
                          AppColors.background
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      titleIcon: Icons.settings,
                      title: 'Quick Actions',
                      child: Column(
                        children: [
                          _QuickAction(
                            bg: LinearGradient(
                              colors: [
                                AppColors.primary.withOpacity(.05),
                                AppColors.primary.withOpacity(.10),
                              ],
                            ),
                            border: AppColors.primary.withOpacity(.2),
                            icon: Icons.edit,
                            iconBg: AppColors.primary.withOpacity(.1),
                            iconColor: AppColors.primary,
                            title: 'Update Personal Info',
                            subtitle: 'Edit your profile details',
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (_) => _EditDialog(
                                  name: editedData['name'] ?? name,
                                  onSave: (val) =>
                                      setState(() => editedData['name'] = val),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 10),
                          _QuickAction(
                            bg: LinearGradient(
                              colors: [
                                AppColors.accent.withOpacity(.05),
                                AppColors.accent.withOpacity(.10),
                              ],
                            ),
                            border: AppColors.accent.withOpacity(.2),
                            icon: Icons.phone,
                            iconBg: AppColors.accent.withOpacity(.1),
                            iconColor: AppColors.accent,
                            title: 'Emergency Contacts',
                            subtitle: 'Manage your emergency contacts',
                            onTap: () {},
                          ),
                          if (widget.userType == 'patient') ...[
                            const SizedBox(height: 10),
                            _QuickAction(
                              bg: LinearGradient(
                                colors: [
                                  AppColors.secondary.withOpacity(.05),
                                  AppColors.secondary.withOpacity(.10),
                                ],
                              ),
                              border: AppColors.secondary.withOpacity(.2),
                              icon: Icons.favorite,
                              iconBg: AppColors.secondary.withOpacity(.1),
                              iconColor: AppColors.secondary,
                              title: 'Medical History',
                              subtitle: 'Update your health records',
                              onTap: () {},
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== Helpers (unchanged) =====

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

  Widget _pillBadge({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.20),
        border: Border.all(color: Colors.white.withOpacity(.30)),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  Widget _statsRow() {
    return Row(
      children: const [
        Expanded(
          child: _StatCard(
            icon: Icons.calendar_today,
            iconBg: AppColors.primary,
            value: '24',
            label: 'Weeks',
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: _StatCard(
            icon: Icons.show_chart,
            iconBg: AppColors.accent,
            value: '12',
            label: 'Checkups',
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: _StatCard(
            icon: Icons.favorite,
            iconBg: AppColors.secondary,
            value: '98%',
            label: 'Health',
          ),
        ),
      ],
    );
  }
}

// ---------- Reusable pieces (same as before) ----------
class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.topBar,
    required this.headerBg,
    required this.titleIcon,
    required this.title,
    required this.child,
  });

  final LinearGradient topBar;
  final Gradient headerBg;
  final IconData titleIcon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            Container(height: 4, decoration: BoxDecoration(gradient: topBar)),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(gradient: headerBg),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(titleIcon, color: AppColors.primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.iconBg,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconBg;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(icon, color: Colors.white, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppColors.foreground,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.muted.withOpacity(.3),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withOpacity(.1),
                  AppColors.accent.withOpacity(.1)
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.mutedForeground)),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.foreground,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.muted.withOpacity(.3),
            AppColors.background,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: AppColors.border.withOpacity(.5)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.secondary.withOpacity(.12),
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: AppColors.secondary, size: 18),
          ),
          const SizedBox(height: 8),
          Text(label,
              style:
                  const TextStyle(fontSize: 12, color: AppColors.mutedForeground)),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              color: AppColors.foreground,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow(this.emoji, this.label, this.value);

  final String emoji;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.muted.withOpacity(.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontSize: 13, color: AppColors.mutedForeground)),
          ),
          const SizedBox(width: 10),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.foreground,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.bg,
    required this.border,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final Gradient bg;
  final Color border;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        decoration: BoxDecoration(
          gradient: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.foreground)),
                    const SizedBox(height: 2),
                    Text(subtitle,
                        style: const TextStyle(color: AppColors.mutedForeground)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  const _CircleIcon({
    required this.icon,
    required this.bg,
    required this.color,
  });

  final IconData icon;
  final Color bg;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Icon(icon, color: color, size: 24),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.onTap,
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.hoverColor, // kept for parity
    required this.borderColor,
  });

  final VoidCallback onTap;
  final Widget leading;
  final String title;
  final String subtitle;
  final Color hoverColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        decoration: BoxDecoration(
          border: Border.all(color: borderColor, width: 2),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.foreground)),
                    const SizedBox(height: 2),
                    Text(subtitle,
                        style: const TextStyle(color: AppColors.mutedForeground)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DialogHeader extends StatelessWidget {
  const _DialogHeader({required this.title, required this.desc});
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.foreground)),
        const SizedBox(height: 6),
        Text(desc, style: const TextStyle(color: AppColors.mutedForeground)),
      ],
    );
  }
}

class _EditDialog extends StatefulWidget {
  const _EditDialog({required this.name, required this.onSave});
  final String name;
  final ValueChanged<String> onSave;

  @override
  State<_EditDialog> createState() => _EditDialogState();
}

class _EditDialogState extends State<_EditDialog> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.name);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const _DialogHeader(
                title: 'Edit Profile',
                desc: 'Update your personal information and contact details.',
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _ctrl,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  onPressed: () {
                    widget.onSave(_ctrl.text.trim());
                    Navigator.pop(context);
                  },
                  child: const Text('Save Changes'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BlurBlob extends StatelessWidget {
  const _BlurBlob({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
        child: Container(
          width: size,
          height: size,
          color: color,
        ),
      ),
    );
  }
}

class _InfoItem {
  const _InfoItem(this.label, this.value, this.icon);
  final String label;
  final String value;
  final IconData icon;
}
