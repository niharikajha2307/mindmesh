import 'dart:math' as math;

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../theme/mindmesh_theme.dart';

/// Bright gradient backdrop with a subtle original party-doodle pattern.
class PartyBackground extends StatelessWidget {
  const PartyBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            MindMeshTheme.skyTop,
            MindMeshTheme.royalMid,
            MindMeshTheme.indigoBottom,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const IgnorePointer(
            child: RepaintBoundary(
              child: CustomPaint(painter: _DoodlePatternPainter()),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _DoodlePatternPainter extends CustomPainter {
  const _DoodlePatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = Colors.white.withValues(alpha: 0.11)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    const cell = 112.0;
    final cols = (size.width / cell).ceil() + 1;
    final rows = (size.height / cell).ceil() + 1;

    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final ox = c * cell + (r.isOdd ? cell * 0.45 : 0);
        final oy = r * cell;
        final kind = (r * 7 + c * 3) % 6;

        canvas.save();
        canvas.translate(ox + 28, oy + 28);
        canvas.rotate(((r + c) % 5 - 2) * 0.14);

        switch (kind) {
          case 0:
            // Tiny 4-point sparkle
            final p = Path()
              ..moveTo(0, -11)
              ..quadraticBezierTo(0, 0, 11, 0)
              ..quadraticBezierTo(0, 0, 0, 11)
              ..quadraticBezierTo(0, 0, -11, 0)
              ..quadraticBezierTo(0, 0, 0, -11);
            canvas.drawPath(p, fill);
            canvas.drawPath(p, stroke);
          case 1:
            // Playful squiggle
            final p = Path()
              ..moveTo(-14, 0)
              ..cubicTo(-7, -9, -2, 9, 5, 0)
              ..cubicTo(10, -7, 13, 6, 16, 0);
            canvas.drawPath(p, stroke);
          case 2:
            // Mini puzzle-piece circle tab
            canvas.drawCircle(Offset.zero, 9, stroke);
            canvas.drawCircle(const Offset(13, -6), 3.2, fill);
          case 3:
            // Soft magnifying doodle
            canvas.drawCircle(const Offset(-3, -3), 8, stroke);
            canvas.drawLine(
              const Offset(3, 3),
              const Offset(11, 11),
              stroke,
            );
          case 4:
            // Cluster of confetti dots
            canvas.drawCircle(const Offset(-8, -5), 3.5, fill);
            canvas.drawCircle(const Offset(7, -8), 2.5, stroke);
            canvas.drawCircle(const Offset(2, 8), 4.0, fill);
          default:
            // Rounded plus / star
            canvas.drawLine(const Offset(-8, 0), const Offset(8, 0), stroke);
            canvas.drawLine(const Offset(0, -8), const Offset(0, 8), stroke);
        }

        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Chunky rounded card with thick ink border and crisp comic drop shadow.
class PartyCard extends StatelessWidget {
  const PartyCard({
    super.key,
    required this.child,
    this.color = MindMeshTheme.cardSurface,
    this.borderColor = MindMeshTheme.ink,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = 24,
    this.shadowOffset = 5,
    this.borderWidth = 2.8,
  });

  final Widget child;
  final Color color;
  final Color borderColor;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double shadowOffset;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: MindMeshTheme.ink.withValues(alpha: 0.9),
            offset: Offset(0, shadowOffset),
            blurRadius: 0,
          ),
        ],
      ),
      child: child,
    );
  }
}

/// Big rounded button with thick outline and a tactile "pressed" drop effect.
class PartyButton extends StatefulWidget {
  const PartyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.color = MindMeshTheme.skyBlue,
    this.shadowColor = MindMeshTheme.skyBlueDark,
    this.textColor = Colors.white,
    this.isLoading = false,
    this.height = 56,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color color;
  final Color shadowColor;
  final Color textColor;
  final bool isLoading;
  final double height;

  @override
  State<PartyButton> createState() => _PartyButtonState();
}

class _PartyButtonState extends State<PartyButton> {
  bool _pressed = false;
  bool _hovered = false;

  bool get _enabled => widget.onPressed != null && !widget.isLoading;

