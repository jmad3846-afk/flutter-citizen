import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

class RequestStatusScreen extends StatelessWidget {
  const RequestStatusScreen({super.key});

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.surface,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => context.pop(),
      ),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.emergency, color: AppTheme.primary, size: 28),
          const SizedBox(width: 8),
          Text(
            'CITIZEN RESCUE',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.0,
                  fontSize: 18,
                ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // CONFIRMATION MESSAGING
            const Text(
              'CONFIRMATION',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your request has been sent',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w900,
                letterSpacing: -1.0,
                color: AppTheme.onSurface,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Emergency responders have been dispatched to your GPS location. Please stay where you are and keep your phone visible.',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF5B403D), // on-surface-variant
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),

            // Tonal Card: ETA Display
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ESTIMATED ARRIVAL',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                          color: Color(0xFF5B403D),
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: const [
                          Text('05', style: TextStyle(fontSize: 64, fontWeight: FontWeight.w900, color: AppTheme.primary, height: 1.0)),
                          SizedBox(width: 8),
                          Text('MINS', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.onSurface)),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Icon(Icons.directions_bus, color: AppTheme.primary, size: 40),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(4)),
                        child: const Text('PRIORITY 1', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.white)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Action Module
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.call, color: Colors.white),
                    label: const Text('CALL AGAIN', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5, color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.cancel, color: AppTheme.onSurface),
                    label: const Text('CANCEL HELP', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5, color: AppTheme.onSurface)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.surfaceContainerHighest,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // High Visibility Status Tracker
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
                border: const Border(left: BorderSide(color: AppTheme.primary, width: 4)),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('LIVE TRACKING', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2.0, color: Color(0xFF5B403D))),
                  const SizedBox(height: 24),
                  
                  // Status Timeline
                  Stack(
                    children: [
                      // Vertical Line
                      Positioned(
                        top: 12,
                        bottom: 12,
                        left: 11,
                        child: Container(width: 2, color: AppTheme.surfaceContainerHighest),
                      ),
                      Column(
                        children: [
                          _buildTimelineStep(isCompleted: true, title: 'Waiting', subtitle: 'Request Received 14:02'),
                          const SizedBox(height: 24),
                          _buildTimelineStep(isCompleted: true, title: 'Assigned', subtitle: 'Unit 402 Responding'),
                          const SizedBox(height: 24),
                          _buildTimelineStep(isCompleted: false, title: 'On the way', subtitle: 'ACTIVE • INTERCEPT IN 05:00', isActive: true),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Case Details Widget
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('INCIDENT SUMMARY', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2.0, color: Color(0xFF5B403D))),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('CASE ID', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF5B403D))),
                            Text('#RES-99201', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('TYPE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF5B403D))),
                            Text('MEDICAL', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppTheme.primary)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('LOCATION', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF5B403D))),
                  const Text('4522 Medical District Blvd, Floor 4', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900)),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Map Contextual Section
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 200,
                color: AppTheme.surfaceContainer,
                child: Stack(
                  children: [
                    Image.network(
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuA840kOu3SFV7nmFXNPRX503z6FgRif12k8Wrmjw-0wR3Yb_JJFSgFu0v9twwnv19YiOgb0Y0TXkTo1nrTd3VwupoPkj9WD4XXTIb0o-zosTroMgPh1g35NgoG5o9YomxGTyIG5MDRYqKksunegmgtvxM5AtJkTjcixU-2kJ9dXzpP0FQe7wREf2orniTx5NdZfQHyVYp1OjGJso23O1vFb2aVAySolOFFoW9RK8GFqXXQ1CCbmCx8qRpUvepnbtHH1t-nOCk1b1bxn',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      color: Colors.white.withOpacity(0.8),
                      colorBlendMode: BlendMode.dstIn,
                    ),
                    Positioned(
                      bottom: 16,
                      left: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)]),
                        child: Row(
                          children: [
                            Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle)),
                            const SizedBox(width: 8),
                            const Text('LIVE UNIT GPS ACTIVE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildTimelineStep({required bool isCompleted, required String title, required String subtitle, bool isActive = false}) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isCompleted ? AppTheme.tertiary : (isActive ? AppTheme.secondaryContainer : AppTheme.surfaceContainerHighest),
            shape: BoxShape.circle,
            border: isActive ? Border.all(color: AppTheme.secondaryContainer.withOpacity(0.5), width: 4) : null,
          ),
          child: isCompleted ? const Icon(Icons.check, color: Colors.white, size: 16) : (isActive ? Center(child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppTheme.secondary, shape: BoxShape.circle))) : null),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title.toUpperCase(), style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: isCompleted ? AppTheme.tertiary : AppTheme.onSurface)),
            Text(subtitle, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF5B403D))),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface.withOpacity(0.9),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 32, offset: Offset(0, -4))],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(context, 'EMERGENCY', Icons.emergency_share, true, () => context.go('/')),
              _buildNavItem(context, 'HISTORY', Icons.history, false, () => context.go('/history')),
              _buildNavItem(context, 'PROFILE', Icons.person_outline, false, () => context.go('/profile')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, String label, IconData icon, bool isActive, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(color: isActive ? AppTheme.primaryContainer : Colors.transparent, borderRadius: BorderRadius.circular(6)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isActive ? Colors.white : Colors.grey),
            const SizedBox(height: 4),
            Text(label, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: isActive ? Colors.white : Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

// Extension to add uppercase if needed simply, or we can just modify the text
extension TextExtension on Text {
  Text get toUpperCase {
    if (data != null) {
      return Text(data!.toUpperCase(), style: style, key: key);
    }
    return this;
  }
}
