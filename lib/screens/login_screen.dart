// lib/screens/login_screen.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

import '../design/tokens.dart';
import 'home_screen.dart';
import '../models/user_type.dart';

class LoginScreen extends StatefulWidget {
  static const String route = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginState();
}

class _LoginState extends State<LoginScreen> with TickerProviderStateMixin {
  // inputs (di mawawala values kapag nagtab-switch dahil nasa inner stateful)
  // gentle bounce for heart
  late final AnimationController _heart = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat();

  @override
  void dispose() {
    _heart.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Heart logo (subtle bounce)
                    AnimatedBuilder(
                      animation: _heart,
                      builder: (_, __) {
                        final t = _heart.value;
                        final dy = math.sin(t * math.pi * 2) * 6;
                        final sc = 1 + math.sin(t * math.pi * 2) * .02;
                        return Transform.translate(
                          offset: Offset(0, dy),
                          child: Transform.scale(
                            scale: sc,
                            child: Container(
                              width: 96,
                              height: 96,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(.12),
                                    blurRadius: 18,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Icon(
                                  LucideIcons.heart,
                                  color: AppColors.primary,
                                  size: 44,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'BHMCI Care',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Your pregnancy journey companion',
                      style: TextStyle(
                        color: Colors.white.withOpacity(.9),
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Card
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x33000000),
                            blurRadius: 26,
                            offset: Offset(0, 14),
                          ),
                        ],
                      ),
                      child: const Padding(
                        padding: EdgeInsets.fromLTRB(18, 18, 18, 14),
                        child: _TabbedCard(),
                      ),
                    ),

                    const SizedBox(height: 14),
                    const Text(
                      'Secure • Private • HIPAA Compliant',
                      style: TextStyle(color: Color(0x99FFFFFF), fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Inner stateful para auto-height ang forms (no overflow) + persist inputs
class _TabbedCard extends StatefulWidget {
  const _TabbedCard();

  @override
  State<_TabbedCard> createState() => _TabbedCardState();
}

class _TabbedCardState extends State<_TabbedCard>
    with SingleTickerProviderStateMixin {
  // Single patient form only (admin tab removed)
  late final TabController _ctrl = TabController(length: 1, vsync: this)
    ..addListener(() {
      if (_ctrl.indexIsChanging) return;
      setState(() {});
    });

  // shared form controllers (persist when switching tabs)
  final patientId = TextEditingController();
  final patientPass = TextEditingController();
  // removed admin controllers
  bool showPassword = false;

  @override
  void dispose() {
    _ctrl.dispose();
    patientId.dispose();
    patientPass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPatient = true;

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            'Welcome Back',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.foreground,
            ),
          ),
        ),
        const SizedBox(height: 6),

        // pill segmented control (soft green track + white indicator)
        // single segmented control replaced by static label
        const SizedBox(height: 2),

        const SizedBox(height: 16),

        // auto-height content (no fixed height → no overflow)
        _PatientForm(
          key: const ValueKey('patient'),
          idCtrl: patientId,
          passCtrl: patientPass,
          show: showPassword,
          onToggle: () => setState(() => showPassword = !showPassword),
        ),

        const SizedBox(height: 8),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
          child: const Text('Forgot your password?'),
        ),
      ],
    );
  }
}

class _PillTab extends StatelessWidget {
  const _PillTab({
    required this.icon,
    required this.text,
    required this.height,
  });
  final IconData icon;
  final String text;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16),
            const SizedBox(width: 6),
            Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

// ---------------- FORMS ----------------

class _PatientForm extends StatelessWidget {
  const _PatientForm({
    super.key,
    required this.idCtrl,
    required this.passCtrl,
    required this.show,
    required this.onToggle,
  });
  final TextEditingController idCtrl, passCtrl;
  final bool show;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _Label('Patient ID'),
        TextField(
          controller: idCtrl,
          decoration: _input('Enter your patient ID'),
        ),
        const SizedBox(height: 12),
        const _Label('Password'),
        Stack(
          children: [
            TextField(
              controller: passCtrl,
              obscureText: !show,
              decoration: _input('Enter your password').copyWith(
                contentPadding: const EdgeInsets.fromLTRB(16, 16, 52, 16),
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              child: IconButton(
                onPressed: onToggle,
                icon: Icon(show ? LucideIcons.eyeOff : LucideIcons.eye),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _PrimaryButton(
          text: 'Sign In as Patient',
          onPressed: () {
            if (idCtrl.text.trim().isEmpty) return;
            final patientData = {
              'id': idCtrl.text.trim(),
              'name': 'Sarah Johnson',
              'currentWeek': 24,
              'dueDate': '2024-07-15',
              'nextAppointment': '2024-03-15',
            };
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => HomeScreen(
                  userType: UserType.patient,
                  userData: patientData,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// ---------- Shared bits ----------

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.foreground,
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.text, required this.onPressed});
  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(56),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: const StadiumBorder(), // pill button
        textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
      ),
      child: Text(text),
    );
  }
}

InputDecoration _input(String hint) {
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: AppColors.inputBg,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: const BorderSide(color: AppColors.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: const BorderSide(color: AppColors.border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: const BorderSide(color: AppColors.ring, width: 1.5),
    ),
  );
}
