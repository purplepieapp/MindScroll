import 'package:flutter/material.dart';
import 'package:mind_scroll/app.dart';
import 'package:mind_scroll/src/generated/i18n/app_localizations.dart';

BuildContext context = appRouter.navigatorKey.currentState!.context;

class GlobalConstant {
  static BuildContext get currentContext => appRouter.navigatorKey.currentState!.context;

  static AppLocalizations appLocalizations = AppLocalizations.of(context)!;

  static FocusScopeNode get focusScopeNode => FocusScope.of(currentContext);
}