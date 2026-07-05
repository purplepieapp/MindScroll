import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mind_scroll/components/common_button_view.dart';
import 'package:mind_scroll/components/fade_slide_transition.dart';
import 'package:mind_scroll/core/constants/color_constants.dart';
import 'package:mind_scroll/core/constants/common_style.dart';
import 'package:mind_scroll/navigator/app_router.gr.dart';
import 'package:mind_scroll/pages/onboarding/widgets/cartoon_brain_widget.dart';
import 'package:mind_scroll/src/generated/i18n/app_localizations.dart';

@RoutePage()
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with SingleTickerProviderStateMixin {
  int _stateIndex = 0; // 0 to 6
  late AnimationController _counterController;
  late Animation<double> _counterAnimation;
  int _startCount = 0;
  int _endCount = 0;
  int _rating = 0; // rating screen selected stars

  @override
  void initState() {
    super.initState();
    _counterController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _counterAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _counterController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _counterController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_stateIndex == 0) {
      setState(() {
        _stateIndex = 1;
        _startCount = 0;
        _endCount = 250;
      });
      _counterController.reset();
      _counterController.forward();
    } else if (_stateIndex == 1) {
      setState(() {
        _stateIndex = 2;
        _startCount = 250;
        _endCount = 500;
      });
      _counterController.reset();
      _counterController.forward();
    } else if (_stateIndex < 6) {
      setState(() {
        _stateIndex++;
      });
    } else {
      // Completed - transition back to Welcome screen
      context.router.replace(const WelcomeRoute());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _rating > 0 
                ? 'Thank you for your $_rating-star rating! Onboarding completed.'
                : 'Onboarding completed! Welcome to Mind Scroll.',
            style: style14WithPoppinsW500(color: ColorConstants.whiteFFFFFF),
          ),
          backgroundColor: ColorConstants.primaryGradientEnd,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Resolve texts based on _stateIndex
    String titleText = '';
    String? subtitleText;
    switch (_stateIndex) {
      case 0:
        titleText = l10n.onboardingTitle1;
        subtitleText = l10n.onboardingSubtitle1;
        break;
      case 1:
        titleText = l10n.onboardingTitle2;
        break;
      case 2:
        titleText = l10n.onboardingTitle3;
        break;
      case 3:
        titleText = l10n.onboardingTitle4;
        break;
      case 4:
        titleText = l10n.onboardingTitle5;
        break;
      case 5:
        titleText = l10n.onboardingTitle6;
        subtitleText = l10n.onboardingSubtitle6;
        break;
      case 6:
        titleText = l10n.onboardingTitle7;
        subtitleText = l10n.onboardingSubtitle7;
        break;
    }

    // Resolve Button Text
    String buttonText = l10n.continueButton;
    if (_stateIndex == 5) {
      buttonText = l10n.letsDoThisButton;
    } else if (_stateIndex == 6) {
      buttonText = l10n.submitRatingButton;
    }

    return Scaffold(
      backgroundColor: ColorConstants.scaffoldBackground,
      body: SafeArea(
        child: FadeSlideTransition(
          duration: const Duration(milliseconds: 800),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Column(
              children: [
                SizedBox(height: 16.h),

                // Animated Text Switcher for titles
                Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0.0, 0.15),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: Text(
                      titleText,
                      key: ValueKey<int>(_stateIndex),
                      style: style30WithPoppinsW600(
                        color: ColorConstants.whiteFFFFFF,
                      ).copyWith(height: 1.25),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                // Subtitle if available (Screen 5 & 6)
                if (subtitleText != null) ...[
                  Container(height: 4.h),
                  Text(
                    subtitleText,
                    style: style14WithPoppinsW400(
                      color: ColorConstants.grey94A3B8,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
                Container(height: 16.h),

                // Display Reels counter on Screen 1, 2, 3 only
                if (_stateIndex <= 2) ...[
                  AnimatedBuilder(
                    animation: _counterAnimation,
                    builder: (context, child) {
                      final currentCount = _stateIndex == 0
                          ? 0
                          : (_startCount + (_counterAnimation.value * (_endCount - _startCount))).toInt();

                      return Container(
                        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
                        decoration: BoxDecoration(
                          color: ColorConstants.primaryGradientStart.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: ColorConstants.primaryGradientStart.withValues(alpha: 0.25),
                            width: 1.5.w,
                          ),
                        ),
                        child: Text(
                          currentCount >= 500
                              ? l10n.reelsCountPlus(500)
                              : l10n.reelsCount(currentCount),
                          style: style16WithPoppinsW600(
                            color: ColorConstants.primaryColor,
                          ),
                        ),
                      );
                    },
                  ),
                ],

                const Spacer(),

                // Middle interactive content block based on screen state
                Expanded(
                  flex: 12,
                  child: Center(
                    child: _buildMiddleContent(l10n),
                  ),
                ),

                const Spacer(),

                // Bottom Subtitle description (For screen index 2 dopamine loop warning)
                if (_stateIndex == 2)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                    child: Text(
                      "Scrolling triggers dopamine release, trapping your brain in an infinite feedback loop.",
                      style: style14WithPoppinsW400(
                        color: ColorConstants.grey94A3B8,
                      ).copyWith(height: 1.5),
                      textAlign: TextAlign.center,
                    ),
                  ),
                Container(height: 12.h),

                // Action Continue / Submit Button
                CommonButtonView(
                  text: buttonText,
                  onPressed: _onContinue,
                  width: double.infinity,
                  height: 56.h,
                ),
                Container(height: 12.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMiddleContent(AppLocalizations l10n) {
    if (_stateIndex == 3) {
      // Screen 4: Grid / Wrap flow of things that matter (No horizontal scrolling)
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            alignment: WrapAlignment.center,
            children: [
              _buildGlassmorphicChip(l10n.chipStaySharp),
              _buildGlassmorphicChip(l10n.chipBePresent),
              _buildGlassmorphicChip(l10n.chipClearMind),
              _buildGlassmorphicChip(l10n.chipImprovedSleep),
              _buildGlassmorphicChip(l10n.chipFocusBetter),
            ],
          ),
        ],
      );
    } else if (_stateIndex == 5) {
      // Screen 6: Benefits List Layout
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildBenefitItem(const MiniSleepingBrainWidget(), l10n.benefitSleepTitle),
          _buildBenefitItem(const MiniReadingBrainWidget(), l10n.benefitFocusTitle),
          _buildBenefitItem(const MiniMeditatingBrainWidget(), l10n.benefitMentalHealthTitle),
        ],
      );
    } else if (_stateIndex == 6) {
      // Screen 7: Give us a rating (excited star-eyed brain + star bar)
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CartoonBrainWidget(
            state: 4, // Excited star eyes
            size: 210,
          ),
          Container(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              final starIndex = index + 1;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _rating = starIndex;
                  });
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: TweenAnimationBuilder<double>(
                    duration: const Duration(milliseconds: 150),
                    tween: Tween<double>(
                      begin: 1.0,
                      end: _rating >= starIndex ? 1.2 : 1.0,
                    ),
                    builder: (context, scale, child) {
                      return Transform.scale(
                        scale: scale,
                        child: Icon(
                          _rating >= starIndex ? Icons.star_rounded : Icons.star_outline_rounded,
                          color: _rating >= starIndex
                              ? const Color(0xFFFBBC05) // Gold fill
                              : ColorConstants.grey94A3B8,
                          size: 40.w,
                        ),
                      );
                    },
                  ),
                ),
              );
            }),
          ),
        ],
      );
    } else {
      // Screens 0, 1, 2, 4 use the main character widget
      int brainState = 0;
      if (_stateIndex == 1) {
        brainState = 1; // Hypnotized
      } else if (_stateIndex == 2) {
        brainState = 2; // Exhausted
      } else if (_stateIndex == 4) {
        brainState = 3; // Cool sunglasses
      }

      return CartoonBrainWidget(
        state: brainState,
        size: 230,
      );
    }
  }

  Widget _buildGlassmorphicChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.1),
          width: 1.2.w,
        ),
      ),
      child: Text(
        text,
        style: style16WithPoppinsW600(
          color: ColorConstants.whiteFFFFFF,
        ),
      ),
    );
  }

  Widget _buildBenefitItem(Widget iconWidget, String text) {
    return Container(
      margin: EdgeInsets.only(bottom: 14.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: ColorConstants.whiteFFFFFF.withValues(alpha: 0.06),
          width: 1.2.w,
        ),
      ),
      child: Row(
        children: [
          iconWidget,
          SizedBox(width: 18.w),
          Expanded(
            child: Text(
              text,
              style: style16WithPoppinsW600(
                color: ColorConstants.whiteFFFFFF,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
