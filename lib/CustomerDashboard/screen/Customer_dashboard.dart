import 'package:flutter/material.dart';
import 'package:field_service/CustomerDashboard/screen/Customer_dashboard.dart';
import 'package:field_service/NewRequest/Screen/newRequest.dart';

/// Flutter conversion of the "ServicePro - Customer Dashboard" HTML/Tailwind page.
///
/// Drop `ServiceProDashboard` in as a screen. It's responsive: shows a
/// bottom nav bar on narrow (mobile) widths and a horizontal nav in the
/// app bar on wide (desktop/tablet) widths, matching the original
/// `md:hidden` / `hidden md:flex` breakpoints (768px).
class ServiceProDashboard extends StatelessWidget {
  const ServiceProDashboard({super.key});

  // ---- Color tokens (from the Material color scheme in the HTML) ----
  static const Color background = Color(0xFF111316);
  static const Color surfaceContainer = Color(0xFF1E2023);
  static const Color surfaceContainerLow = Color(0xFF1A1C1F);
  static const Color surfaceContainerHigh = Color(0xFF282A2D);
  static const Color surfaceContainerHighest = Color(0xFF333538);
  static const Color outlineVariant = Color(0xFF3A494A);
  static const Color onSurface = Color(0xFFE2E2E6);
  static const Color onSurfaceVariant = Color(0xFFB9CACA);
  static const Color surfaceTint = Color(0xFF00DCE5); // primary accent
  static const Color onPrimary = Color(0xFF003739);
  static const Color error = Color(0xFFFFB4AB);
  static const Color errorBg = Color(0xFF3D1A1C);
  static const Color tertiaryFixedDim = Color(0xFFE7C427); // yellow
  static const Color tertiaryBg = Color(0xFF3B3200);
  static const Color secondaryContainer = Color(0xFF044F52);
  static const Color onSecondaryContainer = Color(0xFF83BFC3);

  static const double mobileBreakpoint = 768;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: background,
        body: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= mobileBreakpoint;
            return Column(
              children: [
                _TopAppBar(isDesktop: isDesktop),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: isDesktop ? 32 : 16,
                      vertical: 24,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1200),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _WelcomeSection(isDesktop: isDesktop),
                          const SizedBox(height: 40),
                          _QuickCategories(isDesktop: isDesktop),
                          const SizedBox(height: 40),
                          const _MyRequestsSection(),
                          const SizedBox(height: 40),
                          const _PremierBanner(),
                          if (!isDesktop) const SizedBox(height: 80),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        bottomNavigationBar: LayoutBuilder(
          builder: (context, constraints) {
            // Re-check width via MediaQuery since bottomNavigationBar isn't
            // inside the LayoutBuilder above.
            final width = MediaQuery.of(context).size.width;
            if (width >= mobileBreakpoint) return const SizedBox.shrink();
            return const _BottomNavBar();
          },
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Top App Bar
// ----------------------------------------------------------------------
class _TopAppBar extends StatelessWidget {
  final bool isDesktop;
  const _TopAppBar({required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 32 : 16),
      decoration: BoxDecoration(
        color: ServiceProDashboard.background,
        border: const Border(
          bottom: BorderSide(color: ServiceProDashboard.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.engineering,
            color: ServiceProDashboard.surfaceTint,
            size: 24,
          ),
          const SizedBox(width: 12),
          const Text(
            'ServicePro',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: ServiceProDashboard.surfaceTint,
            ),
          ),
          const Spacer(),
          if (isDesktop) ...[
            _NavLink(label: 'Jobs', active: true),
            const SizedBox(width: 8),
            _NavLink(label: 'Map'),
            const SizedBox(width: 8),
            _NavLink(label: 'Status'),
            const SizedBox(width: 24),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: ServiceProDashboard.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAXkkbdTzFjqEPCqnK19jJ6kbZVsDenxwDsRUmgywMfu4XDTrKygGHeYWqfc9F6aW6ugWdeU0XVRchiebbx1D3EayN0DxrAv1RzqFymzexXMHSdk3DVkfpR-6JZZ1Kxp2ZA1TTKz4CjokNCEhFsD_BywAOs4YCFtXYK2wTChoHTOYyQoKLCxLFEDygaktj_2QoHJBjPZxD-IXBCt90xg5dxxnFRhOWh8niMrtZWXDoSoBvNiFAfzKa-7QG-G7P99fGahZX2yuItCLtl',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.person,
                  color: ServiceProDashboard.onSurfaceVariant,
                ),
              ),
            ),
          ] else
            IconButton(
              icon: const Icon(
                Icons.menu,
                color: ServiceProDashboard.onSurfaceVariant,
              ),
              onPressed: () {},
            ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final bool active;
  const _NavLink({required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: active
                ? ServiceProDashboard.surfaceTint
                : ServiceProDashboard.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Welcome Section
// ----------------------------------------------------------------------
class _WelcomeSection extends StatelessWidget {
  final bool isDesktop;
  const _WelcomeSection({required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    final greeting = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Hello, Michael',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: ServiceProDashboard.onSurface,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Manage your ongoing requests and report new issues seamlessly.',
          style: TextStyle(
            fontSize: 16,
            color: ServiceProDashboard.onSurfaceVariant,
          ),
        ),
      ],
    );

    final reportButton = SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const NewRequestScreen()));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: ServiceProDashboard.surfaceTint,
          foregroundColor: ServiceProDashboard.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 6,
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.warning_amber_rounded, size: 22),
            SizedBox(width: 12),
            Text(
              'Report a Problem',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(flex: 8, child: greeting),
          const SizedBox(width: 24),
          Expanded(flex: 4, child: reportButton),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [greeting, const SizedBox(height: 24), reportButton],
    );
  }
}

// ----------------------------------------------------------------------
// Quick Categories (bento grid)
// ----------------------------------------------------------------------
class _QuickCategories extends StatelessWidget {
  final bool isDesktop;
  const _QuickCategories({required this.isDesktop});

