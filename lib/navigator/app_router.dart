import 'package:auto_route/auto_route.dart';

import 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AdaptiveRoute(page: SplashRoute.page, initial: true),
    AdaptiveRoute(page: WelcomeRoute.page),
    AdaptiveRoute(page: OnboardingRoute.page),
  ];
}
