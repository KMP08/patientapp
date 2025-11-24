import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

import '../design/tokens.dart';
import '../widgets/ui/card.dart';
import '../widgets/ui/button.dart';
import '../widgets/ui/badge.dart';
import '../widgets/media/network_image_fallback.dart';

class BabyScreen extends StatefulWidget {
  const BabyScreen({super.key});

  @override
  State<BabyScreen> createState() => _BabyScreenState();
}

class _BabyScreenState extends State<BabyScreen> {
  int _currentWeek = 24;
  bool _imageLoaded = false;

  // --- DATA ---------------------------------------------------------------
  final Map<int, _WeekInfo> _babyData = {
    20: _WeekInfo(
      size: 'Banana',
      length: '25 cm',
      weight: '300g',
      development: 'Your baby can hear sounds from outside the womb!',
      milestones: const [
        'Forming taste buds',
        'Growing hair and nails',
        'Developing hearing',
        'Moving more actively',
      ],
      image:
          'https://images.unsplash.com/photo-1753301591154-63203d4d80a8?ixlib=rb-4.1.0&q=80&w=1080',
      comparisonImage:
          'https://images.unsplash.com/photo-1692954333872-6da89c08cd57?ixlib=rb-4.1.0&q=80&w=1080',
    ),
    21: _WeekInfo(
      size: 'Carrot',
      length: '27 cm',
      weight: '350g',
      development: "Your baby's movements are becoming more coordinated.",
      milestones: const [
        'Eyebrows and eyelids forming',
        'Digestive system developing',
        'Bone marrow producing blood cells',
        'Sleep-wake cycles beginning',
      ],
      image:
          'https://images.unsplash.com/photo-1691935152546-3a9e05f4010b?ixlib=rb-4.1.0&q=80&w=1080',
      comparisonImage:
          'https://images.unsplash.com/photo-1692954333872-6da89c08cd57?ixlib=rb-4.1.0&q=80&w=1080',
    ),
    22: _WeekInfo(
      size: 'Papaya',
      length: '28 cm',
      weight: '430g',
      development: "Your baby's senses are developing rapidly.",
      milestones: const [
        'Fingerprints are forming',
        'Eyes can detect light',
        'Developing sleep patterns',
        'Rapid brain development',
      ],
      image:
          'https://images.unsplash.com/photo-1738084516255-85e95487fa6e?ixlib=rb-4.1.0&q=80&w=1080',
      comparisonImage:
          'https://images.unsplash.com/photo-1722214468158-f5fd16120dbd?ixlib=rb-4.1.0&q=80&w=1080',
    ),
    23: _WeekInfo(
      size: 'Large mango',
      length: '28 cm',
      weight: '500g',
      development: "Your baby's senses are developing rapidly.",
      milestones: const [
        'Fingerprints are forming',
        'Eyes can detect light',
        'Developing sleep patterns',
        'Rapid brain development',
      ],
      image:
          'https://images.unsplash.com/photo-1753301591154-63203d4d80a8?ixlib=rb-4.1.0&q=80&w=1080',
      comparisonImage:
          'https://images.unsplash.com/photo-1734163075572-8948e799e42c?ixlib=rb-4.1.0&q=80&w=1080',
    ),
    24: _WeekInfo(
      size: 'Corn cob',
      length: '30 cm',
      weight: '600g',
      development:
          "Your baby's hearing is improving and they can hear your voice!",
      milestones: const [
        'Brain tissue is developing rapidly',
        'Taste buds are forming',
        'Skin is still translucent',
        'Hair is growing',
      ],
      image:
          'https://images.unsplash.com/photo-1691935152546-3a9e05f4010b?ixlib=rb-4.1.0&q=80&w=1080',
      comparisonImage:
          'https://images.unsplash.com/photo-1594099632993-336f3641cb0b?ixlib=rb-4.1.0&q=80&w=1080',
    ),
    25: _WeekInfo(
      size: 'Cauliflower',
      length: '34 cm',
      weight: '660g',
      development: 'Your baby is developing their sense of balance.',
      milestones: const [
        'Airways are developing',
        'Blood vessels in lungs forming',
        'Hearing continues to improve',
        'More active movements',
      ],
      image:
          'https://images.unsplash.com/photo-1738084516255-85e95487fa6e?ixlib=rb-4.1.0&q=80&w=1080',
      comparisonImage:
          'https://images.unsplash.com/photo-1594099632993-336f3641cb0b?ixlib=rb-4.1.0&q=80&w=1080',
    ),
    26: _WeekInfo(
      size: 'Lettuce head',
      length: '35 cm',
      weight: '760g',
      development: "Your baby's eyes are beginning to open!",
      milestones: const [
        'Eyelids can open and close',
        'Responding to sounds',
        'Brain waves are detectable',
        'Regular breathing patterns',
      ],
      image:
          'https://images.unsplash.com/photo-1753301591154-63203d4d80a8?ixlib=rb-4.1.0&q=80&w=1080',
      comparisonImage:
          'https://images.unsplash.com/photo-1594099632993-336f3641cb0b?ixlib=rb-4.1.0&q=80&w=1080',
    ),
  };