  static const _items = [
    (
      icon: Icons.plumbing,
      title: 'Plumbing',
      subtitle: 'Leaks, blocks, & pipes',
    ),
    (
      icon: Icons.electrical_services,
      title: 'Electrical',
      subtitle: 'Wiring, lights, & power',
    ),
    (icon: Icons.ac_unit, title: 'HVAC', subtitle: 'Heating & cooling'),
    (icon: Icons.more_horiz, title: 'Other', subtitle: 'General maintenance'),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: isDesktop ? 4 : 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 24,
      crossAxisSpacing: 24,
      childAspectRatio: isDesktop ? 1.3 : 1.1,
      children: _items
          .map(
            (item) => _CategoryCard(
              icon: item.icon,
              title: item.title,
              subtitle: item.subtitle,
            ),
          )
          .toList(),
    );
  }
}

class _CategoryCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _CategoryCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard> {
  bool _hover = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: () {},
        child: AnimatedScale(
          scale: _pressed ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _hover
                  ? ServiceProDashboard.surfaceContainerHigh
                  : ServiceProDashboard.surfaceContainer,
              border: Border.all(color: ServiceProDashboard.outlineVariant),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedScale(
                  scale: _hover ? 1.1 : 1.0,
                  duration: const Duration(milliseconds: 150),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: ServiceProDashboard.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      widget.icon,
                      color: ServiceProDashboard.surfaceTint,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ServiceProDashboard.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: ServiceProDashboard.onSurfaceVariant,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// My Requests Section
// ----------------------------------------------------------------------
class _MyRequestsSection extends StatelessWidget {
  const _MyRequestsSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ServiceProDashboard.surfaceContainer,
        border: Border.all(color: ServiceProDashboard.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: ServiceProDashboard.outlineVariant),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'My Requests',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: ServiceProDashboard.onSurface,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'View All',
                    style: TextStyle(
                      color: ServiceProDashboard.surfaceTint,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const _RequestItem(
            icon: Icons.water_damage,
            iconColor: ServiceProDashboard.error,
            iconBg: ServiceProDashboard.errorBg,
            iconBorder: ServiceProDashboard.error,
            title: 'Main Pipe Leakage - Kitchen',
            subtitle: 'Ticket #SP-8821 • Reported 2 hours ago',
            statusLabel: 'Urgent Status',
            statusColor: ServiceProDashboard.error,
            statusBg: ServiceProDashboard.errorBg,
            statusBorder: ServiceProDashboard.error,
            footerText: 'Technician arriving in 15m',
          ),
          Divider(
            height: 1,
            color: ServiceProDashboard.outlineVariant.withOpacity(1),
          ),
          const _RequestItem(
            icon: Icons.lightbulb,
            iconColor: ServiceProDashboard.tertiaryFixedDim,
            iconBg: ServiceProDashboard.tertiaryBg,
            iconBorder: ServiceProDashboard.tertiaryFixedDim,
            title: 'Ceiling Light Replacement',
            subtitle: 'Ticket #SP-8790 • Reported yesterday',
            statusLabel: 'Scheduled',
            statusColor: ServiceProDashboard.tertiaryFixedDim,
            statusBg: ServiceProDashboard.tertiaryBg,
            statusBorder: ServiceProDashboard.tertiaryFixedDim,
            footerText: 'Tue, Oct 24 • 10:00 AM',
          ),
          Divider(
            height: 1,
            color: ServiceProDashboard.outlineVariant.withOpacity(1),
          ),
          const _RequestItem(
            icon: Icons.check_circle,
            iconColor: ServiceProDashboard.surfaceTint,
            iconBg: ServiceProDashboard.secondaryContainer,
            iconBorder: ServiceProDashboard.surfaceTint,
            title: 'HVAC Seasonal Inspection',
            subtitle: 'Ticket #SP-8655 • Completed 3 days ago',
            statusLabel: 'Completed',
            statusColor: ServiceProDashboard.surfaceTint,
            statusBg: ServiceProDashboard.secondaryContainer,
            statusBorder: ServiceProDashboard.surfaceTint,
            footerText: 'Feedback requested',
          ),
        ],
      ),
    );
  }
}

