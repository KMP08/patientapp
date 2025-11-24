// lib/screens/mom_screen.dart
import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

import '../design/tokens.dart';
import '../widgets/ui/card.dart';
import '../widgets/ui/button.dart';
import '../widgets/ui/badge.dart';

class MomScreen extends StatefulWidget {
  const MomScreen({super.key});

  @override
  State<MomScreen> createState() => _MomScreenState();
}

class _MomScreenState extends State<MomScreen> {
  // ---- State (patient only) ----
  final List<_WeightEntry> _entries = <_WeightEntry>[
    _WeightEntry(date: DateTime(2024, 3, 1), weight: 65.2, week: 22),
    _WeightEntry(date: DateTime(2024, 3, 8), weight: 65.8, week: 23),
    _WeightEntry(date: DateTime(2024, 3, 15), weight: 66.1, week: 24),
  ];

  final _weightCtrl = TextEditingController();

  static const double _prePregWeight = 62.0; // pre-pregnancy weight
  static const String _recommendedGain = '11–16 kg';

  @override
  void dispose() {
    _weightCtrl.dispose();
    super.dispose();
  }

  double get _currentWeight => _entries.isEmpty ? 0 : _entries.last.weight;
  double get _gain => (_currentWeight - _prePregWeight);

  // ---- UI ----
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24 + 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Center(
            child: Column(
              children: const [
                Text(
                  'Your Health Journey',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.foreground,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Tracking your wellness during pregnancy',
                  style: TextStyle(color: AppColors.mutedForeground),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Weight Tracker (gradient)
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
                    children: [
                      // Title + Add
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Weight Tracker',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(
                            height: 36,
                            child: UiButton(
                              variant: UiButtonVariant.secondary,
                              onPressed: _openAddWeightSheet,
                              child: const Row(
                                children: [
                                  Icon(LucideIcons.plus, size: 16),
                                  SizedBox(width: 6),
                                  Text('Log'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Current & Gain
                      Row(
                        children: [
                          Expanded(
                            child: _metricTile(
                              label: 'Current Weight',
                              value: _currentWeight == 0
                                  ? '—'
                                  : '${_currentWeight.toStringAsFixed(1)} kg',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _metricTile(
                              label: 'Weight Gain',
                              value: _currentWeight == 0
                                  ? '—'
                                  : '+${_gain.toStringAsFixed(1)} kg',
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),
                      // Recommended
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Recommended Gain',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12.5,
                              ),
                            ),
                            const Text(
                              _recommendedGain,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Recent Entries
          UiCard(
            child: UiCardContent(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 12), // ↓ moved down

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(
                        LucideIcons.trendingUp,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 8),
                      UiCardTitle('Recent Entries'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (_entries.isEmpty)
                    const Text(
                      'No entries yet. Tap “Log” to add your weight.',
                      style: TextStyle(color: AppColors.mutedForeground),
                    )
                  else
                    Column(
                      children: [
                        for (final e in _entries.reversed.take(3).toList()) ...[
                          _EntryRow(e),
                          if (e != _entries.first)
                            const Divider(height: 16, color: AppColors.border),
                        ],
                      ],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Tips
          UiCard(
            child: UiCardContent(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 12), // ↓ moved down

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(
                        LucideIcons.target,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 8),
                      UiCardTitle('Personalized Tips'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Column(
                    children: const [
                      _TipTile(
                        emoji: '💧',
                        title: 'Stay Hydrated',
                        category: 'Nutrition',
                        desc: 'Drink at least 8–10 glasses of water daily.',
                      ),
                      SizedBox(height: 8),
                      _TipTile(
                        emoji: '🚶‍♀️',
                        title: 'Gentle Exercise',
                        category: 'Fitness',
                        desc: '30 minutes of walking or prenatal yoga.',
                      ),
                      SizedBox(height: 8),
                      _TipTile(
                        emoji: '🥬',
                        title: 'Iron-Rich Foods',
                        category: 'Nutrition',
                        desc: 'Include spinach, lean meat, and beans.',
                      ),
                      SizedBox(height: 8),
                      _TipTile(
                        emoji: '😴',
                        title: 'Rest Well',
                        category: 'Wellness',
                        desc: 'Aim for 7–9 hours of sleep nightly.',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---- Helpers ----

  void _openAddWeightSheet() {
    _weightCtrl.clear();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.lg),
        ),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: 16 + MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const UiCardTitle('Log Your Weight'),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Current Weight (kg)',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.foreground,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _weightCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration().copyWith(
                  hintText: 'e.g. 66.4',
                  filled: true,
                  fillColor: AppColors.inputBg,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide:
                        const BorderSide(color: AppColors.ring, width: 1.4),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: UiButton(
                  onPressed: _saveWeight,
                  child: const Text('Save Weight'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _saveWeight() {
    final raw = _weightCtrl.text.trim();
    final w = double.tryParse(raw);
    if (w == null || w <= 0) {
      Navigator.of(context).maybePop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid weight.')),
      );
      return;
    }

    // Assume current week = last week + 1 (or 24 default)
    final nextWeek = _entries.isEmpty ? 24 : (_entries.last.week + 1);
    setState(() {
      _entries.add(_WeightEntry(
        date: DateTime.now(),
        weight: w,
        week: nextWeek,
      ));
    });

    Navigator.of(context).maybePop();
  }

  Widget _metricTile({required String label, required String value}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}

// ===== Models & small widgets =====

class _WeightEntry {
  const _WeightEntry({
    required this.date,
    required this.weight,
    required this.week,
  });

  final DateTime date;
  final double weight;
  final int week;
}

class _EntryRow extends StatelessWidget {
  const _EntryRow(this.e);
  final _WeightEntry e;

  @override
  Widget build(BuildContext context) {
    final date =
        '${e.date.month.toString().padLeft(2, '0')}/${e.date.day.toString().padLeft(2, '0')}/${e.date.year}';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(
            LucideIcons.calendar,
            size: 16,
            color: AppColors.mutedForeground,
          ),
          const SizedBox(width: 8),
          Text(date, style: const TextStyle(color: AppColors.foreground)),
          const SizedBox(width: 8),
          UiBadge(
            text: 'Week ${e.week}',
            // switched from outline -> secondary to match existing variants
            variant: UiBadgeVariant.secondary,
          ),
          const Spacer(),
          Text(
            '${e.weight.toStringAsFixed(1)} kg',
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


class _TipTile extends StatelessWidget {
  const _TipTile({
    required this.emoji,
    required this.title,
    required this.category,
    required this.desc,
  });

  final String emoji;
  final String title;
  final String category;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.muted.withOpacity(.35),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.foreground,
                        ),
                      ),
                    ),
                    UiBadge(
                      text: category,
                      variant: UiBadgeVariant.secondary,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: const TextStyle(
                    color: AppColors.mutedForeground,
                    fontSize: 12.5,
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
