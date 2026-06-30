import 'package:auto_route/auto_route.dart';
import 'package:flutter_tmp/router/auth_gaurd.dart';

import 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  AppRouter({required this.authGuard});

  final AuthGuard authGuard;
  @override
  List<AutoRoute> get routes => [
    AutoRoute(initial: true, page: SplashRoute.page),
    AutoRoute(page: HomeRoute.page, guards: [authGuard]),
    AutoRoute(page: AboutRoute.page),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: ConfirmationRoute.page),
    AutoRoute(page: NetworkFailureRoute.page),
  ];
}
