import 'package:flutter/material.dart';

/// Flutter conversion of the "ServicePro | New Request" HTML/Tailwind page.
class NewRequestScreen extends StatefulWidget {
  const NewRequestScreen({super.key});

  // ---- Color tokens ----
  static const Color background = Color(0xFF111316);
  static const Color surfaceContainer = Color(0xFF1E2023);
  static const Color surfaceContainerLow = Color(0xFF1A1C1F);
  static const Color surfaceContainerLowest = Color(0xFF0C0E11);
  static const Color surfaceContainerHighest = Color(0xFF333538);
  static const Color surfaceVariant = Color(0xFF333538);
  static const Color outlineVariant = Color(0xFF3A494A);
  static const Color onSurface = Color(0xFFE2E2E6);
  static const Color onSurfaceVariant = Color(0xFFB9CACA);
  static const Color surfaceTint = Color(0xFF00DCE5);
  static const Color onPrimary = Color(0xFF003739);
  static const Color secondaryContainer = Color(0xFF044F52);
  static const Color onSecondaryContainer = Color(0xFF83BFC3);

  static const double mobileBreakpoint = 768;

  @override
  State<NewRequestScreen> createState() => _NewRequestScreenState();
}

class _NewRequestScreenState extends State<NewRequestScreen> {
  static const _categories = [
    'Electrical Repair',
    'Plumbing Maintenance',
    'HVAC Inspection',
    'General Engineering',
  ];
  static const _priorities = ['Low', 'Standard', 'Urgent'];

  String _category = _categories.first;
  String _priority = 'Standard';
  bool _submitting = false;

  final _descController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController(
    text: '245 Market St, San Francisco, CA',
  );

  @override
  void dispose() {
    _descController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    setState(() => _submitting = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() => _submitting = false);
    _showSuccessModal();
  }