  @override
  Widget build(BuildContext context) {
    const lip = 5.0;
    final offset = (!_enabled || _pressed) ? lip : (_hovered ? 1.0 : 0.0);
    final fillColor = _enabled ? widget.color : const Color(0xFFD5DAF0);
    final lipColor = _enabled ? widget.shadowColor : const Color(0xFFAEB6D6);
    final fgColor = _enabled ? widget.textColor : MindMeshTheme.inkSoft;

    return MouseRegion(
      cursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _pressed = false;
      }),
      child: GestureDetector(
        onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: _enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: _enabled ? () => setState(() => _pressed = false) : null,
        onTap: _enabled ? widget.onPressed : null,
        child: SizedBox(
          height: widget.height + lip,
          child: Stack(
            children: [
              // Bottom 3D lip
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                top: lip,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: lipColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: MindMeshTheme.ink,
                      width: 2.8,
                    ),
                  ),
                ),
              ),
              // Main pressable face
              AnimatedPositioned(
                duration: const Duration(milliseconds: 70),
                curve: Curves.easeOut,
                left: 0,
                right: 0,
                top: offset,
                bottom: lip - offset,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: MindMeshTheme.ink,
                      width: 2.8,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.isLoading)
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.8,
                            color: fgColor,
                          ),
                        )
                      else if (widget.icon != null)
                        Icon(widget.icon, color: fgColor, size: 22),
                      if (widget.isLoading || widget.icon != null)
                        const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          widget.label,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: fgColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 17,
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
      ),
    );
  }
}

/// Chunky secondary white pill button with ink outline and pressed effect.
class PartyOutlinedButton extends StatelessWidget {
  const PartyOutlinedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.height = 52,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;

  @override
  Widget build(BuildContext context) {
    return PartyButton(
      label: label,
      onPressed: onPressed,
      icon: icon,
      color: Colors.white,
      shadowColor: const Color(0xFFC7D2FE),
      textColor: MindMeshTheme.ink,
      height: height,
    );
  }
}

/// Small chunky pill badge (used for room code, LIVE/SYNC, HOST).
class PartyBadge extends StatelessWidget {
  const PartyBadge({
    super.key,
    required this.text,
    this.background = MindMeshTheme.sunnyYellow,
    this.textColor = MindMeshTheme.ink,
    this.leading,
    this.letterSpacing = 0.8,
  });

  final String text;
  final Color background;
  final Color textColor;
  final Widget? leading;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: MindMeshTheme.ink, width: 2.2),
        boxShadow: const [
          BoxShadow(
            color: MindMeshTheme.ink,
            offset: Offset(0, 2),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w700,
              letterSpacing: letterSpacing,
            ),
          ),
        ],
      ),
    );
  }
}

/// Playful inline error banner with coral tint and thick ink outline.
class PartyErrorBanner extends StatelessWidget {
  const PartyErrorBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: MindMeshTheme.cardCoral,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: MindMeshTheme.coralRedDark, width: 2.4),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.error_rounded,
            color: MindMeshTheme.coralRedDark,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: MindMeshTheme.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Original cartoon-style avatar deterministically derived from playerId/nickname.
///
/// Requires zero server changes and renders identically on every screen.
class PartyAvatar extends StatelessWidget {
  const PartyAvatar({
    super.key,
    required this.seed,
    required this.nickname,
    this.size = 44,
    this.showCrown = false,
  });

  final int seed;
  final String nickname;
  final double size;
  final bool showCrown;

  int get _hash {
    var h = seed * 31 + 17;
    for (final unit in nickname.toLowerCase().codeUnits) {
      h = (h * 37 + unit) & 0x7fffffff;
    }
    return h;
  }

  static const _bgColors = <Color>[
    Color(0xFFFFD43B),
    Color(0xFF4ADE80),
    Color(0xFF60A5FA),
    Color(0xFFFF8FAB),
    Color(0xFFFFB703),
    Color(0xFFA78BFA),
    Color(0xFF2DD4BF),
    Color(0xFFFB923C),
  ];

