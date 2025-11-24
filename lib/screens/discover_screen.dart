import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

import '../design/tokens.dart';
import '../widgets/ui/card.dart';
import '../widgets/ui/button.dart';
import '../widgets/media/network_image_fallback.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
        ..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = [
      _Category('Nutrition', LucideIcons.utensils, const Color(0xFF537E72), 12),
      _Category('Exercise', LucideIcons.activity, const Color(0xFF9CC97F), 8),
      _Category('Birth Prep', LucideIcons.baby, const Color(0xFF90B78F), 15),
      _Category('Wellness', LucideIcons.heart, const Color(0xFFCDECB8), 10),
    ];

    final articles = [
      _Article(
        title: 'Nutrition During Pregnancy',
        category: 'Health',
        readTime: '5 min read',
        description:
            'Essential nutrients you need for a healthy pregnancy journey.',
        image:
            'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1080&q=80',
        chipColor: const Color(0xFF537E72),
      ),
      _Article(
        title: 'Exercise for Expecting Mothers',
        category: 'Fitness',
        readTime: '7 min read',
        description: 'Safe exercises to stay fit and healthy during pregnancy.',
        image:
            'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=1080&q=80',
        chipColor: const Color(0xFF9CC97F),
      ),
      _Article(
        title: 'Preparing for Labor',
        category: 'Birth',
        readTime: '10 min read',
        description: 'Everything you need to know about labor and delivery.',
        image:
            'https://images.unsplash.com/photo-1584432743501-7d5c27a39189?w=1080&q=80',
        chipColor: const Color(0xFF90B78F),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FDF8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24 + 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: Tween<double>(begin: 0.95, end: 1.05)
                        .animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut)),
                    child: const Icon(LucideIcons.compass, size: 26, color: Color(0xFF537E72)),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Discover',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF122810),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Educational resources for your pregnancy journey',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF537E72)),
              ),
              const SizedBox(height: 16),

              // Search
              UiCard(
                color: Colors.white,
                borderColor: Colors.transparent,
                shadows: const [
                  BoxShadow(
                    color: Color(0x1A537E72),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  )
                ],
                child: UiCardContent(
                  padding: const EdgeInsets.all(0),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    height: 48,
                    child: Row(
                      children: [
                        const Icon(LucideIcons.search, size: 18, color: Color(0xFF537E72)),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search articles, tips, and resources...',
                              hintStyle: TextStyle(color: Color(0xFF537E72)),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Browse Categories
              const Text(
                'Browse Categories',
                style: TextStyle(
                  color: Color(0xFF122810),
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),

              SizedBox(
                height: 120,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, i) {
                    final c = categories[i];
                    return _CategoryCard(c: c);
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Featured Articles
              const Text(
                'Featured Articles',
                style: TextStyle(
                  color: Color(0xFF122810),
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),

              Column(
                children: [
                  for (final a in articles) ...[
                    _ArticleCard(a: a),
                    const SizedBox(height: 12),
                  ]
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== models =====
class _Category {
  const _Category(this.name, this.icon, this.color, this.count);
  final String name;
  final IconData icon;
  final Color color;
  final int count;
}

class _Article {
  const _Article({
    required this.title,
    required this.category,
    required this.readTime,
    required this.description,
    required this.image,
    required this.chipColor,
  });
  final String title, category, readTime, description, image;
  final Color chipColor;
}

// ===== widgets =====
class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.c});
  final _Category c;

  @override
  Widget build(BuildContext context) {
    return UiCard(
      color: c.color,
      borderColor: Colors.transparent,
      shadows: const [
        BoxShadow(color: Color(0x33000000), blurRadius: 10, offset: Offset(0, 6)),
      ],
      child: SizedBox(
        width: 96,
        height: 120,
        child: UiCardContent(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(c.icon, color: Colors.white, size: 26),
              const SizedBox(height: 8),
              Text(
                c.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${c.count} articles',
                style: const TextStyle(color: Colors.white70, fontSize: 11),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({required this.a});
  final _Article a;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg);
    return UiCard(
      borderColor: Colors.transparent,
      shadows: const [
        BoxShadow(color: Color(0x1A000000), blurRadius: 10, offset: Offset(0, 6)),
      ],
      child: ClipRRect(
        borderRadius: radius,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // image + badges
            Stack(
              children: [
                SizedBox(
                  height: 180,
                  width: double.infinity,
                  child: NetworkImageFallback(
                    url: a.image,
                    borderRadius: BorderRadius.zero,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  left: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: a.chipColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      a.category,
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                Positioned(
                  right: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(.7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      a.readTime,
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                ),
              ],
            ),

            // content
            UiCardContent(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    a.title,
                    style: const TextStyle(
                      color: Color(0xFF122810),
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    a.description,
                    style: const TextStyle(
                      color: Color(0xFF537E72),
                      fontSize: 13.5,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      UiButton(
                        variant: UiButtonVariant.ghost,
                        onPressed: () {},
                        child: Text(
                          'Read More',
                          style: TextStyle(
                            color: a.chipColor,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(LucideIcons.bookmark, size: 18, color: Color(0xFF537E72)),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(LucideIcons.share2, size: 18, color: Color(0xFF537E72)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
