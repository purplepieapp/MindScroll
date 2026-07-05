import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mind_scroll/core/constants/color_constants.dart';

class CartoonBrainWidget extends StatefulWidget {
  final int state; // 0: Fresh, 1: Hypnotized, 2: Exhausted, 3: Cool, 4: Star-Eyed
  final double size;

  const CartoonBrainWidget({
    super.key,
    required this.state,
    this.size = 220,
  });

  @override
  State<CartoonBrainWidget> createState() => _CartoonBrainWidgetState();
}

class _CartoonBrainWidgetState extends State<CartoonBrainWidget>
    with TickerProviderStateMixin {
  late AnimationController _blinkController;
  late Animation<double> _blinkAnimation;

  late AnimationController _spiralController;
  late Animation<double> _spiralAnimation;

  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    // Blinking loops every 3.5 seconds
    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    )..repeat();

    _blinkAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: ConstantTween<double>(1.0), // Eyes open
        weight: 90,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.0).chain(CurveTween(curve: Curves.easeInOut)), // Close
        weight: 5,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeInOut)), // Open
        weight: 5,
      ),
    ]).animate(_blinkController);

    // Spirals rotate continuously
    _spiralController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    _spiralAnimation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(_spiralController);

    // Floating idle animation
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _floatAnimation = Tween<double>(begin: -6.0, end: 6.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _blinkController.dispose();
    _spiralController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_blinkController, _spiralController, _floatController]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: SizedBox(
            width: widget.size.w,
            height: widget.size.w,
            child: CustomPaint(
              painter: CartoonBrainPainter(
                state: widget.state,
                blinkVal: _blinkAnimation.value,
                spiralAngle: _spiralAnimation.value,
              ),
            ),
          ),
        );
      },
    );
  }
}

class CartoonBrainPainter extends CustomPainter {
  final int state;
  final double blinkVal;
  final double spiralAngle;