  static const _bodyColors = <Color>[
    Color(0xFFFFFFFF),
    Color(0xFFFFF1E6),
    Color(0xFFE0F2FE),
    Color(0xFFF3E8FF),
    Color(0xFFDCFCE7),
    Color(0xFFFFE4E6),
  ];

  @override
  Widget build(BuildContext context) {
    final hash = _hash;
    final bg = _bgColors[hash % _bgColors.length];
    final body = _bodyColors[(hash >> 3) % _bodyColors.length];
    final eyeStyle = (hash >> 6) % 3;
    final smileStyle = (hash >> 8) % 3;
    final accessory = (hash >> 10) % 4;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
              border: Border.all(color: MindMeshTheme.ink, width: 2.4),
              boxShadow: const [
                BoxShadow(
                  color: MindMeshTheme.ink,
                  offset: Offset(0, 2),
                  blurRadius: 0,
                ),
              ],
            ),
            child: ClipOval(
              child: CustomPaint(
                painter: _CartoonFacePainter(
                  faceColor: body,
                  eyeStyle: eyeStyle,
                  smileStyle: smileStyle,
                  accessory: accessory,
                ),
              ),
            ),
          ),
          if (showCrown)
            Positioned(
              top: -size * 0.2,
              right: -size * 0.06,
              child: Transform.rotate(
                angle: 0.22,
                child: Container(
                  padding: EdgeInsets.all(size * 0.06),
                  decoration: BoxDecoration(
                    color: MindMeshTheme.sunnyYellow,
                    shape: BoxShape.circle,
                    border: Border.all(color: MindMeshTheme.ink, width: 1.8),
                  ),
                  child: Icon(
                    Icons.star_rounded,
                    size: size * 0.24,
                    color: MindMeshTheme.ink,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CartoonFacePainter extends CustomPainter {
  const _CartoonFacePainter({
    required this.faceColor,
    required this.eyeStyle,
    required this.smileStyle,
    required this.accessory,
  });

  final Color faceColor;
  final int eyeStyle;
  final int smileStyle;
  final int accessory;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final ink = MindMeshTheme.ink;

    final inkStroke = Paint()
      ..color = ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.8, w * 0.055)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final inkFill = Paint()..color = ink;

    // Head blob
    final headRect = Rect.fromCenter(
      center: Offset(w * 0.5, h * 0.58),
      width: w * 0.68,
      height: h * 0.66,
    );
    canvas.drawOval(headRect, Paint()..color = faceColor);
    canvas.drawOval(headRect, inkStroke);

    // Accessories on top of head
    if (accessory == 0) {
      // Cute bouncy hair tuft
      final tuft = Path()
        ..moveTo(w * 0.42, h * 0.28)
        ..quadraticBezierTo(w * 0.46, h * 0.12, w * 0.54, h * 0.24)
        ..quadraticBezierTo(w * 0.6, h * 0.14, w * 0.62, h * 0.3);
      canvas.drawPath(tuft, inkStroke);
    } else if (accessory == 1) {
      // Cheerful cat-style ears
      final leftEar = Path()
        ..moveTo(w * 0.24, h * 0.42)
        ..lineTo(w * 0.28, h * 0.18)
        ..lineTo(w * 0.42, h * 0.31);
      final rightEar = Path()
        ..moveTo(w * 0.76, h * 0.42)
        ..lineTo(w * 0.72, h * 0.18)
        ..lineTo(w * 0.58, h * 0.31);
      canvas.drawPath(leftEar, Paint()..color = faceColor);
      canvas.drawPath(rightEar, Paint()..color = faceColor);
      canvas.drawPath(leftEar, inkStroke);
      canvas.drawPath(rightEar, inkStroke);
    } else if (accessory == 2) {
      // Tiny round glasses
      final glasses = Paint()
        ..color = ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.5, w * 0.04);
      canvas.drawCircle(Offset(w * 0.39, h * 0.54), w * 0.095, glasses);
      canvas.drawCircle(Offset(w * 0.61, h * 0.54), w * 0.095, glasses);
      canvas.drawLine(
        Offset(w * 0.485, h * 0.54),
        Offset(w * 0.515, h * 0.54),
        glasses,
      );
    } else {
      // Little bow / beanie bobble
      canvas.drawCircle(
        Offset(w * 0.5, h * 0.22),
        w * 0.085,
        Paint()..color = MindMeshTheme.bubblePink,
      );
      canvas.drawCircle(Offset(w * 0.5, h * 0.22), w * 0.085, inkStroke);
    }

    // Rosy cheeks
    final cheek = Paint()
      ..color = MindMeshTheme.bubblePink.withValues(alpha: 0.42);
    canvas.drawCircle(Offset(w * 0.3, h * 0.63), w * 0.065, cheek);
    canvas.drawCircle(Offset(w * 0.7, h * 0.63), w * 0.065, cheek);

    // Eyes
    final eyeY = h * 0.54;
    if (eyeStyle == 0) {
      canvas.drawCircle(Offset(w * 0.39, eyeY), w * 0.048, inkFill);
      canvas.drawCircle(Offset(w * 0.61, eyeY), w * 0.048, inkFill);
      final shine = Paint()..color = Colors.white;
      canvas.drawCircle(Offset(w * 0.375, eyeY - w * 0.015), w * 0.018, shine);
      canvas.drawCircle(Offset(w * 0.595, eyeY - w * 0.015), w * 0.018, shine);
    } else if (eyeStyle == 1) {
      // Happy arch eyes
      final r = w * 0.055;
      canvas.drawArc(
        Rect.fromCircle(center: Offset(w * 0.39, eyeY + r * 0.3), radius: r),
        math.pi,
        math.pi,
        false,
        inkStroke,
      );
      canvas.drawArc(
        Rect.fromCircle(center: Offset(w * 0.61, eyeY + r * 0.3), radius: r),
        math.pi,
        math.pi,
        false,
        inkStroke,
      );
    } else {
      // Playful wink
      canvas.drawCircle(Offset(w * 0.39, eyeY), w * 0.048, inkFill);
      canvas.drawLine(
        Offset(w * 0.56, eyeY),
        Offset(w * 0.65, eyeY - w * 0.015),
        inkStroke,
      );
    }

    // Mouth
    final mouthY = h * 0.67;
    if (smileStyle == 0) {
      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(w * 0.5, mouthY - h * 0.03),
          width: w * 0.24,
          height: h * 0.16,
        ),
        0.15,
        math.pi - 0.3,
        false,
        inkStroke,
      );
    } else if (smileStyle == 1) {
      // Little "D" grin
      final mouth = Path()
        ..moveTo(w * 0.4, mouthY - h * 0.01)
        ..lineTo(w * 0.6, mouthY - h * 0.01)
        ..quadraticBezierTo(
          w * 0.5,
          mouthY + h * 0.14,
          w * 0.4,
          mouthY - h * 0.01,
        );
      canvas.drawPath(mouth, Paint()..color = MindMeshTheme.coralRed);
      canvas.drawPath(mouth, inkStroke);
    } else {
      // Surprised cute "o"
      canvas.drawCircle(
        Offset(w * 0.5, mouthY + h * 0.02),
        w * 0.048,
        inkStroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _CartoonFacePainter oldDelegate) {
    return oldDelegate.faceColor != faceColor ||
        oldDelegate.eyeStyle != eyeStyle ||
        oldDelegate.smileStyle != smileStyle ||
        oldDelegate.accessory != accessory;
  }
}

/// Pops & bounces whenever [valueKey] changes (for the "x of 4" counter).
class BouncyCounter extends StatelessWidget {
  const BouncyCounter({
    super.key,
    required this.valueKey,
    required this.child,
  });

  final Object valueKey;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      key: ValueKey(valueKey),
      tween: Tween(begin: 0.72, end: 1.0),
      duration: const Duration(milliseconds: 420),
      curve: Curves.elasticOut,
      builder: (context, scale, child) => Transform.scale(
        scale: scale,
        child: child,
      ),
      child: child,
    );
  }
}

