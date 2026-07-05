import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mind_scroll/core/constants/assets_constants.dart';
import 'package:mind_scroll/core/constants/color_constants.dart';

class SocialIconsRow extends StatelessWidget {
  const SocialIconsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialButton(AssetsConstants.instagramIcon, () {
          // Instagram link
        }),
        SizedBox(width: 24.w),
        _buildSocialButton(AssetsConstants.youtubeShortsIcon, () {
          // YouTube Shorts link
        }),
        SizedBox(width: 24.w),
        _buildSocialButton(AssetsConstants.facebookIcon, () {
          // Facebook link
        }),
      ],
    );
  }

  Widget _buildSocialButton(String assetPath, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46.w,
        height: 46.w,
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.05),
          shape: BoxShape.circle,
          border: Border.all(
            color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.1),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Image.asset(
          assetPath,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
