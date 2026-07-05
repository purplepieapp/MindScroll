import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mind_scroll/core/constants/assets_constants.dart';
import 'package:mind_scroll/core/constants/color_constants.dart';

class MindScrollAnimatedLogo extends StatefulWidget {
  final double size;
  const MindScrollAnimatedLogo({super.key, this.size = 180});

  @override
  State<MindScrollAnimatedLogo> createState() => _MindScrollAnimatedLogoState();
}

class _MindScrollAnimatedLogoState extends State<MindScrollAnimatedLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _floatAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: -8.0, end: 8.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _glowAnimation = Tween<double>(begin: 15.0, end: 32.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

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
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: Container(
            width: widget.size.w,
            height: widget.size.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: ColorConstants.primaryGradientStart.withValues(alpha: 0.3),
                  blurRadius: _glowAnimation.value,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: ColorConstants.primaryGradientEnd.withValues(alpha: 0.15),
                  blurRadius: _glowAnimation.value * 1.5,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                AssetsConstants.logo,
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      },
    );
  }
}
