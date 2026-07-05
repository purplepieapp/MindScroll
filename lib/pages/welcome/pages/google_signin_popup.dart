import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mind_scroll/components/common_button_view.dart';
import 'package:mind_scroll/core/constants/assets_constants.dart';
import 'package:mind_scroll/core/constants/color_constants.dart';
import 'package:mind_scroll/core/constants/common_style.dart';
import 'package:mind_scroll/navigator/app_router.gr.dart';
import 'package:mind_scroll/src/generated/i18n/app_localizations.dart';

class GoogleSignInPopup extends StatelessWidget {
  const GoogleSignInPopup({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: ColorConstants.black121212,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.r),
          topRight: Radius.circular(32.r),
        ),
        boxShadow: [
          BoxShadow(
            color: ColorConstants.black000000.withValues(alpha: 0.5),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 48.w,
              height: 4.h,
              margin: EdgeInsets.only(bottom: 8.h),
              decoration: BoxDecoration(
                color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            
            // "Need help?" and Top actions
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        l10n.support_is_currently_offline,
                        style: style14WithPoppinsW500(color: ColorConstants.whiteFFFFFF),
                      ),
                      backgroundColor: ColorConstants.black242424,
                    ),
                  );
                },
                child: Text(
                  l10n.needHelp,
                  style: style14WithPoppinsW400(
                    color: ColorConstants.grey94A3B8,
                    decoration: TextDecoration.underline,
                    decorationColor: ColorConstants.grey94A3B8,
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),

            // Welcome Text / Title
            Text(
              l10n.welcomeToApp,
              style: style24WithPoppinsW700(
                color: ColorConstants.whiteFFFFFF,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),

            CommonButtonView(
              text: l10n.continueWithGoogle,
              onPressed: () {
                Navigator.pop(context);
                context.router.push(const OnboardingRoute());
              },
              icon: null,
              borderRadius: 28.sp,
              textStyle: style16WithPoppinsW600(
                color: ColorConstants.black000000,
              ),
              width: double.infinity,
              height: 58.h,
              trailing: const GoogleLogoWidget(size: 18),
            ),
            SizedBox(height: 24.h),

            // Privacy Policy & Terms Link
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: style12WithPoppinsW400(
                    color: ColorConstants.grey94A3B8,
                  ).copyWith(height: 1.5),
                  children: [
                    const TextSpan(text: 'By continuing, you have read and agree to our '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: style12WithPoppinsW600(
                        color: ColorConstants.primaryColor,
                      ).copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: ColorConstants.primaryColor,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Opening Privacy Policy...',
                                style: style14WithPoppinsW500(color: ColorConstants.whiteFFFFFF),
                              ),
                              backgroundColor: ColorConstants.black242424,
                            ),
                          );
                        },
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12.h),
          ],
        ),
      ),
    );
  }
}

class GoogleLogoWidget extends StatelessWidget {
  final double size;
  const GoogleLogoWidget({super.key, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.w + 12.w,
      height: size.h + 12.h,
      padding: EdgeInsets.all(6.w),
      decoration: const BoxDecoration(
        color: ColorConstants.whiteFFFFFF,
        shape: BoxShape.circle,
      ),
      child: Image.asset(
        AssetsConstants.googleIcon,
        fit: BoxFit.contain,
      ),
    );
  }
}