  void _showSuccessModal() {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: NewRequestScreen.background.withOpacity(0.6),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
      transitionBuilder: (context, anim, secondaryAnim, child) {
        return Opacity(
          opacity: anim.value,
          child: BackdropFilter(
            filter:
                ColorFilter.mode(Colors.transparent, BlendMode.dst)
                    as dynamic, // no-op placeholder, see note below
            child: Center(
              child: _SuccessModal(onReturn: () => Navigator.of(context).pop()),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NewRequestScreen.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop =
              constraints.maxWidth >= NewRequestScreen.mobileBreakpoint;
          return Column(
            children: [
              _TopAppBar(isDesktop: isDesktop),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? 32 : 16,
                    vertical: 24,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 896),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Create Service Request',
                            style: TextStyle(
                              fontSize: isDesktop ? 32 : 24,
                              fontWeight: FontWeight.w600,
                              color: NewRequestScreen.onSurface,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Fill in the details below to dispatch a technician to your location.',
                            style: TextStyle(
                              fontSize: 16,
                              color: NewRequestScreen.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 24),
                          isDesktop
                              ? IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Expanded(
                                        flex: 7,
                                        child: _buildLeftColumn(),
                                      ),
                                      const SizedBox(width: 24),
                                      Expanded(
                                        flex: 5,
                                        child: _buildRightColumn(),
                                      ),
                                    ],
                                  ),
                                )
                              : Column(
                                  children: [
                                    _buildLeftColumn(),
                                    const SizedBox(height: 24),
                                    _buildRightColumn(),
                                  ],
                                ),
                          if (!isDesktop) const SizedBox(height: 80),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: Builder(
        builder: (context) {
          final width = MediaQuery.of(context).size.width;
          if (width >= NewRequestScreen.mobileBreakpoint) {
            return const SizedBox.shrink();
          }
          return const _BottomNavBar();
        },
      ),
    );
  }

  Widget _buildLeftColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Job details card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: NewRequestScreen.surfaceContainer,
            border: Border.all(color: NewRequestScreen.outlineVariant),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _FieldLabel('SERVICE CATEGORY'),
              const SizedBox(height: 8),
              _StyledDropdown(
                value: _category,
                items: _categories,
                onChanged: (v) => setState(() => _category = v!),
              ),
              const SizedBox(height: 16),
              _FieldLabel('DESCRIPTION OF ISSUE'),
              const SizedBox(height: 8),
              _StyledTextField(
                controller: _descController,
                hint: 'Briefly describe the problem...',
                maxLines: 4,
              ),
              const SizedBox(height: 16),
              _FieldLabel('PRIORITY LEVEL'),
              const SizedBox(height: 8),
              Row(
                children: _priorities.map((p) {
                  final selected = p == _priority;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: p != _priorities.last ? 8 : 0,
                      ),
                      child: _PriorityButton(
                        label: p,
                        selected: selected,
                        onTap: () => setState(() => _priority = p),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Contact details card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: NewRequestScreen.surfaceContainer,
            border: Border.all(color: NewRequestScreen.outlineVariant),
            borderRadius: BorderRadius.circular(12),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final narrow = constraints.maxWidth < 420;
              final nameField = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _FieldLabel('CONTACT NAME'),
                  const SizedBox(height: 8),
                  _StyledTextField(
                    controller: _nameController,
                    hint: 'John Doe',
                  ),
                ],
              );
              final phoneField = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _FieldLabel('PHONE NUMBER'),
                  const SizedBox(height: 8),
                  _StyledTextField(
                    controller: _phoneController,
                    hint: '+1 (555) 000-0000',
                    keyboardType: TextInputType.phone,
                  ),
                ],
              );
              if (narrow) {
                return Column(
                  children: [nameField, const SizedBox(height: 16), phoneField],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: nameField),
                  const SizedBox(width: 16),
                  Expanded(child: phoneField),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRightColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Map preview card
        Container(
          decoration: BoxDecoration(
            color: NewRequestScreen.surfaceContainer,
            border: Border.all(color: NewRequestScreen.outlineVariant),
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 220,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuBMu6rIzojDlCOWCeXoUZAVQNnl0-lNLXjduKw-iydk7FTD4uXNV5ZGT3G6hejUqyBQme5HDuRKHznST9mWHgwR_Evj8JNxH9a2H423TDjvQd8Y73gxnl8pnxfEdfLgSdt129jxWCvf2BG3oMvhhTtGG8_MtZET8i_5VS-S7BunZfieDqIBqcEgKR0hqZ55s111CSv5XuG92SO1KISF6dOkga_-3fG08H8fwUW2KBQdFWe1R6dcPJaOap5ZBQ_F7MCqBJucUaenv0g9',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: NewRequestScreen.surfaceContainerLow,
                      ),
                    ),
                    Positioned(
                      top: 16,
                      left: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: NewRequestScreen.background.withOpacity(0.8),
                          border: Border.all(
                            color: NewRequestScreen.outlineVariant,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.location_on,
                              color: NewRequestScreen.surfaceTint,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Mission District, SF',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: NewRequestScreen.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: NewRequestScreen.outlineVariant),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _FieldLabel('STREET ADDRESS'),
                    const SizedBox(height: 8),
                    _StyledTextField(
                      controller: _addressController,
                      fillColor: NewRequestScreen.surfaceContainerLowest,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Submit
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _submitting ? null : _handleSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: NewRequestScreen.surfaceTint,
              foregroundColor: NewRequestScreen.onPrimary,
              disabledBackgroundColor: NewRequestScreen.surfaceTint.withOpacity(
                0.6,
              ),
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: _submitting
                ? const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: NewRequestScreen.onPrimary,
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(
                        'Processing...',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Submit Request',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 12),
                      Icon(Icons.send, size: 20),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 16),
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(
              fontSize: 12,
              color: NewRequestScreen.onSurfaceVariant,
            ),
            children: [
              TextSpan(text: 'Estimated response time: '),
              TextSpan(
                text: '15 - 30 mins',
                style: TextStyle(
                  color: NewRequestScreen.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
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
      decoration: const BoxDecoration(
        color: NewRequestScreen.background,
        border: Border(
          bottom: BorderSide(color: NewRequestScreen.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back,
              color: NewRequestScreen.surfaceTint,
            ),
          ),
          const SizedBox(width: 4),
          const Text(
            'ServicePro',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: NewRequestScreen.surfaceTint,
            ),
          ),
          const Spacer(),
          if (isDesktop) ...[
            _NavText('Jobs'),
            const SizedBox(width: 24),
            _NavText('Map'),
            const SizedBox(width: 24),
            _NavText('Status'),
            const SizedBox(width: 24),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: NewRequestScreen.secondaryContainer,
              ),
              child: const Icon(
                Icons.person,
                color: NewRequestScreen.onSecondaryContainer,
                size: 16,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _NavText extends StatelessWidget {
  final String label;
  const _NavText(this.label);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: NewRequestScreen.onSurfaceVariant,
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Form helper widgets
// ----------------------------------------------------------------------
class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          color: NewRequestScreen.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _StyledDropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _StyledDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: NewRequestScreen.surfaceContainerLow,
        border: Border.all(color: NewRequestScreen.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          dropdownColor: NewRequestScreen.surfaceContainerLow,
          icon: const Icon(
            Icons.expand_more,
            color: NewRequestScreen.onSurfaceVariant,
          ),
          style: const TextStyle(
            color: NewRequestScreen.onSurface,
            fontSize: 16,
          ),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _StyledTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? hint;
  final int maxLines;
  final TextInputType? keyboardType;
  final Color? fillColor;

  const _StyledTextField({
    required this.controller,
    this.hint,
    this.maxLines = 1,
    this.keyboardType,
    this.fillColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: const TextStyle(color: NewRequestScreen.onSurface, fontSize: 16),
      cursorColor: NewRequestScreen.surfaceTint,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: NewRequestScreen.outlineVariant),
        filled: true,
        fillColor: fillColor ?? NewRequestScreen.surfaceContainerLow,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: NewRequestScreen.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: NewRequestScreen.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: NewRequestScreen.surfaceTint),
        ),
      ),
    );
  }
}

class _PriorityButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PriorityButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? NewRequestScreen.secondaryContainer
                : NewRequestScreen.surfaceContainerLow,
            border: Border.all(
              color: selected
                  ? NewRequestScreen.surfaceTint
                  : NewRequestScreen.outlineVariant,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: selected
                  ? NewRequestScreen.onSecondaryContainer
                  : NewRequestScreen.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Success modal
// ----------------------------------------------------------------------
class _SuccessModal extends StatelessWidget {
  final VoidCallback onReturn;
  const _SuccessModal({required this.onReturn});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      constraints: const BoxConstraints(maxWidth: 384),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: NewRequestScreen.surfaceContainerHighest,
        border: Border.all(color: NewRequestScreen.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: NewRequestScreen.surfaceTint,
            ),
            child: const Icon(
              Icons.check_circle,
              color: NewRequestScreen.onPrimary,
              size: 32,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Request Sent',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: NewRequestScreen.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'A technician has been assigned to your case and is reviewing the details.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: NewRequestScreen.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onReturn,
              style: ElevatedButton.styleFrom(
                backgroundColor: NewRequestScreen.secondaryContainer,
                foregroundColor: NewRequestScreen.onSecondaryContainer,
                padding: const EdgeInsets.symmetric(vertical: 14),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Return to Jobs',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Bottom nav (mobile only) — "Status" shown active per original markup
// ----------------------------------------------------------------------
class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: NewRequestScreen.surfaceContainer,
        border: Border(top: BorderSide(color: NewRequestScreen.outlineVariant)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(icon: Icons.assignment, label: 'Jobs'),
          _NavItem(icon: Icons.map, label: 'Map'),
          _NavItem(icon: Icons.add_circle, label: 'Status', active: true),
          _NavItem(icon: Icons.person, label: 'Profile'),
        ],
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
        ? NewRequestScreen.onSecondaryContainer
        : NewRequestScreen.onSurfaceVariant;

    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: active
              ? NewRequestScreen.secondaryContainer
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(fontSize: 12, color: color)),
          ],
        ),
      ),
    );
  }
}
