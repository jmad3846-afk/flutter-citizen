import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

class FirstAidScreen extends StatelessWidget {
  const FirstAidScreen({super.key});

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.surface,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppTheme.primary),
        onPressed: () => context.pop(),
      ),
      title: const Text(
        'First Aid Guide',
        style: TextStyle(
          color: AppTheme.primary,
          fontWeight: FontWeight.bold,
          fontSize: 24,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 120),
        child: Column(
          children: [
            // Filter Ticker
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('Critical', true),
                  _buildFilterChip('Trauma', false),
                  _buildFilterChip('Respiratory', false),
                  _buildFilterChip('Cardiac', false),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Cardiac Arrest Card
            _buildGuideCard(
              title: 'Cardiac Arrest (CPR)',
              tag: 'Immediate',
              icon: Icons.monitor_heart,
              color: AppTheme.primary,
              steps: [
                _GuideStep(text: 'Check pulse and airway. If no response, call 911 immediately.', isHighlight: false),
                _GuideStep(text: 'Start chest compressions: 100-120 bpm at 2 inches depth.', isHighlight: true),
                _GuideStep(text: 'Use an AED as soon as available. Follow voice prompts exactly.', isHighlight: false),
              ],
              hasMetronome: true,
            ),
            const SizedBox(height: 16),

            // Severe Bleeding Card
            _buildGuideCard(
              title: 'Severe Bleeding',
              tag: 'Critical',
              icon: Icons.bloodtype,
              color: AppTheme.primary,
              steps: [
                _GuideStep(text: 'Apply direct pressure to the wound with sterile gauze or clean cloth.', isHighlight: false),
                _GuideStep(text: 'Maintain pressure. Do not lift cloth to check if bleeding stopped.', isHighlight: false),
                _GuideStep(text: 'If blood soaks through, add more layers. Apply tourniquet if on limb.', isHighlight: true),
              ],
            ),
            const SizedBox(height: 16),

            // Choking Card
            _buildGuideCard(
              title: 'Choking (Adult)',
              tag: 'Airway',
              icon: Icons.air,
              color: AppTheme.secondary,
              steps: [
                _GuideStep(text: 'Stand behind the person. Wrap arms around their waist.', isHighlight: false),
                _GuideStep(text: 'Make a fist. Place it just above the navel, below the ribs.', isHighlight: false),
                _GuideStep(text: 'Perform 5 quick, upward abdominal thrusts (Heimlich).', isHighlight: true),
              ],
            ),
            const SizedBox(height: 16),

            // Chemical Burns Card
            _buildGuideCard(
              title: 'Chemical Burns',
              tag: 'Hazard',
              icon: Icons.science,
              color: AppTheme.secondary,
              steps: [
                _GuideStep(text: 'Brush off dry chemicals with gloved hands or cloth.', isHighlight: false),
                _GuideStep(text: 'Flush area with cool running water for at least 20 minutes.', isHighlight: true),
                _GuideStep(text: 'Remove contaminated clothing and jewelry while flushing.', isHighlight: false),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppTheme.primary : AppTheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 2.0, // Used letter spacing instead of tracking-widest directly
          color: isActive ? Colors.white : const Color(0xFF5B403D), // on-surface-variant
        ),
      ),
    );
  }

  Widget _buildGuideCard({
    required String title,
    required String tag,
    required IconData icon,
    required Color color,
    required List<_GuideStep> steps,
    bool hasMetronome = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, // surface-container-lowest
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 32, offset: Offset(0, -4))],
        border: Border(left: BorderSide(color: color, width: 8)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: color == AppTheme.primary ? AppTheme.primaryContainer : AppTheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              tag.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.5, // Used letter spacing for tracking-tighter
                                color: color == AppTheme.primary ? const Color(0xFFFFF2F0) : const Color(0xFF6F5100),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 28, // ~text-3xl
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(icon, color: color, size: 40),
                  ],
                ),
                const SizedBox(height: 24),
                ...steps.asMap().entries.map((entry) {
                  int idx = entry.key;
                  _GuideStep step = entry.value;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '0${idx + 1}',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: color.withValues(alpha: 0.3),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            step.text,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: step.isHighlight ? color : AppTheme.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
          if (hasMetronome)
            Container(
              padding: const EdgeInsets.all(16),
              color: AppTheme.primary,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'METRONOME ACTIVE',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2.0,
                      color: Colors.white,
                    ),
                  ),
                  Icon(Icons.timer, color: Colors.white),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _GuideStep {
  final String text;
  final bool isHighlight;

  _GuideStep({required this.text, required this.isHighlight});
}
