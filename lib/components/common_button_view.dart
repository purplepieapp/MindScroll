import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mind_scroll/core/constants/color_constants.dart';
import 'package:mind_scroll/core/constants/common_style.dart';

class CommonButtonView extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final Widget? icon;
  final Widget? trailing;
  final List<Color>? gradientColors;
  final Color? backgroundColor;
  final double? width;
  final double? height;
  final TextStyle? textStyle;
  final double borderRadius;
  final Border? border;

  const CommonButtonView({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.trailing,
    this.gradientColors,
    this.backgroundColor,
    this.width,
    this.height,
    this.textStyle,
    this.borderRadius = 28,
    this.border,
  });

  @override
  State<CommonButtonView> createState() => _CommonButtonViewState();
}

class _CommonButtonViewState extends State<CommonButtonView> with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (widget.onPressed != null) {
      _scaleController.forward();
    }
  }

  void _onTapUp(TapUpDetails details) {
    if (widget.onPressed != null) {
      _scaleController.reverse().then((_) {
        if (mounted) {
          widget.onPressed!();
        }
      });
    }
  }

  void _onTapCancel() {
    if (widget.onPressed != null) {
      _scaleController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasGradient = widget.gradientColors != null || (widget.gradientColors == null && widget.backgroundColor == null);
    final defaultGradient = ColorConstants.primaryGradient;

    Widget buttonChild = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.icon != null) ...[
          widget.icon!,
          SizedBox(width: 10.w),
        ],
        Text(
          widget.text,
          style: widget.textStyle ??
              style16WithPoppinsW600(
                color: ColorConstants.black000000,
              ),
        ),
        if (widget.trailing != null) ...[
          SizedBox(width: 10.w),
          widget.trailing!,
        ],
      ],
    );

    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: Container(
          width: widget.width ?? double.infinity,
          height: widget.height ?? 56.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius.r),
            border: widget.border,
            color: hasGradient ? null : (widget.backgroundColor ?? ColorConstants.primaryGradientStart),
            gradient: hasGradient
                ? LinearGradient(
                    colors: widget.gradientColors ?? defaultGradient,
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  )
                : null,
            boxShadow: [
              BoxShadow(
                color: (widget.backgroundColor ?? ColorConstants.primaryGradientStart).withValues(alpha: 0.25),
                blurRadius: 12,
                spreadRadius: 1,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: buttonChild,
        ),
      ),
    );
  }
}
