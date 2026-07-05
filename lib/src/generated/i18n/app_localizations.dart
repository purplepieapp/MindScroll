import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'i18n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Mind Scroll'**
  String get appName;

  /// No description provided for @splashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scroll Less, Live More'**
  String get splashSubtitle;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Scroll Less, Live More.'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reconnect with reality. Mind Scroll helps you track and master your digital habits.'**
  String get welcomeSubtitle;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @welcomeToApp.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Mind Scroll'**
  String get welcomeToApp;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue With Google'**
  String get continueWithGoogle;

  /// No description provided for @privacyPolicyAgreement.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you have read and agree to our Privacy Policy'**
  String get privacyPolicyAgreement;

  /// No description provided for @needHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help?'**
  String get needHelp;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Wake up with a clear, focused mind'**
  String get onboardingTitle1;

  /// No description provided for @onboardingSubtitle1.
  ///
  /// In en, this message translates to:
  /// **'Every morning is a fresh start to protect your attention and stay present.'**
  String get onboardingSubtitle1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Then, the infinite scroll begins...'**
  String get onboardingTitle2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Unconscious scrolling drains your energy'**
  String get onboardingTitle3;

  /// No description provided for @reelsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} reels'**
  String reelsCount(int count);

  /// No description provided for @reelsCountPlus.
  ///
  /// In en, this message translates to:
  /// **'{count}+ reels'**
  String reelsCountPlus(int count);

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @support_is_currently_offline.
  ///
  /// In en, this message translates to:
  /// **'Support is currently offline. Please try again later.'**
  String get support_is_currently_offline;

  /// No description provided for @onboardingTitle4.
  ///
  /// In en, this message translates to:
  /// **'Losing focus on things that truly matter'**
  String get onboardingTitle4;

  /// No description provided for @onboardingTitle5.
  ///
  /// In en, this message translates to:
  /// **'Take back control from the algorithms'**
  String get onboardingTitle5;

  /// No description provided for @onboardingTitle6.
  ///
  /// In en, this message translates to:
  /// **'Build healthier habits with Mind Scroll'**
  String get onboardingTitle6;

  /// No description provided for @onboardingSubtitle6.
  ///
  /// In en, this message translates to:
  /// **'Reclaim your focus, one scroll at a time.'**
  String get onboardingSubtitle6;

  /// No description provided for @onboardingTitle7.
  ///
  /// In en, this message translates to:
  /// **'Support our mission'**
  String get onboardingTitle7;

  /// No description provided for @onboardingSubtitle7.
  ///
  /// In en, this message translates to:
  /// **'Help more people break free from doomscrolling by rating us.'**
  String get onboardingSubtitle7;

  /// No description provided for @letsDoThisButton.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Do This!'**
  String get letsDoThisButton;

  /// No description provided for @submitRatingButton.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitRatingButton;

  /// No description provided for @chipStaySharp.
  ///
  /// In en, this message translates to:
  /// **'🧠 Work & Study'**
  String get chipStaySharp;

  /// No description provided for @chipBePresent.
  ///
  /// In en, this message translates to:
  /// **'❤️ Real Connections'**
  String get chipBePresent;

  /// No description provided for @chipClearMind.
  ///
  /// In en, this message translates to:
  /// **'✌️ Inner Peace'**
  String get chipClearMind;

  /// No description provided for @chipImprovedSleep.
  ///
  /// In en, this message translates to:
  /// **'😴 Quality Sleep'**
  String get chipImprovedSleep;

  /// No description provided for @chipFocusBetter.
  ///
  /// In en, this message translates to:
  /// **'🧘 Mindful Habits'**
  String get chipFocusBetter;

  /// No description provided for @benefitSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep calmly and wake up refreshed'**
  String get benefitSleepTitle;

  /// No description provided for @benefitFocusTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus deeply on your daily goals'**
  String get benefitFocusTitle;

  /// No description provided for @benefitMentalHealthTitle.
  ///
  /// In en, this message translates to:
  /// **'Improve your mental well-being'**
  String get benefitMentalHealthTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