/// Smoothly flips & pops a clue card when it changes state.
class FlipPopCard extends StatelessWidget {
  const FlipPopCard({
    super.key,
    required this.stateKey,
    required this.child,
  });

  final Object stateKey;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 420),
      transitionBuilder: (widget, animation) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutBack,
        );
        return AnimatedBuilder(
          animation: curved,
          builder: (context, child) {
            final t = curved.value.clamp(0.0, 1.2);
            final angle = (1 - animation.value) * math.pi * 0.48;
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0012)
                ..rotateX(angle)
                ..scaleByDouble(0.88 + (0.12 * t), 0.88 + (0.12 * t), 1, 1),
              child: Opacity(
                opacity: animation.value.clamp(0.0, 1.0),
                child: child,
              ),
            );
          },
          child: widget,
        );
      },
      child: KeyedSubtree(
        key: ValueKey(stateKey),
        child: child,
      ),
    );
  }
}

/// Slides each lobby player row smoothly into place.
class SlideInPlayer extends StatelessWidget {
  const SlideInPlayer({
    super.key,
    required this.index,
    required this.child,
  });

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final fromX = index.isEven ? -0.35 : 0.35;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 340 + (index * 55).clamp(0, 260)),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        final clampedOpacity = value.clamp(0.0, 1.0);
        return Opacity(
          opacity: clampedOpacity,
          child: FractionalTranslation(
            translation: Offset(fromX * (1 - value), 0),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

/// Gentle horizontal wobble for the "Try Again" result banner.
class GentleShake extends StatefulWidget {
  const GentleShake({super.key, required this.child});

  final Widget child;

  @override
  State<GentleShake> createState() => _GentleShakeState();
}

class _GentleShakeState extends State<GentleShake>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        final dx = math.sin(t * math.pi * 5) * (1 - t) * 10;
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: widget.child,
    );
  }
}