class _RequestItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final Color iconBorder;
  final String title;
  final String subtitle;
  final String statusLabel;
  final Color statusColor;
  final Color statusBg;
  final Color statusBorder;
  final String footerText;

  const _RequestItem({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.iconBorder,
    required this.title,
    required this.subtitle,
    required this.statusLabel,
    required this.statusColor,
    required this.statusBg,
    required this.statusBorder,
    required this.footerText,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      hoverColor: ServiceProDashboard.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isNarrow = constraints.maxWidth < 500;
            final leading = Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: iconBg,
                    border: Border.all(color: iconBorder),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: ServiceProDashboard.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 14,
                          color: ServiceProDashboard.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );

            final trailing = Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  crossAxisAlignment: isNarrow
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusBg,
                        border: Border.all(color: statusBorder),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: statusColor,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            statusLabel,
                            style: TextStyle(
                              fontSize: 12,
                              color: statusColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      footerText,
                      style: const TextStyle(
                        fontSize: 12,
                        color: ServiceProDashboard.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 24),
                const Icon(
                  Icons.chevron_right,
                  color: ServiceProDashboard.onSurfaceVariant,
                ),
              ],
            );

            if (isNarrow) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [leading, const SizedBox(height: 16), trailing],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: leading),
                trailing,
              ],
            );
          },
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Premier Banner
// ----------------------------------------------------------------------
class _PremierBanner extends StatelessWidget {
  const _PremierBanner();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 192,
        decoration: BoxDecoration(
          border: Border.all(color: ServiceProDashboard.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuD--tuV-ftPZXtWpYXjdkadeWEAf67BzdwwApSmrJsKlEvzXzA3VNGwKmakUIRzu42VbIBXEwp-yQidG3Cjzqk33E6eILCGX9qFMUX8JBPzmu2gB9qI6uwV5pdEIo1HIiwyP8o-VAWUioLYHvZeK0ltjTaQvEuqKcc53ZtXljCho9JDpuM-GddpXxKa0W2Vy44yusrtEzGuRwy9pY7MoTtwWP6NT8BuJqrU7yJDDvaLo9AvInKUsyFuyr-qHSumpS4Tk3pmoYO2xp-p',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(color: ServiceProDashboard.surfaceContainerHigh),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    ServiceProDashboard.background,
                    ServiceProDashboard.background.withOpacity(0.6),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Upgrade to Premier',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: ServiceProDashboard.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: const Text(
                      'Get priority dispatch and 24/7 emergency response for all your property needs.',
                      style: TextStyle(
                        fontSize: 14,
                        color: ServiceProDashboard.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ServiceProDashboard.surfaceTint,
                      side: const BorderSide(
                        color: ServiceProDashboard.surfaceTint,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Learn More',
                      style: TextStyle(fontWeight: FontWeight.w600),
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
}

// ----------------------------------------------------------------------
// Bottom Navigation Bar (mobile only)
// ----------------------------------------------------------------------
class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: ServiceProDashboard.surfaceContainer,
        border: Border(
          top: BorderSide(color: ServiceProDashboard.outlineVariant),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(icon: Icons.assignment, label: 'Jobs', active: true),
          _NavItem(icon: Icons.map, label: 'Map'),
          _NavItem(icon: Icons.sync_alt, label: 'Status'),
          _NavItem(icon: Icons.person, label: 'Profile'),
        ],
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool active;
  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.active
        ? ServiceProDashboard.onSecondaryContainer
        : ServiceProDashboard.onSurfaceVariant;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {},
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: widget.active
                ? ServiceProDashboard.secondaryContainer
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, color: color, size: 22),
              const SizedBox(height: 2),
              Text(widget.label, style: TextStyle(fontSize: 12, color: color)),
            ],
          ),
        ),
      ),
    );
  }
}
