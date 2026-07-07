import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_nav_di/app/home_shell_page.dart';
import 'package:flutter_nav_di/auth/auth_service.dart';
import 'package:flutter_nav_di/core/di/injection.dart';
import 'package:flutter_nav_di/features/home/presentation/home_screen.dart';
import 'package:flutter_nav_di/features/profile/presentation/profile_screen.dart';
import 'package:flutter_nav_di/features/splash/presentation/splash_screen.dart';
import 'package:flutter_nav_di/features/detail/presentation/detail_screen.dart';

part 'router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends _$AppRouter {
  AppRouter({super.navigatorKey});

  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: SplashRoute.page, initial: true),
        AutoRoute(page: HomeShellRoute.page, children: [
          AutoRoute(page: HomeRoute.page, initial: true),
          AutoRoute(page: ProfileRoute.page),
        ]),
        AutoRoute(page: DetailRoute.page),
      ];

  List<AutoRouteGuard> get guards => [
        AutoRouteGuard.simple((resolver, router) {
          final authService = getIt<AuthService>();
          if (resolver.route.name == ProfileRoute.name && !authService.isAuthenticated) {
            router.replace(HomeRoute());
            return;
          }
          resolver.next();
        }),
      ];
}
