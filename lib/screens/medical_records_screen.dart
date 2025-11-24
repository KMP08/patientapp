import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:intl/intl.dart';

import '../design/tokens.dart';
import '../widgets/ui/card.dart';
import '../widgets/ui/button.dart';
import '../widgets/ui/badge.dart';

class MedicalRecordsScreen extends StatefulWidget {
  const MedicalRecordsScreen({super.key});

  @override
  State<MedicalRecordsScreen> createState() => _MedicalRecordsScreenState();
}

class _MedicalRecordsScreenState extends State<MedicalRecordsScreen>
    with TickerProviderStateMixin {
  // --------- Mock data ---------
  final List<Map<String, dynamic>> labResults = [
    {
      "id": 1,
      "type": "Blood Work Panel",
      "date": "2024-01-15",
      "status": "normal",
      "doctor": "Dr. Maria Santos",
      "results": {
        "hemoglobin": {"value": "12.5 g/dL", "normal": "11.6-14.8", "status": "normal"},
        "glucose": {"value": "85 mg/dL", "normal": "70-100", "status": "normal"},
        "iron": {"value": "95 μg/dL", "normal": "60-170", "status": "normal"},
      }
    },
    {
      "id": 2,
      "type": "Urine Analysis",
      "date": "2024-01-13",
      "status": "normal",
      "doctor": "Dr. Maria Santos",
      "results": {
        "protein": {"value": "Negative", "normal": "Negative", "status": "normal"},
        "glucose": {"value": "Negative", "normal": "Negative", "status": "normal"},
        "bacteria": {"value": "Few", "normal": "Few/None", "status": "normal"},
      }
    },
  ];

  final List<Map<String, dynamic>> ultrasounds = [
    {
      "id": 1,
      "week": 20,
      "date": "2024-01-10",
      "technician": "Dr. Sarah Johnson",
      "measurements": {
        "biparietal": "4.7 cm",
        "headCircumference": "18.2 cm",
        "abdomenCircumference": "16.1 cm",
        "femurLength": "3.4 cm",
      },
      "notes": "All measurements within normal range. Baby is developing well.",
      "imageUrl": "/ultrasound-20w.jpg"
    },
    {
      "id": 2,
      "week": 16,
      "date": "2023-12-15",
      "technician": "Dr. Sarah Johnson",
      "measurements": {
        "biparietal": "3.8 cm",
        "headCircumference": "14.2 cm",
        "abdomenCircumference": "12.5 cm",
        "femurLength": "2.8 cm",
      },
      "notes": "Anatomy scan completed. No abnormalities detected.",
      "imageUrl": "/ultrasound-16w.jpg"
    },
  ];

  final List<Map<String, dynamic>> prescriptions = [
    {
      "id": 1,
      "medication": "Prenatal Vitamins",
      "dosage": "1 tablet daily",
      "prescribedBy": "Dr. Maria Santos",
      "startDate": "2023-11-01",
      "endDate": "2024-08-01",
      "refillsRemaining": 3,
      "instructions": "Take with food to avoid nausea"
    },
    {
      "id": 2,
      "medication": "Iron Supplement",
      "dosage": "65mg daily",
      "prescribedBy": "Dr. Maria Santos",
      "startDate": "2024-01-15",
      "endDate": "2024-04-15",
      "refillsRemaining": 2,
      "instructions": "Take on empty stomach, avoid with dairy"
    },
  ];

  final List<Map<String, String>> vitalSigns = [
    {"date": "2024-01-15", "bloodPressure": "118/76", "weight": "68.5 kg", "heartRate": "72 bpm"},
    {"date": "2024-01-08", "bloodPressure": "120/78", "weight": "68.2 kg", "heartRate": "74 bpm"},
    {"date": "2024-01-01", "bloodPressure": "116/74", "weight": "67.8 kg", "heartRate": "70 bpm"},
  ];

  final List<Map<String, dynamic>> motherHealthRecords = [
    {
      "id": 1,
      "type": "Postpartum Checkup - 6 Weeks",
      "date": "2024-08-26",
      "status": "completed",
      "doctor": "Dr. Maria Santos",
      "findings": {
        "uterineInvolution": {"value": "Normal", "status": "normal"},
        "cesareanIncision": {"value": "Well-healed", "status": "normal"},
        "bloodPressure": {"value": "115/75 mmHg", "status": "normal"},
        "mentalHealth": {"value": "No signs of PPD", "status": "normal"}
      },
      "notes":
          "Mother is recovering well. Continue with iron supplements. Schedule next checkup in 6 months.",
      "recommendations": [
        "Continue breastfeeding as tolerated",
        "Pelvic floor exercises recommended",
        "Return to normal activities gradually"
      ]
    }
  ];

  final List<Map<String, dynamic>> babyHealthRecords = [
    {
      "id": 1,
      "type": "Newborn Hearing Screening",
      "date": "2024-07-17",
      "status": "passed",
      "technician": "Audiologist Sarah Lee",
      "testType": "Automated Auditory Brainstem Response (AABR)",
      "results": {
        "leftEar": {"value": "Pass", "status": "normal"},
        "rightEar": {"value": "Pass", "status": "normal"}
      },
      "notes":
          "Baby responded appropriately to all sound stimuli. No follow-up required.",
      "nextScreening": "12 months developmental checkup"
    },
    {
      "id": 2,
      "type": "Newborn Screening Panel",
      "date": "2024-07-16",
      "status": "normal",
      "laboratory": "National Newborn Screening Center",
      "testType": "Expanded Newborn Screening (28 Disorders)",
      "results": {
        "metabolicDisorders": {"value": "Negative", "status": "normal"},
        "hemoglobinopathies": {"value": "Negative", "status": "normal"},
        "endocrineDisorders": {"value": "Negative", "status": "normal"},
        "congenitalHypothyroidism": {"value": "Negative", "status": "normal"},
        "congenitalAdrenalHyperplasia": {"value": "Negative", "status": "normal"},
        "galactosemia": {"value": "Negative", "status": "normal"}
      },
      "notes":
          "All screening tests came back normal. No metabolic or genetic disorders detected.",
      "followUp": "Routine pediatric visits as scheduled"
    }
  ];

  late TabController _tabController;
  String _selectedCategory = 'lab-results';
  int? _pressedCat;

  final List<Map<String, dynamic>> categories = [
    {"id": "lab-results","name": "Lab Results","icon": LucideIcons.activity,"color": const Color(0xFF537E72),"count": 2,},
    {"id": "mother-health","name": "Mother","icon": LucideIcons.user,"color": const Color(0xFF90B78F),"count": 1,},
    {"id": "baby-health","name": "Baby","icon": LucideIcons.baby,"color": const Color(0xFF9CC97F),"count": 2,},
    {"id": "ultrasounds","name": "Ultrasounds","icon": LucideIcons.fileText,"color": const Color(0xFF6B9E78),"count": 2,},
    {"id": "prescriptions","name": "Prescriptions","icon": LucideIcons.heart,"color": const Color(0xFF7CAA82),"count": 2,},
    {"id": "vitals","name": "Vital Signs","icon": LucideIcons.stethoscope,"color": const Color(0xFFCDECB8),"count": 3,},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF0FDF4), Color(0xFFECFDF5), Color(0xFFF0FDFA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: _buildCategoryStrip(),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildLabResultsTab(),
                        _buildMotherHealthTab(),
                        _buildBabyHealthTab(),
                        _buildUltrasoundsTab(),
                        _buildPrescriptionsTab(),
                        _buildVitalSignsTab(),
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

  // ============== Header ==============
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 44, 16, 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.accent],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 18,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                UiButton(
                  variant: UiButtonVariant.ghost,
                  onPressed: () => Navigator.pop(context),
                  child: const Icon(LucideIcons.arrowLeft, color: Colors.white),
                ),
                const SizedBox(width: 12),
                const Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Medical Records',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Your complete prenatal health history',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FittedBox(
            child: UiButton(
              variant: UiButtonVariant.secondary, // 💚 stays green on press
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Export feature coming soon!'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: const Row(
                children: [
                  Icon(LucideIcons.download, size: 18),
                  SizedBox(width: 8),
                  Text('Export All', maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============== Category strip ==============
  Widget _buildCategoryStrip() {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final c = categories[index];
          final isSelected = _selectedCategory == c['id'];

          return GestureDetector(
            onTapDown: (_) => setState(() => _pressedCat = index),
            onTapCancel: () => setState(() => _pressedCat = null),
            onTapUp: (_) => setState(() => _pressedCat = null),
            onTap: () {
              setState(() => _selectedCategory = c['id'] as String);
              _tabController.animateTo(index);
            },
            child: AnimatedScale(
              duration: const Duration(milliseconds: 140),
              scale: _pressedCat == index ? 0.97 : 1.0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                padding: EdgeInsets.all(isSelected ? 2 : 0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.lg + 2),
                  gradient: isSelected
                      ? LinearGradient(
                          colors: [
                            (c['color'] as Color).withOpacity(.6),
                            (c['color'] as Color),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  boxShadow: [
                    BoxShadow(
                      color: (c['color'] as Color).withOpacity(isSelected ? .35 : .25),
                      blurRadius: isSelected ? 16 : 10,
                      offset: Offset(0, isSelected ? 8 : 6),
                    )
                  ],
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    color: isSelected 
                        ? c['color'] as Color
                        : (c['color'] as Color).withOpacity(0.55),
                  ),
                  child: UiCard(
                    padding: EdgeInsets.zero,
                    color: Colors.transparent,
                    borderColor: Colors.transparent,
                    child: SizedBox(
                      width: 96,
                      height: 116,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            c['icon'] as IconData,
                            size: 28,
                            color: isSelected ? Colors.white : const Color(0xFF122810),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            c['name'] as String,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: isSelected ? Colors.white : const Color(0xFF122810),
                            ),
                          ),
                          Text(
                            '${c['count']} record${(c['count'] as int) != 1 ? 's' : ''}',
                            style: TextStyle(
                              fontSize: 9,
                              color: isSelected ? Colors.white70 : const Color(0xFF122810).withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ============== Tabs ==============
  Widget _buildLabResultsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: labResults.map((test) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _elevatedCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _cardHeader(
                    leadingBg: Colors.blue.shade100,
                    leadingIcon: LucideIcons.activity,
                    leadingIconColor: Colors.blue.shade600,
                    title: test['type'] as String,
                    subtitle:
                        '${DateFormat.yMMMd().format(DateTime.parse(test['date'] as String))} • ${test['doctor']}',
                    trailing: UiBadge(
                      text: test['status'] as String,
                      variant: (test['status'] == 'normal')
                          ? UiBadgeVariant.primary
                          : UiBadgeVariant.destructive,
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: (test['results'] as Map<String, dynamic>)
                          .entries
                          .map((e) {
                        final key = e.key;
                        final result = e.value as Map<String, dynamic>;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.muted.withOpacity(.30),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      key.capitalize(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.foreground,
                                      ),
                                    ),
                                    Text(
                                      'Normal: ${result['normal']}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.mutedForeground,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      result['value'] as String,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.foreground,
                                      ),
                                    ),
                                    UiBadge(
                                      text: result['status'] as String,
                                      variant: (result['status'] == 'normal')
                                          ? UiBadgeVariant.primary
                                          : UiBadgeVariant.destructive,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  _twoButtonsRow('View Details', 'Download'),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildUltrasoundsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: ultrasounds.map((us) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _elevatedCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _cardHeader(
                    leadingBg: Colors.purple.shade100,
                    leadingIcon: LucideIcons.baby,
                    leadingIconColor: Colors.purple.shade600,
                    title: 'Week ${us['week']} Ultrasound',
                    subtitle:
                        '${DateFormat.yMMMd().format(DateTime.parse(us['date'] as String))} • ${us['technician']}',
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          childAspectRatio: 1.8, // ⬇️ taller tiles
                          children: (us['measurements'] as Map<String, dynamic>)
                              .entries
                              .map((e) {
                            final key = e.key;
                            final val = e.value as String;
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                color: AppColors.muted.withOpacity(.30),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    key.replaceAllMapped(RegExp(r'([A-Z])'), (m) => ' ${m.group(1)}').trim(),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 10, color: AppColors.mutedForeground),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    val,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.foreground,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                        if (us['notes'] != null) ...[
                          const SizedBox(height: 16),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFEFFDF5), Color(0xFFEFFDF5)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFF86EFAC)),
                            ),
                            child: Text(
                              'Notes: ${us['notes']}',
                              style: const TextStyle(
                                color: Color(0xFF166534),
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  _twoButtonsRow('View Images', 'Download'),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPrescriptionsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: prescriptions.map((p) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _elevatedCard(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(children: [
                          _circleIcon(Colors.green.shade100,
                              icon: LucideIcons.heart, color: Colors.green.shade600),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p['medication'] as String,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.foreground,
                                ),
                              ),
                              Text(
                                p['dosage'] as String,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ]),
                        UiBadge(
                          text: '${p['refillsRemaining']} refills left',
                          variant: UiBadgeVariant.outline,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _labelValue('Prescribed by', p['prescribedBy'] as String),
                        ),
                        Expanded(
                          child: _labelValue(
                            'Duration',
                            '${DateFormat.yMMMd().format(DateTime.parse(p['startDate'] as String))} - ${DateFormat.yMMMd().format(DateTime.parse(p['endDate'] as String))}',
                          ),
                        ),
                      ],
                    ),
                    if (p['instructions'] != null) ...[
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDBEAFE),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Instructions: ${p['instructions']}',
                          style: const TextStyle(
                            color: Color(0xFF1E40AF),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: UiButton(
                              variant: UiButtonVariant.outline,
                              onPressed: () {},
                              child: const Text('Request Refill')),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: UiButton(
                              variant: UiButtonVariant.outline,
                              onPressed: () {},
                              child: const Text('Contact Pharmacy')),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildVitalSignsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: _elevatedCard(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: const [
              Icon(LucideIcons.activity, size: 18, color: AppColors.primary),
              SizedBox(width: 8),
              Text('Recent Vital Signs',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.foreground)),
            ]),
            const SizedBox(height: 16),
            Column(
              children: vitalSigns.map((v) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.muted.withOpacity(.30),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        _circleIcon(AppColors.primary.withOpacity(.10),
                            icon: LucideIcons.calendar, color: AppColors.primary, size: 40),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                DateFormat.yMMMd().format(DateTime.parse(v['date']!)),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.foreground,
                                ),
                              ),
                              const Text('Checkup',
                                  style: TextStyle(fontSize: 12, color: AppColors.mutedForeground)),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _vitalChip('BP', v['bloodPressure']!),
                            const SizedBox(width: 12),
                            _vitalChip('Weight', v['weight']!),
                            const SizedBox(width: 12),
                            _vitalChip('HR', v['heartRate']!),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildMotherHealthTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: motherHealthRecords.map((r) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _elevatedCard(
              withTopGradientBar: true,
              barColors: const [AppColors.secondary, AppColors.accent],
              headerGradient: const LinearGradient(
                colors: [Color(0xFFF0FDF4), Color(0xFFECFDF5)],
              ),
              child: Column(
                children: [
                  _recordHeader(
                    boxColors: const [Color(0xFF90B78F), Color(0xFF9CC97F)],
                    icon: LucideIcons.user,
                    iconColor: const Color(0xFF90B78F),
                    title: r['type'] as String,
                    subtitle:
                        '${DateFormat.yMMMMd().format(DateTime.parse(r['date'] as String))} • ${r['doctor']}',
                    badgeText: (r['status'] as String).capitalize(),
                    badgeVariant: r['status'] == 'completed'
                        ? UiBadgeVariant.primary
                        : UiBadgeVariant.secondary,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: const [
                        Icon(LucideIcons.stethoscope, size: 16, color: AppColors.mutedForeground),
                        SizedBox(width: 8),
                        Text('Medical Findings',
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.mutedForeground)),
                      ]),
                      const SizedBox(height: 12),
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 1.8, // ⬇️ taller tiles
                        children: (r['findings'] as Map<String, dynamic>).entries.map((e) {
                          final key = e.key;
                          final result = e.value as Map<String, dynamic>;
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFF8F9FA), Colors.white],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border.withOpacity(.5)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  key.replaceAllMapped(RegExp(r'([A-Z])'), (m) => ' ${m.group(1)}').trim(),
                                  style: const TextStyle(fontSize: 10, color: AppColors.mutedForeground),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        result['value'] as String,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.foreground,
                                          fontSize: 12,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (result['status'] == 'normal')
                                      UiBadge(
                                        text: 'Normal',
                                        variant: UiBadgeVariant.outline,
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      if (r['notes'] != null) ...[
                        _notePanel(
                          title: "Doctor's Notes",
                          iconColor: const Color(0xFF90B78F),
                          gradientColors: const [Color(0xFFF0FDF4), Color(0xFFECFDF5)],
                          text: r['notes'] as String,
                        ),
                        const SizedBox(height: 16),
                      ],
                      if (r['recommendations'] != null) ...[
                        _recommendationsPanel(List<String>.from(r['recommendations'] as List)),
                        const SizedBox(height: 16),
                      ],
                      _twoButtonsRow('View Details', 'Download', filledRight: true),
                    ]),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBabyHealthTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: babyHealthRecords.map((r) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _elevatedCard(
              withTopGradientBar: true,
              barColors: const [AppColors.primary, AppColors.accent],
              headerGradient: const LinearGradient(
                colors: [Color(0xFFF0FDF4), Color(0xFFECFDF5)],
              ),
              child: Column(
                children: [
                  _recordHeader(
                    boxColors: const [Color(0xFF537E72), Color(0xFF90B78F)],
                    icon: r['type'].toString().contains('Hearing')
                        ? LucideIcons.ear
                        : LucideIcons.flaskConical,
                    iconColor: AppColors.primary,
                    title: r['type'] as String,
                    subtitle: DateFormat.yMMMMd().format(DateTime.parse(r['date'] as String)),
                    subcaption: r['technician'] ?? r['laboratory'] ?? '',
                    badgeText: (r['status'] == 'passed') ? 'Passed' : (r['status'] as String).capitalize(),
                    badgeVariant: (r['status'] == 'passed' || r['status'] == 'normal')
                        ? UiBadgeVariant.primary
                        : UiBadgeVariant.destructive,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      _infoPill('Test Type', r['testType'] as String),
                      const SizedBox(height: 12),
                      Row(children: const [
                        Icon(LucideIcons.activity, size: 16, color: AppColors.mutedForeground),
                        SizedBox(width: 8),
                        Text('Test Results',
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.mutedForeground)),
                      ]),
                      const SizedBox(height: 12),
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 1.8, // ⬇️ taller tiles
                        children: (r['results'] as Map<String, dynamic>).entries.map((e) {
                          final key = e.key;
                          final result = e.value as Map<String, dynamic>;
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFF8F9FA), Colors.white],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border.withOpacity(.5)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  key.replaceAllMapped(RegExp(r'([A-Z])'), (m) => ' ${m.group(1)}').trim(),
                                  style: const TextStyle(fontSize: 10, color: AppColors.mutedForeground),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        result['value'] as String,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.foreground,
                                          fontSize: 12,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (result['status'] == 'normal')
                                      const Icon(LucideIcons.check, size: 16, color: AppColors.primary),
                                  ],
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 12),
                      if (r['notes'] != null)
                        _notePanel(
                          title: 'Clinical Notes',
                          iconColor: AppColors.primary,
                          gradientColors: const [Color(0xFFF0FDF4), Color(0xFFECFDF5)],
                          text: r['notes'] as String,
                        ),
                      if (r['nextScreening'] != null || r['followUp'] != null) ...[
                        const SizedBox(height: 12),
                        _calendarPanel(r['nextScreening'] ?? r['followUp']),
                      ],
                      const SizedBox(height: 12),
                      _twoButtonsRow('View Details', 'Download', filledRight: true),
                    ]),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ============== Reusable bits ==============
  Widget _elevatedCard({
    required Widget child,
    bool withTopGradientBar = false,
    List<Color>? barColors,
    LinearGradient? headerGradient,
  }) {
    return Container(
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.06),
          blurRadius: 18,
          offset: const Offset(0, 8),
        )
      ]),
      child: UiCard(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            if (withTopGradientBar)
              Container(
                height: 4,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: barColors ?? [AppColors.primary, AppColors.accent],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.lg),
                    topRight: Radius.circular(AppRadius.lg),
                  ),
                ),
              ),
            if (headerGradient != null)
              Container(
                decoration: BoxDecoration(gradient: headerGradient),
                child: child,
              )
            else
              child,
          ],
        ),
      ),
    );
  }

  Widget _cardHeader({
    required Color leadingBg,
    required IconData leadingIcon,
    required Color leadingIconColor,
    required String title,
    String? subtitle,
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _circleIcon(leadingBg, icon: leadingIcon, color: leadingIconColor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.foreground),
                ),
                if (subtitle != null)
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: AppColors.mutedForeground),
                  ),
              ],
            ),
          ),
          if (trailing != null) const SizedBox(width: 8),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Widget _recordHeader({
    required List<Color> boxColors,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    String? subcaption,
    required String badgeText,
    required UiBadgeVariant badgeVariant,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFF0FDF4), Color(0xFFECFDF5)],
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: boxColors),
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppShadows.small,
            ),
            child: Icon(icon, size: 28, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.foreground),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: AppColors.mutedForeground),
                ),
                if (subcaption != null && subcaption.isNotEmpty)
                  Text(
                    subcaption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: AppColors.mutedForeground),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          UiBadge(text: badgeText, variant: badgeVariant),
        ],
      ),
    );
  }

  Widget _twoButtonsRow(String left, String right, {bool filledRight = false}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: LayoutBuilder(
        builder: (context, cons) {
          final isNarrow = cons.maxWidth < 340;
          if (isNarrow) {
            return Column(
              children: [
                UiButton(
                  variant: UiButtonVariant.outline,
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(LucideIcons.eye, size: 18),
                      const SizedBox(width: 8),
                      const Flexible(child: Text('View Details', maxLines: 1, overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                UiButton(
                  variant: filledRight ? UiButtonVariant.primary : UiButtonVariant.outline,
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(LucideIcons.download, size: 18),
                      const SizedBox(width: 8),
                      const Flexible(child: Text('Download', maxLines: 1, overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                ),
              ],
            );
          }

          return Row(
            children: [
              Expanded(
                child: UiButton(
                  variant: UiButtonVariant.outline,
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(LucideIcons.eye, size: 18),
                      const SizedBox(width: 8),
                      Flexible(child: Text(left, maxLines: 1, overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: UiButton(
                  variant: filledRight ? UiButtonVariant.primary : UiButtonVariant.outline,
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(LucideIcons.download, size: 18),
                      const SizedBox(width: 8),
                      Flexible(child: Text(right, maxLines: 1, overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _circleIcon(Color bg, {required IconData icon, required Color color, double size = 48}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(size / 2)),
      child: Icon(icon, size: size * .5, color: color),
    );
  }

  Widget _labelValue(String label, String value) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 12, color: AppColors.mutedForeground)),
      const SizedBox(height: 4),
      Text(value,
          style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.foreground)),
    ]);
  }

  Widget _infoPill(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFF8F9FA), Colors.white]),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border.withOpacity(.5)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.mutedForeground)),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.foreground)),
      ]),
    );
  }

  Widget _notePanel({
    required String title,
    required List<Color> gradientColors,
    required Color iconColor,
    required String text,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: gradientColors),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: iconColor.withOpacity(.2)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(LucideIcons.fileText, size: 12, color: iconColor),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.foreground)),
            const SizedBox(height: 4),
            Text(text, style: const TextStyle(fontSize: 13, color: AppColors.foreground)),
          ]),
        ),
      ]),
    );
  }

  Widget _recommendationsPanel(List<String> recs) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFF0FDF4), Color(0xFFECFDF5)]),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: const [
            Icon(LucideIcons.heart, size: 16, color: AppColors.primary),
            SizedBox(width: 8),
            Text('Recommendations',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.foreground)),
          ]),
          const SizedBox(height: 8),
          ...recs.map((rec) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(LucideIcons.check, size: 16, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Expanded(child: Text(rec, style: const TextStyle(fontSize: 13))),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _calendarPanel(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFF0FDF4), Color(0xFFECFDF5)]),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF90B78F).withOpacity(.2)),
      ),
      child: Row(children: [
        const Icon(LucideIcons.calendar, size: 16, color: Color(0xFF90B78F)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: const TextStyle(fontSize: 13, color: AppColors.foreground)),
        ),
      ]),
    );
  }

  Widget _vitalChip(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.mutedForeground)),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.foreground)),
      ],
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}
