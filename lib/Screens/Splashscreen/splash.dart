import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

/// Flutter conversion of the "Flux Service" animated loading screen.
///
/// Drop `FluxLoadingScreen` into your app as the splash/init screen.
/// It animates a progress bar from 0-100%, cycles through status text,
/// and shows a glowing pulsing bolt icon with subtle float + parallax.
class FluxLoadingScreen extends StatefulWidget {
  final VoidCallback? onComplete;

  const FluxLoadingScreen({super.key, this.onComplete});

  @override
  State<FluxLoadingScreen> createState() => _FluxLoadingScreenState();
}

class _FluxLoadingScreenState extends State<FluxLoadingScreen>
    with TickerProviderStateMixin {
  // Color palette (from the original Material color tokens)
  static const Color primaryFixedDim = Color(0xFF00DCE5);
  static const Color surfaceDim = Color(0xFF131313);
  static const Color onSurfaceVariant = Color(0xFFB9CACA);
  static const Color background = Color(0xFF050505);

  static const List<String> _statuses = [
    'ESTABLISHING SECURE UPLINK...',
    'SYNCING ASSET INVENTORY...',
    'LOADING FIELD SCHEMATICS...',
    'OPTIMIZING GRID MESH...',
    'FINALIZING INTERFACE LAYER...',
    'SYSTEM READY',
  ];

  late AnimationController _progressController;
  late AnimationController _glowController;
  late AnimationController _floatController;
  late AnimationController _scanController;
  late AnimationController _fadeOutController;

  double _progress = 0; // 0-100
  Offset _parallax = Offset.zero;

  @override
  void initState() {
    super.initState();

    // Progress bar: ~5s with a little jitter, like the JS setInterval version.
    _progressController =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 5000),
        )..addListener(() {
          setState(() {
            // jitter similar to + Math.random()*0.5 per tick in the original
            _progress = (_progressController.value * 100).clamp(0, 100);
          });
        });

    _progressController.forward();
    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 800), () {
          _fadeOutController.forward().then((_) {
            widget.onComplete?.call();
          });
        });
      }
    });

    // Glow pulse: scale/opacity loop, 3s
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat(reverse: true);

    // Subtle float of the logo, 6s
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000),
    )..repeat(reverse: true);

    // Scan line sweeping down the screen, 6s linear loop
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000),
    )..repeat();

    // Fade-out on completion
    _fadeOutController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
  }

  @override
  void dispose() {
    _progressController.dispose();
    _glowController.dispose();
    _floatController.dispose();
    _scanController.dispose();
    _fadeOutController.dispose();
    super.dispose();
  }

  String get _statusText {
    final idx = min(
      (_progress / 100 * _statuses.length).floor(),
      _statuses.length - 1,
    );
    return _statuses[idx];
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _fadeOutController,
      builder: (context, child) {
        return Opacity(opacity: 1 - _fadeOutController.value, child: child);
      },
      child: Scaffold(
        backgroundColor: surfaceDim,
        body: MouseRegion(
          onHover: (event) {
            final size = MediaQuery.of(context).size;
            setState(() {
              _parallax = Offset(
                (event.position.dx - size.width / 2) / 40,
                (event.position.dy - size.height / 2) / 40,
              );
            });
          },
          child: Stack(
            children: [
              // Background layer: radial glow + grid + scan line
              Positioned.fill(
                child: Container(
                  color: background,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              colors: [
                                primaryFixedDim.withOpacity(0.12),
                                Colors.transparent,
                              ],
                              radius: 0.9,
                            ),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: CustomPaint(painter: _GridPainter()),
                      ),
                      AnimatedBuilder(
                        animation: _scanController,
                        builder: (context, _) {
                          return Positioned.fill(
                            child: CustomPaint(
                              painter: _ScanLinePainter(_scanController.value),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // Main content
              SafeArea(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo with glow + float + parallax
                        AnimatedBuilder(
                          animation: Listenable.merge([
                            _glowController,
                            _floatController,
                          ]),
                          builder: (context, _) {
                            final floatY =
                                -10 * sin(_floatController.value * pi);
                            final glowT = _glowController.value;
                            final glowOpacity = 0.6 + 0.4 * glowT; // 0.6-1.0
                            final glowBlur = 20 + 15 * glowT; // 20-35
                            final glowScale = 1.4 + 0.25 * glowT; // 1.4-1.65

                            return Transform.translate(
                              offset: Offset(
                                _parallax.dx,
                                _parallax.dy + floatY,
                              ),
                              child: SizedBox(
                                width: 160,
                                height: 160,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    // Glow aura
                                    Transform.scale(
                                      scale: glowScale,
                                      child: Opacity(
                                        opacity: glowOpacity.clamp(0.0, 1.0),
                                        child: ImageFiltered(
                                          imageFilter: ImageFilter.blur(
                                            sigmaX: glowBlur,
                                            sigmaY: glowBlur,
                                          ),
                                          child: Container(
                                            width: 160,
                                            height: 160,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: primaryFixedDim
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Glass panel rotated square with bolt icon
                                    Transform.rotate(
                                      angle: pi / 4,
                                      child: Container(
                                        width: 140,
                                        height: 140,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            28,
                                          ),
                                          color: Colors.white.withOpacity(0.03),
                                          border: Border.all(
                                            color: Colors.white.withOpacity(
                                              0.1,
                                            ),
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            28,
                                          ),
                                          child: BackdropFilter(
                                            filter: ImageFilter.blur(
                                              sigmaX: 20,
                                              sigmaY: 20,
                                            ),
                                            child: Center(
                                              child: Transform.rotate(
                                                angle: -pi / 4,
                                                child: Icon(
                                                  Icons.bolt,
                                                  size: 72,
                                                  color: primaryFixedDim,
                                                  shadows: [
                                                    Shadow(
                                                      color: primaryFixedDim
                                                          .withOpacity(0.9),
                                                      blurRadius: 20,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 40),

                        // Brand identity
                        Text(
                          'FLUX SERVICE',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 4,
                            color: primaryFixedDim,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'HYPER-EFFICIENT TECHNICAL OPS',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Geist',
                            fontSize: 13,
                            letterSpacing: 6,
                            color: onSurfaceVariant.withOpacity(0.5),
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Progress bar + telemetry readout
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 384),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  height: 6,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFF353534,
                                    ).withOpacity(0.4),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.05),
                                    ),
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: FractionallySizedBox(
                                      widthFactor: (_progress / 100).clamp(
                                        0.0,
                                        1.0,
                                      ),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              primaryFixedDim.withOpacity(0.2),
                                              primaryFixedDim,
                                              Colors.white,
                                            ],
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: primaryFixedDim
                                                  .withOpacity(0.6),
                                              blurRadius: 15,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: primaryFixedDim,
                                          boxShadow: [
                                            BoxShadow(
                                              color: primaryFixedDim
                                                  .withOpacity(0.8),
                                              blurRadius: 8,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        _statusText,
                                        style: TextStyle(
                                          fontFamily: 'Geist',
                                          fontSize: 13,
                                          letterSpacing: 1,
                                          color: onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '${_progress.floor()}%',
                                    style: TextStyle(
                                      fontFamily: 'Geist',
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: primaryFixedDim,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Footer metadata
              Positioned(
                bottom: 48,
                left: 0,
                right: 0,
                child: Opacity(
                  opacity: 0.4,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _MetaItem(label: 'Version', value: 'v4.0.82_BETA'),
                      _divider(),
                      _MetaItem(
                        label: 'System',
                        value: 'OPTIMAL',
                        valueColor: primaryFixedDim,
                      ),
                      _divider(),
                      const _MetaItem(label: 'Region', value: 'US_EAST_01'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _divider() => Container(
    width: 1,
    height: 32,
    color: Colors.white.withOpacity(0.1),
    margin: const EdgeInsets.symmetric(horizontal: 24),
  );
}

class _MetaItem extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _MetaItem({
    required this.label,
    required this.value,
    this.valueColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 10,
            letterSpacing: 2,
            color: const Color(0xFFB9CACA),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Geist',
            fontSize: 13,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}

/// Faint grid background, like the CSS `grid-bg` class.
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..strokeWidth = 1;

    const spacing = 40.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Animated horizontal scan line sweeping top to bottom.
class _ScanLinePainter extends CustomPainter {
  final double progress; // 0.0 - 1.0

  _ScanLinePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final y =
        progress * size.height * 2 - size.height; // matches -100% -> 100vh
    final paint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          const Color(0xFF00DCE5).withOpacity(0.15),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, y, size.width, 2));

    canvas.drawRect(Rect.fromLTWH(0, y, size.width, 2), paint);
  }

  @override
  bool shouldRepaint(covariant _ScanLinePainter oldDelegate) =>
      oldDelegate.progress != progress;
}
