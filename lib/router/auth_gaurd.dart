import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_tmp/router/app_router.gr.dart';
import 'package:flutter_tmp/states/user/user_cubit.dart';

class AuthGuard extends AutoRouteGuard {
  AuthGuard({required this.auth});

  final UserCubit auth;

  @override
  FutureOr<void> onNavigation(NavigationResolver resolver, StackRouter router) {
    switch (auth.state) {
      case Authenticated():
        resolver.next();
      case RequireConfirmation():
        resolver.redirectUntil(const ConfirmationRoute());
      case FailedToLoad():
        resolver.redirectUntil(const NetworkFailureRoute());
      default:
        // Initial, Loading, Unauthenticated → force login.
        resolver.redirectUntil(const LoginRoute());
    }
  }
}
