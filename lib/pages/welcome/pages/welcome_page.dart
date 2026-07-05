import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mind_scroll/components/animated_logo.dart';
import 'package:mind_scroll/components/common_button_view.dart';
import 'package:mind_scroll/components/fade_slide_transition.dart';
import 'package:mind_scroll/core/constants/color_constants.dart';
import 'package:mind_scroll/core/constants/common_style.dart';
import 'package:mind_scroll/pages/welcome/pages/google_signin_popup.dart';
import 'package:mind_scroll/pages/welcome/widgets/social_icons_row.dart';
import 'package:mind_scroll/src/generated/i18n/app_localizations.dart';

@RoutePage()
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: ColorConstants.scaffoldBackground,
      body: SafeArea(
        child: FadeSlideTransition(
          beginY: 40.0,
          duration: const Duration(milliseconds: 1000),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Column(
              children: [
                // Header Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: ColorConstants.primaryGradient,
                      ).createShader(bounds),
                      child: Text(
                        l10n.appName.toUpperCase(),
                        style: style24WithPoppinsW700(
                          color: ColorConstants.whiteFFFFFF,
                        ).copyWith(letterSpacing: 1.5),
                      ),
                    ),
                    // const LanguageSelector(),
                  ],
                ),
                Spacer(),

                MindScrollAnimatedLogo(size: 190),

                Spacer(),

                // Welcome Copy Section
                Text(
                  l10n.welcomeTitle,
                  style: style30WithPoppinsW600(
                    color: ColorConstants.whiteFFFFFF,
                  ).copyWith(height: 1.25),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 12.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Text(
                    l10n.welcomeSubtitle,
                    style: style14WithPoppinsW400(
                      color: ColorConstants.grey94A3B8,
                    ).copyWith(height: 1.5),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 32.h),

                SocialIconsRow(),
                Spacer(),

                CommonButtonView(
                  text: l10n.getStarted,
                  onPressed: () {
                    _showGoogleSignInBottomSheet(context);
                  },
                  width: double.infinity,
                  height: 56.h,
                ),
                SizedBox(height: 12.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showGoogleSignInBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const GoogleSignInPopup(),
    );
  }
}