  CartoonBrainPainter({
    required this.state,
    required this.blinkVal,
    required this.spiralAngle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cX = w / 2;
    final double cY = h / 2;

    // Body paints
    final Paint fillPaint = Paint()..style = PaintingStyle.fill;
    final Paint strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = ColorConstants.black121212
      ..strokeWidth = 3.5.w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Establish color scheme based on state
    if (state == 2) {
      // Exhausted - pale blue/grey/cyan
      fillPaint.color = const Color(0xFF78909C); // Pale slate blue
    } else {
      // Fresh/Hypnotized/Cool/Star-eyed - brand cyan/blue gradient approximation
      fillPaint.color = const Color(0xFF29B6F6);
    }

    // Step 1: Draw Brain Lobes (Puffy curves around center)
    final Path lobesPath = Path();
    lobesPath.addOval(Rect.fromCircle(center: Offset(cX, cY), radius: w * 0.32));
    lobesPath.addOval(Rect.fromCircle(center: Offset(cX - w * 0.22, cY - h * 0.18), radius: w * 0.16));
    lobesPath.addOval(Rect.fromCircle(center: Offset(cX + w * 0.22, cY - h * 0.18), radius: w * 0.16));
    lobesPath.addOval(Rect.fromCircle(center: Offset(cX - w * 0.28, cY + h * 0.05), radius: w * 0.16));
    lobesPath.addOval(Rect.fromCircle(center: Offset(cX + w * 0.28, cY + h * 0.05), radius: w * 0.16));
    lobesPath.addOval(Rect.fromCircle(center: Offset(cX - w * 0.18, cY + h * 0.22), radius: w * 0.14));
    lobesPath.addOval(Rect.fromCircle(center: Offset(cX + w * 0.18, cY + h * 0.22), radius: w * 0.14));
    lobesPath.addOval(Rect.fromCircle(center: Offset(cX, cY - h * 0.28), radius: w * 0.16));

    // Draw solid shadow
    canvas.drawPath(lobesPath, fillPaint);
    canvas.drawPath(lobesPath, strokePaint);

    // Draw feet
    final Path feetPath = Path();
    final double footY = cY + h * 0.35;
    // Left foot
    feetPath.moveTo(cX - w * 0.15, cY + h * 0.25);
    feetPath.cubicTo(cX - w * 0.25, footY + 4.h, cX - w * 0.05, footY + 6.h, cX - w * 0.05, cY + h * 0.25);
    // Right foot
    feetPath.moveTo(cX + w * 0.05, cY + h * 0.25);
    feetPath.cubicTo(cX + w * 0.05, footY + 6.h, cX + w * 0.25, footY + 4.h, cX + w * 0.15, cY + h * 0.25);

    canvas.drawPath(feetPath, fillPaint);
    canvas.drawPath(feetPath, strokePaint);

    // Step 2: Draw Face
    final double leftEyeX = cX - w * 0.12;
    final double rightEyeX = cX + w * 0.12;
    final double eyeY = cY - h * 0.02;
    final double eyeR = w * 0.09;

    if (state == 0) {
      // Large Cute Blinking Eyes
      _drawBlinkingEye(canvas, Offset(leftEyeX, eyeY), eyeR, blinkVal);
      _drawBlinkingEye(canvas, Offset(rightEyeX, eyeY), eyeR, blinkVal);

      // Cute Smile mouth
      final Path smilePath = Path();
      smilePath.arcTo(
        Rect.fromLTWH(cX - w * 0.06, eyeY + h * 0.08, w * 0.12, h * 0.08),
        0.1,
        2.9,
        false,
      );
      canvas.drawPath(smilePath, strokePaint);

      // Tiny happy hands
      final Path handsPath = Path();
      handsPath.moveTo(cX - w * 0.12, cY + h * 0.14);
      handsPath.quadraticBezierTo(cX - w * 0.06, cY + h * 0.18, cX - w * 0.02, cY + h * 0.12);
      handsPath.moveTo(cX + w * 0.12, cY + h * 0.14);
      handsPath.quadraticBezierTo(cX + w * 0.06, cY + h * 0.18, cX + w * 0.02, cY + h * 0.12);
      canvas.drawPath(handsPath, strokePaint);
    } else if (state == 1) {
      // Hypnotized Spiral Eyes
      _drawHypnoEye(canvas, Offset(leftEyeX, eyeY), eyeR, spiralAngle, strokePaint);
      _drawHypnoEye(canvas, Offset(rightEyeX, eyeY), eyeR, spiralAngle, strokePaint);

      // Small neutral mouth
      final Path mouthPath = Path();
      mouthPath.moveTo(cX - w * 0.03, eyeY + h * 0.11);
      mouthPath.lineTo(cX + w * 0.03, eyeY + h * 0.11);
      canvas.drawPath(mouthPath, strokePaint);

      // Draw Smartphone
      final double phoneX = cX + w * 0.18;
      final double phoneY = cY + h * 0.08;
      final double phoneW = w * 0.12;
      final double phoneH = h * 0.22;
      _drawPhone(canvas, Offset(phoneX, phoneY), phoneW, phoneH, true, strokePaint);

      // Hand holding phone
      final Path handPath = Path();
      handPath.moveTo(cX + w * 0.1, cY + h * 0.15);
      handPath.quadraticBezierTo(phoneX - 2.w, phoneY + phoneH * 0.5, phoneX + 4.w, phoneY + phoneH * 0.6);
      canvas.drawPath(handPath, strokePaint);
    } else if (state == 2) {
      // Exhausted Drooping Eyes
      _drawTiredEye(canvas, Offset(leftEyeX, eyeY), eyeR, strokePaint);
      _drawTiredEye(canvas, Offset(rightEyeX, eyeY), eyeR, strokePaint);

      // Frown sad mouth
      final Path sadPath = Path();
      sadPath.arcTo(
        Rect.fromLTWH(cX - w * 0.06, eyeY + h * 0.14, w * 0.12, h * 0.08),
        3.14 + 0.3,
        2.5,
        false,
      );
      canvas.drawPath(sadPath, strokePaint);

      // Draw Smartphone
      final double phoneX = cX + w * 0.16;
      final double phoneY = cY + h * 0.15;
      final double phoneW = w * 0.12;
      final double phoneH = h * 0.22;
      _drawPhone(canvas, Offset(phoneX, phoneY), phoneW, phoneH, false, strokePaint);

      // Hand holding phone lower
      final Path handPath = Path();
      handPath.moveTo(cX + w * 0.08, cY + h * 0.18);
      handPath.quadraticBezierTo(phoneX - 2.w, phoneY + phoneH * 0.5, phoneX + 4.w, phoneY + phoneH * 0.6);
      canvas.drawPath(handPath, strokePaint);
    } else if (state == 3) {
      // Cool Brain with Sunglasses
      _drawSunglasses(canvas, cX, eyeY, w * 0.45, h * 0.13, strokePaint);

      // Cool Smug Smile
      final Path smirkPath = Path();
      smirkPath.moveTo(cX - w * 0.06, eyeY + h * 0.12);
      smirkPath.quadraticBezierTo(cX + w * 0.02, eyeY + h * 0.16, cX + w * 0.1, eyeY + h * 0.09);
      canvas.drawPath(smirkPath, strokePaint);

      // Hand pointing finger up (Cool gesture)
      final Path pointHand = Path();
      pointHand.moveTo(cX + w * 0.14, cY + h * 0.15);
      pointHand.quadraticBezierTo(cX + w * 0.22, cY + h * 0.08, cX + w * 0.20, cY + h * 0.03); // Finger
      pointHand.moveTo(cX + w * 0.20, cY + h * 0.03);
      pointHand.lineTo(cX + w * 0.17, cY + h * 0.07);
      canvas.drawPath(pointHand, strokePaint);

      // Other hand on hip
      final Path leftHand = Path();
      leftHand.moveTo(cX - w * 0.16, cY + h * 0.15);
      leftHand.quadraticBezierTo(cX - w * 0.24, cY + h * 0.19, cX - w * 0.18, cY + h * 0.23);
      canvas.drawPath(leftHand, strokePaint);
    } else if (state == 4) {
      // Star-Eyed Excited Brain
      _drawStarEye(canvas, Offset(leftEyeX, eyeY), eyeR);
      _drawStarEye(canvas, Offset(rightEyeX, eyeY), eyeR);

      // Excited open mouth 'o'
      final Paint mouthFill = Paint()..color = const Color(0xFFC2185B);
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cX, eyeY + h * 0.13), width: w * 0.08, height: h * 0.1),
        mouthFill,
      );
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cX, eyeY + h * 0.13), width: w * 0.08, height: h * 0.1),
        strokePaint,
      );

      // Excited gasping hands on cheeks
      final Path hands = Path();
      hands.moveTo(cX - w * 0.22, cY + h * 0.08);
      hands.quadraticBezierTo(leftEyeX - 4.w, eyeY + h * 0.12, leftEyeX - 6.w, eyeY + h * 0.05);
      hands.moveTo(cX + w * 0.22, cY + h * 0.08);
      hands.quadraticBezierTo(rightEyeX + 4.w, eyeY + h * 0.12, rightEyeX + 6.w, eyeY + h * 0.05);
      canvas.drawPath(hands, strokePaint);
    }
  }

  void _drawBlinkingEye(Canvas canvas, Offset center, double r, double blink) {
    if (blink <= 0.1) {
      final Paint linePaint = Paint()
        ..color = ColorConstants.black121212
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5.w
        ..strokeCap = StrokeCap.round;

      final Path closedPath = Path();
      closedPath.arcTo(
        Rect.fromCircle(center: center, radius: r),
        0.2,
        2.7,
        false,
      );
      canvas.drawPath(closedPath, linePaint);
    } else {
      final Paint eyePaint = Paint()
        ..color = ColorConstants.black121212
        ..style = PaintingStyle.fill;

      canvas.drawOval(
        Rect.fromCenter(center: center, width: r * 2, height: r * 2 * blink),
        eyePaint,
      );

      final Paint shinePaint = Paint()..color = ColorConstants.whiteFFFFFF;
      canvas.drawCircle(Offset(center.dx - r * 0.3, center.dy - r * 0.3 * blink), r * 0.3 * blink, shinePaint);
      canvas.drawCircle(Offset(center.dx + r * 0.3, center.dy + r * 0.3 * blink), r * 0.15 * blink, shinePaint);
    }
  }

  void _drawHypnoEye(Canvas canvas, Offset center, double r, double angle, Paint outline) {
    final Paint fill = Paint()..color = const Color(0xFFE1F5FE);
    canvas.drawCircle(center, r, fill);
    canvas.drawCircle(center, r, outline);

    final Paint spiralPaint = Paint()
      ..color = const Color(0xFFEC407A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0.w
      ..strokeCap = StrokeCap.round;

    final Path spiral = Path();
    spiral.moveTo(center.dx, center.dy);
    const double a = 0.55;
    for (double theta = 0; theta < 5 * math.pi; theta += 0.15) {
      final double radial = a * theta * (r / 9);
      final double x = center.dx + radial * math.cos(theta + angle);
      final double y = center.dy + radial * math.sin(theta + angle);
      spiral.lineTo(x, y);
    }
    canvas.drawPath(spiral, spiralPaint);
  }

  void _drawTiredEye(Canvas canvas, Offset center, double r, Paint outline) {
    final Paint fill = Paint()..color = const Color(0xFFECEFF1);
    canvas.drawCircle(center, r, fill);

    final Paint pupilPaint = Paint()..color = ColorConstants.black121212;
    canvas.drawOval(
      Rect.fromCenter(center: Offset(center.dx, center.dy + r * 0.25), width: r * 1.3, height: r * 1.0),
      pupilPaint,
    );

    final Paint shine = Paint()..color = ColorConstants.whiteFFFFFF;
    canvas.drawCircle(Offset(center.dx - r * 0.2, center.dy + r * 0.1), r * 0.15, shine);

    final Paint lidPaint = Paint()..color = const Color(0xFF546E7A);
    canvas.drawPath(
      Path()
        ..moveTo(center.dx - r, center.dy - r * 0.2)
        ..quadraticBezierTo(center.dx, center.dy - r * 0.4, center.dx + r, center.dy - r * 0.2)
        ..arcTo(Rect.fromCircle(center: center, radius: r), -0.2, -2.7, false)
        ..close(),
      lidPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(center.dx - r, center.dy - r * 0.2)
        ..quadraticBezierTo(center.dx, center.dy - r * 0.3, center.dx + r, center.dy - r * 0.2),
      outline,
    );

    canvas.drawCircle(center, r, outline);

    final Paint bagPaint = Paint()
      ..color = const Color(0x33000000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0.w;
    final Path bag = Path();
    bag.arcTo(
      Rect.fromCircle(center: Offset(center.dx, center.dy + 3.h), radius: r + 1.w),
      0.3,
      2.5,
      false,
    );
    canvas.drawPath(bag, bagPaint);
  }

  void _drawSunglasses(Canvas canvas, double cX, double eyeY, double width, double height, Paint outline) {
    final Paint glassPaint = Paint()..color = ColorConstants.black121212;

    // Left Lens
    final RRect leftLens = RRect.fromRectAndRadius(
      Rect.fromLTWH(cX - width * 0.48, eyeY - height * 0.4, width * 0.4, height),
      Radius.circular(10.r),
    );
    canvas.drawRRect(leftLens, glassPaint);
    canvas.drawRRect(leftLens, outline);

    // Right Lens
    final RRect rightLens = RRect.fromRectAndRadius(
      Rect.fromLTWH(cX + width * 0.08, eyeY - height * 0.4, width * 0.4, height),
      Radius.circular(10.r),
    );
    canvas.drawRRect(rightLens, glassPaint);
    canvas.drawRRect(rightLens, outline);

    // Bridge connection
    final Path bridge = Path();
    bridge.moveTo(cX - width * 0.08, eyeY - height * 0.1);
    bridge.lineTo(cX + width * 0.08, eyeY - height * 0.1);
    canvas.drawPath(bridge, outline);

    // Glare reflections
    final Paint glare = Paint()
      ..color = ColorConstants.whiteFFFFFF.withValues(alpha: 0.25)
      ..style = PaintingStyle.fill;
    final Path leftGlare = Path()
      ..moveTo(cX - width * 0.42, eyeY - height * 0.3)
      ..lineTo(cX - width * 0.30, eyeY - height * 0.3)
      ..lineTo(cX - width * 0.40, eyeY + height * 0.4)
      ..lineTo(cX - width * 0.46, eyeY + height * 0.4)
      ..close();
    canvas.drawPath(leftGlare, glare);

    final Path rightGlare = Path()
      ..moveTo(cX + width * 0.14, eyeY - height * 0.3)
      ..lineTo(cX + width * 0.26, eyeY - height * 0.3)
      ..lineTo(cX + width * 0.16, eyeY + height * 0.4)
      ..lineTo(cX + width * 0.10, eyeY + height * 0.4)
      ..close();
    canvas.drawPath(rightGlare, glare);
  }

  void _drawStarEye(Canvas canvas, Offset center, double r) {
    final Paint starPaint = Paint()..color = const Color(0xFFFBBC05); // Gold stars
    final Paint borderPaint = Paint()
      ..color = ColorConstants.black121212
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5.w;

    final Path star = Path();
    final double cx = center.dx;
    final double cy = center.dy;
    final double innerR = r * 0.45;
    final double outerR = r * 1.15;

    // Draw 5 point star path
    for (int i = 0; i < 10; i++) {
      final double angle = (i * math.pi) / 5 - math.pi / 2;
      final double radius = i.isEven ? outerR : innerR;
      final double x = cx + radius * math.cos(angle);
      final double y = cy + radius * math.sin(angle);
      if (i == 0) {
        star.moveTo(x, y);
      } else {
        star.lineTo(x, y);
      }
    }
    star.close();

    canvas.drawPath(star, starPaint);
    canvas.drawPath(star, borderPaint);
  }

  void _drawPhone(Canvas canvas, Offset center, double w, double h, bool active, Paint outline) {
    final Paint body = Paint()..color = const Color(0xFF37474F);
    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: w, height: h),
      Radius.circular(6.r),
    );
    canvas.drawRRect(rrect, body);
    canvas.drawRRect(rrect, outline);

    final Paint screen = Paint();
    if (active) {
      screen.color = const Color(0xFF00E5FF);
    } else {
      screen.color = ColorConstants.black000000;
    }

    final RRect screenRRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: w - 6.w, height: h - 10.h),
      Radius.circular(4.r),
    );
    canvas.drawRRect(screenRRect, screen);

    final Paint detail = Paint()..color = ColorConstants.whiteFFFFFF.withValues(alpha: 0.3);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(center.dx, center.dy - h * 0.44), width: 8.w, height: 1.5.h),
        Radius.circular(1.r),
      ),
      detail,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Mini Sleeping Brain for Benefit list
