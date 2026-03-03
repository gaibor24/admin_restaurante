import 'package:admin_app/ui/pages/products/products/view/products_view.dart';
import 'package:admin_app/ui/pages/welcome/splash/view/splash_view.dart';
import 'package:admin_app/ui/widgets/layouts/app_layout.dart';
import 'package:flutter/material.dart';

import '../../pages/auth/login/view/login_view.dart';
import '../../pages/staff/available_staff/view/available_staff_view.dart';
import 'app_router_name.dart';
import 'navigation_page_default.dart';
import 'navigation_utils.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Map<String, dynamic> arg = settings.arguments is Map<String, dynamic>
        ? settings.arguments as Map<String, dynamic>
        : {};

    switch (settings.name) {
      case AppRouterName.splash:
        return NavigationUtils.pushNamedWithSlideFadeAnimation(
          settings,
          SplashView(),
        );

      case AppRouterName.home:
        return NavigationUtils.pushNamedWithSlideFadeAnimation(
          settings,
          AppLayout(),
        );

      case AppRouterName.staff:
        return NavigationUtils.pushNamedWithSlideFadeAnimation(
          settings,
          AvailableStaffView(),
        );

      case AppRouterName.products:
        return NavigationUtils.pushNamedWithSlideFadeAnimation(
          settings,
          ProductsView(),
        );

      case AppRouterName.login:
        return NavigationUtils.pushNamedWithSlideFadeAnimation(
          settings,
          LoginView(),
        );

      default:
        return NavigationUtils.pushNamedWithSlideFadeAnimation(
          settings,
          const NavigationPageDefault(),
        );
    }
  }
}
