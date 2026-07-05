import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mind_scroll/core/constants/color_constants.dart';
import 'package:mind_scroll/core/constants/common_style.dart';
import 'package:mind_scroll/src/generated/i18n/app_localizations.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.translate,
            color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.8),
            size: 15.w,
          ),
          SizedBox(width: 6.w),
          Text(
            l10n.english,
            style: style12WithPoppinsW600(
              color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.8),
            ),
          ),
          SizedBox(width: 2.w),
          Icon(
            Icons.keyboard_arrow_down,
            color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.5),
            size: 16.w,
          ),
        ],
      ),
    );
  }
}