class MiniSleepingBrainWidget extends StatelessWidget {
  final double size;
  const MiniSleepingBrainWidget({super.key, this.size = 50});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.w,
      height: size.w,
      child: CustomPaint(
        painter: MiniSleepingBrainPainter(),
      ),
    );
  }
}

class MiniSleepingBrainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cX = w / 2;
    final double cY = h / 2;

    final Paint fill = Paint()..color = const Color(0xFF81D4FA); // Sleep cyan
    final Paint outline = Paint()
      ..color = ColorConstants.black121212
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0.w;

    // Body
    final Path lobes = Path();
    lobes.addOval(Rect.fromCircle(center: Offset(cX, cY), radius: w * 0.35));
    lobes.addOval(Rect.fromCircle(center: Offset(cX - w * 0.22, cY - h * 0.18), radius: w * 0.18));
    lobes.addOval(Rect.fromCircle(center: Offset(cX + w * 0.22, cY - h * 0.18), radius: w * 0.18));
    lobes.addOval(Rect.fromCircle(center: Offset(cX - w * 0.22, cY + h * 0.18), radius: w * 0.16));
    lobes.addOval(Rect.fromCircle(center: Offset(cX + w * 0.22, cY + h * 0.18), radius: w * 0.16));

    canvas.drawPath(lobes, fill);
    canvas.drawPath(lobes, outline);

    // Sleepy eyes (-.-)
    final double eyeY = cY - h * 0.04;
    canvas.drawLine(Offset(cX - w * 0.18, eyeY), Offset(cX - w * 0.06, eyeY), outline);
    canvas.drawLine(Offset(cX + 0.06 * w, eyeY), Offset(cX + w * 0.18, eyeY), outline);

    // Smiling mouth
    final Path mouth = Path();
    mouth.arcTo(
      Rect.fromLTWH(cX - w * 0.05, eyeY + h * 0.05, w * 0.1, h * 0.08),
      0.1,
      2.9,
      false,
    );
    canvas.drawPath(mouth, outline);

    // Cute sleepy Z's
    final TextPainter zPainter = TextPainter(
      text: TextSpan(
        text: 'zZ',
        style: TextStyle(
          fontSize: 11.sp,
          color: ColorConstants.primaryColor,
          fontFamily: 'Poppins-bold',
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    zPainter.paint(canvas, Offset(cX + w * 0.25, cY - h * 0.45));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Mini Reading Brain for Benefit list
class MiniReadingBrainWidget extends StatelessWidget {
  final double size;
  const MiniReadingBrainWidget({super.key, this.size = 50});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.w,
      height: size.w,
      child: CustomPaint(
        painter: MiniReadingBrainPainter(),
      ),
    );
  }
}

class MiniReadingBrainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cX = w / 2;
    final double cY = h / 2;

    final Paint fill = Paint()..color = const Color(0xFF4FC3F7); // Reading cyan
    final Paint outline = Paint()
      ..color = ColorConstants.black121212
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0.w;

    final Path lobes = Path();
    lobes.addOval(Rect.fromCircle(center: Offset(cX, cY), radius: w * 0.35));
    lobes.addOval(Rect.fromCircle(center: Offset(cX - w * 0.22, cY - h * 0.18), radius: w * 0.18));
    lobes.addOval(Rect.fromCircle(center: Offset(cX + w * 0.22, cY - h * 0.18), radius: w * 0.18));
    lobes.addOval(Rect.fromCircle(center: Offset(cX - w * 0.22, cY + h * 0.18), radius: w * 0.16));
    lobes.addOval(Rect.fromCircle(center: Offset(cX + w * 0.22, cY + h * 0.18), radius: w * 0.16));

    canvas.drawPath(lobes, fill);
    canvas.drawPath(lobes, outline);

    // Reading eyes (looking down)
    final double eyeY = cY - h * 0.04;
    canvas.drawCircle(Offset(cX - w * 0.12, eyeY + 2.h), w * 0.05, outline);
    canvas.drawCircle(Offset(cX + w * 0.12, eyeY + 2.h), w * 0.05, outline);

    // Little smile
    final Path mouth = Path();
    mouth.arcTo(
      Rect.fromLTWH(cX - w * 0.05, eyeY + h * 0.06, w * 0.1, h * 0.06),
      0.1,
      2.9,
      false,
    );
    canvas.drawPath(mouth, outline);

    // Mini Book
    final Paint book = Paint()..color = const Color(0xFFFFB74D); // Orange book
    final Rect bookRect = Rect.fromLTWH(cX - w * 0.18, cY + h * 0.12, w * 0.36, h * 0.2);
    canvas.drawRect(bookRect, book);
    canvas.drawRect(bookRect, outline);

    // Center divider
    canvas.drawLine(Offset(cX, cY + h * 0.12), Offset(cX, cY + h * 0.32), outline);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Mini Meditating Brain for Benefit list
class MiniMeditatingBrainWidget extends StatelessWidget {
  final double size;
  const MiniMeditatingBrainWidget({super.key, this.size = 50});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.w,
      height: size.w,
      child: CustomPaint(
        painter: MiniMeditatingBrainPainter(),
      ),
    );
  }
}

class MiniMeditatingBrainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cX = w / 2;
    final double cY = h / 2;

    final Paint fill = Paint()..color = const Color(0xFF29B6F6); // Meditating cyan
    final Paint outline = Paint()
      ..color = ColorConstants.black121212
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0.w;

    final Path lobes = Path();
    lobes.addOval(Rect.fromCircle(center: Offset(cX, cY), radius: w * 0.35));
    lobes.addOval(Rect.fromCircle(center: Offset(cX - w * 0.22, cY - h * 0.18), radius: w * 0.18));
    lobes.addOval(Rect.fromCircle(center: Offset(cX + w * 0.22, cY - h * 0.18), radius: w * 0.18));
    lobes.addOval(Rect.fromCircle(center: Offset(cX - w * 0.22, cY + h * 0.18), radius: w * 0.16));
    lobes.addOval(Rect.fromCircle(center: Offset(cX + w * 0.22, cY + h * 0.18), radius: w * 0.16));

    canvas.drawPath(lobes, fill);
    canvas.drawPath(lobes, outline);

    // Meditating closed peaceful eyes (arcs)
    final double eyeY = cY - h * 0.04;
    canvas.drawPath(
      Path()
        ..arcTo(Rect.fromCircle(center: Offset(cX - w * 0.12, eyeY), radius: w * 0.06), 0.1, 2.9, false),
      outline,
    );
    canvas.drawPath(
      Path()
        ..arcTo(Rect.fromCircle(center: Offset(cX + w * 0.12, eyeY), radius: w * 0.06), 0.1, 2.9, false),
      outline,
    );

    // Serene small smile
    final Path mouth = Path();
    mouth.arcTo(
      Rect.fromLTWH(cX - w * 0.04, eyeY + h * 0.05, w * 0.08, h * 0.05),
      0.1,
      2.9,
      false,
    );
    canvas.drawPath(mouth, outline);

    // Crossed meditating legs outline at bottom
    final Path legs = Path();
    legs.moveTo(cX - w * 0.26, cY + h * 0.25);
    legs.quadraticBezierTo(cX, cY + h * 0.42, cX + w * 0.26, cY + h * 0.25);
    legs.moveTo(cX - w * 0.26, cY + h * 0.25);
    legs.quadraticBezierTo(cX - w * 0.13, cY + h * 0.35, cX, cY + h * 0.26);
    legs.moveTo(cX + w * 0.26, cY + h * 0.25);
    legs.quadraticBezierTo(cX + w * 0.13, cY + h * 0.35, cX, cY + h * 0.26);
    canvas.drawPath(legs, outline);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