  final List<_Upcoming> _upcoming = const [
    _Upcoming(week: 26, title: 'Eyelids open', desc: 'Your baby will start opening their eyes'),
    _Upcoming(week: 28, title: 'Brain waves', desc: 'Brain waves show sleep and wake cycles'),
    _Upcoming(week: 32, title: 'Bones hardening', desc: 'Bones are getting stronger'),
  ];

  // --- GETTERS -----------------------------------------------------------
  _WeekInfo get info => _babyData[_currentWeek] ?? _babyData[24]!;
  double get _progress => (_currentWeek.clamp(0, 40) / 40) * 100;

  // --- UI ----------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24 + 80),
      child: Column(
        children: [
          // Header
          Column(
            children: const [
              SizedBox(height: 4),
              _Header(),
            ],
          ),
          const SizedBox(height: 12),

          // Week Navigator + Progress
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
            Row(
              children: [
                SizedBox(
                  height: 36,
                  child: UiButton(
                    variant: UiButtonVariant.secondary, // light btn on gradient
                    onPressed: _currentWeek <= 1 ? null : _prevWeek,
                    child: const Icon(LucideIcons.arrowLeft, size: 18, color: Colors.white),
                  ),
                ),
                const Spacer(),
                Column(
                  children: [
                    const Text(
                      'Week',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      '$_currentWeek',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'of pregnancy',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
                const Spacer(),
                SizedBox(
                  height: 36,
                  child: UiButton(
                    variant: UiButtonVariant.secondary,
                    onPressed: _currentWeek >= 40 ? null : _nextWeek,
                    child: const Icon(LucideIcons.arrowRight, size: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Progress label
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Progress', style: TextStyle(color: Colors.white70)),
                Text('${_progress.round()}%',
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
            const SizedBox(height: 6),
            // Progress bar (light on dark)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 8,
                child: Stack(
                  children: [
                    Container(color: Colors.white.withOpacity(.25)),
                    FractionallySizedBox(
                      widthFactor: _progress / 100,
                      child: Container(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  ),
),
          const SizedBox(height: 12),

          // Baby size comparison (2-up)
          UiCard(
            child: UiCardContent(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(LucideIcons.ruler, size: 18, color: AppColors.primary),
                      SizedBox(width: 8),
                      UiCardTitle('Baby Size This Week'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 180,
                    child: Row(
                      children: [
                        Expanded(
                          child: _imageTile(
                            topLeftBadge: 'Week $_currentWeek',
                            imageUrl: info.image,
                            onLoaded: () => setState(() => _imageLoaded = true),
                            badgeColor: Colors.white,
                            badgeTextColor: AppColors.primary,
                            bottomRightBadge: '3D View',
                            bottomBadgeColor: AppColors.primary,
                            bottomBadgeTextColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _imageTile(
                            topLeftBadge: 'Size',
                            imageUrl: info.comparisonImage,
                            onLoaded: () {},
                            badgeColor: AppColors.secondary,
                            badgeTextColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('Size of a ${info.size}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.foreground,
                      )),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _statPill(
                          icon: LucideIcons.ruler, // <-- change from scanLine
                          label: 'Length',
                          value: info.length,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _statPill(
                          icon: LucideIcons.weight, // if this errors, use LucideIcons.scale
                          label: 'Weight',
                          value: info.weight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Development
          UiCard(
            child: UiCardContent(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(LucideIcons.brain, size: 18, color: AppColors.mutedForeground),
                      SizedBox(width: 8),
                      UiCardTitle("This Week's Development"),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    info.development,
                    style: const TextStyle(color: AppColors.foreground),
                  ),
                  const SizedBox(height: 12),
                  const Text('Key Milestones:',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.foreground)),
                  const SizedBox(height: 6),
                  Column(
                    children: [
                      for (var i = 0; i < info.milestones.length; i++) ...[
                        Row(
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                info.milestones[i],
                                style: const TextStyle(
                                    color: AppColors.foreground,
                                    fontSize: 13.5),
                              ),
                            ),
                          ],
                        ),
                        if (i != info.milestones.length - 1)
                          const SizedBox(height: 6),
                      ]
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Upcoming milestones
          UiCard(
            child: UiCardContent(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(LucideIcons.target, size: 18, color: AppColors.primary),
                      SizedBox(width: 8),
                      UiCardTitle('Upcoming Milestones'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Column(
                    children: [
                      for (final u in _upcoming) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UiBadge(
                              text: 'Week ${u.week}',
                              variant: UiBadgeVariant.outline,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(u.title,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.foreground)),
                                  const SizedBox(height: 2),
                                  Text(
                                    u.desc,
                                    style: const TextStyle(
                                        color: AppColors.mutedForeground,
                                        fontSize: 12.5),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (u != _upcoming.last) const SizedBox(height: 10),
                      ]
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

  // --- parts -------------------------------------------------------------

  void _nextWeek() {
    if (_currentWeek < 40) {
      setState(() {
        _imageLoaded = false;
        _currentWeek++;
      });
    }
  }

  void _prevWeek() {
    if (_currentWeek > 1) {
      setState(() {
        _imageLoaded = false;
        _currentWeek--;
      });
    }
  }

  Widget _imageTile({
    required String imageUrl,
    required String topLeftBadge,
    required VoidCallback onLoaded,
    required Color badgeColor,
    required Color badgeTextColor,
    String? bottomRightBadge,
    Color? bottomBadgeColor,
    Color? bottomBadgeTextColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.accent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: NetworkImageFallback(
            url: imageUrl,
              fit: BoxFit.cover,
              onLoaded: onLoaded,
            ),
          ),
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: badgeColor.withOpacity(.9),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                topLeftBadge,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: badgeTextColor,
                ),
              ),
            ),
          ),
          if (bottomRightBadge != null)
            Positioned(
              right: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: (bottomBadgeColor ?? Colors.black).withOpacity(.9),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  bottomRightBadge,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: bottomBadgeTextColor ?? Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _statPill({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.muted.withOpacity(.35),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.foreground,
                  )),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _WeekInfo {
  const _WeekInfo({
    required this.size,
    required this.length,
    required this.weight,
    required this.development,
    required this.milestones,
    required this.image,
    required this.comparisonImage,
  });

  final String size, length, weight, development, image, comparisonImage;
  final List<String> milestones;
}

class _Upcoming {
  const _Upcoming({required this.week, required this.title, required this.desc});
  final int week;
  final String title, desc;
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Text(
          "Your Baby's Growth",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.foreground,
          ),
        ),
        SizedBox(height: 2),
        Text(
          "Track your little one's development",
          style: TextStyle(color: AppColors.mutedForeground),
        ),
      ],
    );
  }
}
