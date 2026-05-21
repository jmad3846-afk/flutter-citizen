import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

class RequestHistoryScreen extends StatelessWidget {
  const RequestHistoryScreen({super.key});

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
        padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Editorial Header
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: -24,
                  left: -8,
                  child: Text(
                    'RECORD',
                    style: TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.onSurface.withOpacity(0.05),
                      letterSpacing: -2.0,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('HISTORY', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: -1.0, color: AppTheme.onSurface)),
                    Container(width: 48, height: 4, color: AppTheme.primary, margin: const EdgeInsets.only(top: 16)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 48),

            // Item 1: Completed
            _buildHistoryItem(
              context,
              date: 'OCTOBER 24, 2023 • 14:22',
              title: 'Cardiac Emergency',
              status: 'COMPLETED',
              isCompleted: true,
              extraLabel: 'RESPONSE TIME',
              extraValue: '4m 12s',
            ),
            const SizedBox(height: 24),

            // Item 2: Cancelled
            _buildHistoryItem(
              context,
              date: 'OCTOBER 21, 2023 • 09:45',
              title: 'Severe Allergic Reaction',
              status: 'CANCELLED',
              isCompleted: false,
              extraLabel: 'REASON',
              extraValue: 'Resolved',
            ),
            const SizedBox(height: 24),

            // Item 3: Completed
            _buildHistoryItem(
              context,
              date: 'OCTOBER 15, 2023 • 23:10',
              title: 'Respiratory Distress',
              status: 'COMPLETED',
              isCompleted: true,
              extraLabel: 'RESPONSE TIME',
              extraValue: '6m 45s',
            ),
            const SizedBox(height: 24),

            // Item 4: Completed with Image Aspect
            Container(
              color: AppTheme.surfaceContainerLow,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('SEPTEMBER 30, 2023 • 18:30', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: const Color(0xFF5B403D).withOpacity(0.6))),
                        const SizedBox(height: 8),
                        const Text('Traffic Incident', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: -0.5, color: AppTheme.onSurface)),
                        const SizedBox(height: 8),
                        Row(
                          children: const [
                            Icon(Icons.check_circle, size: 16, color: AppTheme.tertiary),
                            SizedBox(width: 8),
                            Text('COMPLETED', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.tertiary, letterSpacing: 1.5)),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('LOCATION', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: const Color(0xFF5B403D).withOpacity(0.6))),
                                const Text('Main & 5th Avenue', style: TextStyle(fontWeight: FontWeight.w600, color: AppTheme.onSurface)),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.all(16),
                              color: AppTheme.surfaceContainerHighest,
                              child: const Icon(Icons.chevron_right),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuDs5hBfkpQmGUKJ-1f33UhEYEEVZ3qt2e_TVWnPa1qnXqcd9wyHMvsQpWo1NM2XAHTdVZalGtb765XQZQbUipn3BPDmD-1aWyifIbp3yGx8MfP7KU1yIa_eYwBHXBI4pyrId8Dsv3U1J1CVF7cpWIRfFs3ck-PCNpdg0hoBk8BmnWEHqncod-I3KXvWQtBd92X2gK9IKYJ54OFApwf8kP5qKUPwcPpukzKqvtRAbfVZoOQ6YGZr_TEMCnWOChPXAbSBJx0q2LbLwvzI',
                          fit: BoxFit.cover,
                          width: double.infinity,
                          color: Colors.grey,
                          colorBlendMode: BlendMode.saturation,
                        ),
                        Container(color: AppTheme.primary.withOpacity(0.2)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Item 5: Cancelled
            _buildHistoryItem(
              context,
              date: 'SEPTEMBER 12, 2023 • 12:00',
              title: 'Minor Laceration',
              status: 'CANCELLED',
              isCompleted: false,
              extraLabel: 'REASON',
              extraValue: 'Duplicate',
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildHistoryItem(BuildContext context, {
    required String date,
    required String title,
    required String status,
    required bool isCompleted,
    required String extraLabel,
    required String extraValue,
  }) {
    return Container(
      color: AppTheme.surfaceContainerLow,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            date,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: const Color(0xFF5B403D).withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
              color: AppTheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                isCompleted ? Icons.check_circle : Icons.cancel,
                size: 16,
                color: isCompleted ? AppTheme.tertiary : Colors.red,
              ),
              const SizedBox(width: 8),
              Text(
                status,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: isCompleted ? AppTheme.tertiary : Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    extraLabel,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      color: const Color(0xFF5B403D).withOpacity(0.6),
                    ),
                  ),
                  Text(
                    extraValue,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.onSurface,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(16),
                color: AppTheme.surfaceContainerHighest,
                child: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ],
      ),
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
              _buildNavItem(context, 'EMERGENCY', Icons.emergency_share, false, () => context.go('/')),
              _buildNavItem(context, 'HISTORY', Icons.history, true, () => context.go('/history')),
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
