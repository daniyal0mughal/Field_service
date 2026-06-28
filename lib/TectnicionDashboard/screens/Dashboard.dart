import 'package:flutter/material.dart';

/// Flutter conversion of the ServicePro "Jobs" dashboard screen (mobile).
class ServiceProJobsScreen extends StatelessWidget {
  const ServiceProJobsScreen({super.key});

  // ---- Color tokens ----
  static const Color background = Color(0xFF0E1013);
  static const Color surfaceContainer = Color(0xFF1A1D21);
  static const Color outlineVariant = Color(0xFF2A2D31);
  static const Color onSurface = Color(0xFFEDEDEF);
  static const Color onSurfaceVariant = Color(0xFF9AA3A6);
  static const Color accent = Color(0xFF1FD8E0); // cyan
  static const Color onAccent = Color(0xFF003739);
  static const Color warning = Color(0xFFE7B84B); // amber
  static const Color danger = Color(0xFFFF8A80); // soft red

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const _TopAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome back, Marcus',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: onSurface,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'You have 4 assigned jobs for today across the metropolitan area.',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.4,
                        color: onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const _AssignedJobsCard(),
                    const SizedBox(height: 20),
                    const _DailyStatusCard(),
                    const SizedBox(height: 20),
                    const _PendingReviewCard(),
                    const SizedBox(height: 20),
                    const _ActiveProtocolsCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

// ----------------------------------------------------------------------
// Top App Bar
// ----------------------------------------------------------------------
class _TopAppBar extends StatelessWidget {
  const _TopAppBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: ServiceProJobsScreen.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.engineering,
            color: ServiceProJobsScreen.accent,
            size: 26,
          ),
          const SizedBox(width: 8),
          const Text(
            'ServicePro',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: ServiceProJobsScreen.accent,
            ),
          ),
          const Spacer(),
          Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(
                Icons.notifications_none,
                color: ServiceProJobsScreen.onSurface,
                size: 24,
              ),
              Positioned(
                top: -1,
                right: -1,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.redAccent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: ServiceProJobsScreen.outlineVariant),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.network(
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.person,
                color: ServiceProJobsScreen.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Assigned Jobs Card
// ----------------------------------------------------------------------
class _AssignedJobsCard extends StatelessWidget {
  const _AssignedJobsCard();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _SectionLabel('ASSIGNED JOBS'),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: ServiceProJobsScreen.accent,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  '4 ACTIVE',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: ServiceProJobsScreen.onAccent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _JobTile(
            icon: Icons.precision_manufacturing,
            title: 'HVAC Calibration - Tower B',
            subtitle: '09:30 AM • Commercial District',
          ),
          const SizedBox(height: 12),
          const _JobTile(
            icon: Icons.dns,
            title: 'Network Switch Replacement',
            subtitle: '11:45 AM • Tech Park North',
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: ServiceProJobsScreen.accent,
                foregroundColor: ServiceProJobsScreen.onAccent,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'View All Assignments',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: ServiceProJobsScreen.accent,
                foregroundColor: ServiceProJobsScreen.onAccent,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Get Job',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JobTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _JobTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: ServiceProJobsScreen.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: ServiceProJobsScreen.accent, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: ServiceProJobsScreen.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: ServiceProJobsScreen.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: ServiceProJobsScreen.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Daily Status Card
// ----------------------------------------------------------------------
class _DailyStatusCard extends StatelessWidget {
  const _DailyStatusCard();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionLabel('DAILY STATUS'),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              const Text(
                '88%',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: ServiceProJobsScreen.accent,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Efficiency',
                style: TextStyle(
                  fontSize: 16,
                  color: ServiceProJobsScreen.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: SizedBox(
              height: 8,
              child: Stack(
                children: [
                  Container(color: ServiceProJobsScreen.outlineVariant),
                  FractionallySizedBox(
                    widthFactor: 0.88,
                    child: Container(color: ServiceProJobsScreen.accent),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Pending Review Card
// ----------------------------------------------------------------------
class _PendingReviewCard extends StatelessWidget {
  const _PendingReviewCard();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionLabel('PENDING REVIEW'),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Text(
                  '02',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: ServiceProJobsScreen.onSurface,
                  ),
                ),
              ),
              _StackedAvatarIcon(icon: Icons.description, offset: 0),
              _StackedAvatarIcon(icon: Icons.description, offset: -14),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Required by end of shift',
            style: TextStyle(
              fontSize: 14,
              color: ServiceProJobsScreen.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _StackedAvatarIcon extends StatelessWidget {
  final IconData icon;
  final double offset;
  const _StackedAvatarIcon({required this.icon, required this.offset});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(offset, 0),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: ServiceProJobsScreen.outlineVariant,
          border: Border.all(color: ServiceProJobsScreen.background, width: 2),
        ),
        child: Icon(
          icon,
          size: 16,
          color: ServiceProJobsScreen.onSurfaceVariant,
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Active Protocols Card
// ----------------------------------------------------------------------
class _ActiveProtocolsCard extends StatelessWidget {
  const _ActiveProtocolsCard();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _SectionLabel('ACTIVE PROTOCOLS'),
              Row(
                children: const [
                  Icon(
                    Icons.filter_list,
                    size: 18,
                    color: ServiceProJobsScreen.accent,
                  ),
                  SizedBox(width: 4),
                  Text(
                    'Filter',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ServiceProJobsScreen.accent,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Row(
            children: [
              Expanded(
                flex: 4,
                child: Text(
                  'PROTOCOL NAME',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: ServiceProJobsScreen.onSurface,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  'LEVEL',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: ServiceProJobsScreen.onSurface,
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: Text(
                  'STATUS',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: ServiceProJobsScreen.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: ServiceProJobsScreen.outlineVariant, height: 1),
          const _ProtocolRow(
            name: 'Thermal Safety Check',
            level: 'Priority A',
            status: 'Mandatory',
            statusColor: ServiceProJobsScreen.accent,
          ),
          const Divider(color: ServiceProJobsScreen.outlineVariant, height: 1),
          const _ProtocolRow(
            name: 'Data Integrity Sync',
            level: 'Standard',
            status: 'Ongoing',
            statusColor: ServiceProJobsScreen.warning,
          ),
          const Divider(color: ServiceProJobsScreen.outlineVariant, height: 1),
          const _ProtocolRow(
            name: 'Power Cycle Validation',
            level: 'Critical',
            status: 'Attention',
            statusColor: ServiceProJobsScreen.danger,
          ),
        ],
      ),
    );
  }
}

class _ProtocolRow extends StatelessWidget {
  final String name;
  final String level;
  final String status;
  final Color statusColor;

  const _ProtocolRow({
    required this.name,
    required this.level,
    required this.status,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 15,
                color: ServiceProJobsScreen.onSurface,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: ServiceProJobsScreen.outlineVariant,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  level,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: ServiceProJobsScreen.onSurface,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Row(
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: statusColor,
                  ),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    status,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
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

// ----------------------------------------------------------------------
// Shared section card + label
// ----------------------------------------------------------------------
class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ServiceProJobsScreen.surfaceContainer,
        border: Border.all(color: ServiceProJobsScreen.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.bold,
        letterSpacing: 1,
        color: ServiceProJobsScreen.onSurfaceVariant,
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Bottom Navigation Bar
// ----------------------------------------------------------------------
class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: const BoxDecoration(
        color: ServiceProJobsScreen.background,
        border: Border(
          top: BorderSide(color: ServiceProJobsScreen.outlineVariant),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            _NavItem(icon: Icons.assignment, label: 'Jobs', active: true),
            _NavItem(icon: Icons.map, label: 'Map'),
            _NavItem(icon: Icons.sync_alt, label: 'Status'),
            _NavItem(icon: Icons.person, label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = active
        ? ServiceProJobsScreen.onAccent
        : ServiceProJobsScreen.onSurfaceVariant;

    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: active ? ServiceProJobsScreen.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
