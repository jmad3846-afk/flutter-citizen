import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

class EmergencyFormScreen extends StatefulWidget {
  const EmergencyFormScreen({super.key});

  @override
  State<EmergencyFormScreen> createState() => _EmergencyFormScreenState();
}

class _EmergencyFormScreenState extends State<EmergencyFormScreen> {
  String _selectedCaseType = 'EMERGENCY';

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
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
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.grey),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildSectionHeader(String letter, String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Text(
                letter,
                style: const TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  height: 1.0,
                  letterSpacing: -2.0,
                  color: Color(0x1AAFAF10), // primary/10
                ),
              ),
              Positioned(
                top: 32,
                left: 0,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildInputField(String label, String placeholder, {int maxLines = 1, TextInputType? keyboardType, Widget? suffix}) {
    return Container(
      color: AppTheme.surfaceContainerLow,
      padding: const EdgeInsets.all(4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.6,
                color: AppTheme.primary,
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  maxLines: maxLines,
                  keyboardType: keyboardType,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: placeholder,
                    hintStyle: const TextStyle(color: AppTheme.surfaceContainerHigh),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    isDense: true,
                  ),
                ),
              ),
              if (suffix != null) suffix,
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMedicalDataBox(String label, String placeholder, String unit) {
    return Container(
      color: AppTheme.surfaceContainerHighest,
      padding: const EdgeInsets.all(16),
      height: 128,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.6,
              color: AppTheme.primary,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: TextField(
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                  ),
                  decoration: InputDecoration(
                    hintText: placeholder,
                    hintStyle: const TextStyle(color: AppTheme.outlineVariant),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              Text(
                unit,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5B403D), // on-surface-variant
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCaseTypeButton(String label, IconData icon) {
    final isSelected = _selectedCaseType == label;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedCaseType = label;
          });
        },
        child: Container(
          height: 100,
          color: isSelected ? AppTheme.primary : AppTheme.surfaceContainerLow,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 36,
                color: isSelected ? Colors.white : const Color(0xFF5B403D),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                  color: isSelected ? Colors.white : const Color(0xFF5B403D),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          // Persistent Vitals Ticker
          Container(
            height: 64,
            color: AppTheme.surfaceContainerHighest,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ACTIVE PROTOCOL',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        color: AppTheme.primary.withOpacity(0.7),
                      ),
                    ),
                    const Text(
                      'REQUEST FORM',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 32),
                Container(width: 1, height: 32, color: AppTheme.outlineVariant.withOpacity(0.3)),
                const SizedBox(width: 32),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: const [
                    Text(
                      'GPS',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        color: Color(0xFF5B403D),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'SIGNAL ACQUIRED',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.tertiary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              children: [
                // SECTION A
                _buildSectionHeader('A', 'CALLER INFO'),
                const SizedBox(height: 16),
                _buildInputField('FULL NAME', 'ENTER NAME'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildInputField('RELATION', 'SELF/OTHER')),
                    const SizedBox(width: 16),
                    Expanded(child: _buildInputField('PHONE', '+1 --- --- ----', keyboardType: TextInputType.phone)),
                  ],
                ),
                const SizedBox(height: 48),

                // SECTION B
                _buildSectionHeader('B', 'PATIENT INFO'),
                const SizedBox(height: 16),
                _buildInputField('PATIENT NAME', 'LEAVE BLANK IF UNKNOWN'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildInputField('AGE', 'ESTIMATED', keyboardType: TextInputType.number)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildInputField('WEIGHT (KG)', '---', keyboardType: TextInputType.number)),
                  ],
                ),
                const SizedBox(height: 16),
                _buildInputField('MEDICAL HISTORY / ALLERGIES', 'LIST CRITICAL CONDITIONS', maxLines: 2),
                const SizedBox(height: 48),

                // SECTION C
                _buildSectionHeader('C', 'MEDICAL DATA'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildMedicalDataBox('OXYGEN (SPO2)', '--', '%')),
                    const SizedBox(width: 16),
                    Expanded(child: _buildMedicalDataBox('BP (SYSTOLIC)', '---', 'mmHg')),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildMedicalDataBox('BLOOD SUGAR', '--', 'mg/dL')),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Container(
                        color: AppTheme.surfaceContainerHighest,
                        padding: const EdgeInsets.all(16),
                        height: 128,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'CONSCIOUS',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.6,
                                color: AppTheme.primary,
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 40,
                                    decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(8)),
                                    alignment: Alignment.center,
                                    child: const Text('YES', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Container(
                                    height: 40,
                                    decoration: BoxDecoration(color: AppTheme.surfaceContainerLow, borderRadius: BorderRadius.circular(8)),
                                    alignment: Alignment.center,
                                    child: const Text('NO', style: TextStyle(color: Color(0xFF5B403D), fontWeight: FontWeight.w900, fontSize: 14)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 48),

                // SECTION D
                _buildSectionHeader('D', 'LOCATION'),
                const SizedBox(height: 16),
                Container(
                  height: 256,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: const DecorationImage(
                      image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuCj7EKBO7GyKQHc9M9XtarfqSvommxS9CjApbt4OLsnlHvf-JKt809kHDgJwxWSNYBn7-MIZg7daR6TcQSK_7b2CfitL7stIesEZs_XRQ5fv2VPI9vWKDAG3ZRSW0LsYROPR70uKWlXvAMpPPoCUGO-tMdInBrk3aDS2Dcr4d4mN-RdFIWHUsiI6SFOYr8FYUmJLAZdlAzAU2jS4ZG-PmOipVFl4kUmVmxRNKOKN-52CTOvzozaSjEZ6bSYmWKr4q9Km9S55PMcTP9g'),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(Colors.black38, BlendMode.darken),
                    ),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
                          child: const Icon(Icons.location_on, color: Colors.white),
                        ),
                      ),
                      Positioned(
                        bottom: 16,
                        left: 16,
                        right: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(4)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                '40.7128° N, 74.0060° W',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: AppTheme.primary),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                                color: AppTheme.onSurface,
                                child: const Text(
                                  'RE-SYNC GPS',
                                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2.0, color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 48),

                // SECTION E
                _buildSectionHeader('E', 'DESTINATION'),
                const SizedBox(height: 16),
                _buildInputField('HOSPITAL/DOCTOR', 'SEARCH FACILITY', suffix: const Padding(padding: EdgeInsets.only(right: 16), child: Icon(Icons.search, color: Color(0xFF5B403D)))),
                const SizedBox(height: 48),

                // SECTION F
                _buildSectionHeader('F', 'CASE TYPE'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildCaseTypeButton('EMERGENCY', Icons.emergency),
                    const SizedBox(width: 16),
                    _buildCaseTypeButton('TRANSFER', Icons.assignment),
                    const SizedBox(width: 16),
                    _buildCaseTypeButton('OTHER', Icons.more_horiz),
                  ],
                ),
                const SizedBox(height: 48),

                // SUBMIT BUTTON
                InkWell(
                  onTap: () => context.go('/status'),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    color: AppTheme.primary,
                    child: Column(
                      children: const [
                        Text(
                          'SUBMIT REQUEST',
                          style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, letterSpacing: -1.0, color: Colors.white, height: 1.0),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'IMMEDIATE DISPATCH PROTOCOL',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2.5, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface.withOpacity(0.9),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 32,
            offset: Offset(0, -4),
          ),
        ],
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
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? Colors.white : Colors.grey,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: isActive ? Colors.white : Colors.grey,
                    fontSize: 12,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