/// Lightweight falling confetti burst for winning screens.
class ConfettiOverlay extends StatefulWidget {
  const ConfettiOverlay({super.key});

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3400),
  )..forward();

  late final List<_ConfettiPiece> _pieces = List.generate(48, (i) {
    final rng = math.Random(i * 97 + 13);
    const colors = [
      MindMeshTheme.sunnyYellow,
      MindMeshTheme.mintGreen,
      MindMeshTheme.bubblePink,
      MindMeshTheme.skyTop,
      MindMeshTheme.tangerine,
      Colors.white,
    ];
    return _ConfettiPiece(
      xFactor: rng.nextDouble(),
      speed: 0.6 + rng.nextDouble() * 0.9,
      delay: rng.nextDouble() * 0.25,
      size: 7 + rng.nextDouble() * 7,
      spin: (rng.nextDouble() - 0.5) * 8,
      drift: (rng.nextDouble() - 0.5) * 70,
      color: colors[i % colors.length],
      isCircle: i % 4 == 0,
    );
  });

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _ConfettiPainter(
              pieces: _pieces,
              progress: _controller.value,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _ConfettiPiece {
  const _ConfettiPiece({
    required this.xFactor,
    required this.speed,
    required this.delay,
    required this.size,
    required this.spin,
    required this.drift,
    required this.color,
    required this.isCircle,
  });

  final double xFactor;
  final double speed;
  final double delay;
  final double size;
  final double spin;
  final double drift;
  final Color color;
  final bool isCircle;
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter({
    required this.pieces,
    required this.progress,
  });

  final List<_ConfettiPiece> pieces;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress >= 1.0) return;

    final fadeOut = progress > 0.72 ? (1 - progress) / 0.28 : 1.0;

    for (final p in pieces) {
      final local = ((progress - p.delay) / (1 - p.delay)).clamp(0.0, 1.0);
      if (local <= 0) continue;

      final y = -20 + local * (size.height + 60) * p.speed;
      if (y > size.height + 30) continue;
      final x =
          p.xFactor * size.width +
          math.sin(local * math.pi * 2) * p.drift * 0.45;

      final paint = Paint()..color = p.color.withValues(alpha: fadeOut);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(local * p.spin);
      if (p.isCircle) {
        canvas.drawCircle(Offset.zero, p.size * 0.45, paint);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size,
              height: p.size * 0.55,
            ),
            const Radius.circular(2),
          ),
          paint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
