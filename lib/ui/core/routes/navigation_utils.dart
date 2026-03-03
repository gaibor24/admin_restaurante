import 'package:flutter/material.dart';

class NavigationUtils {
  static PageRouteBuilder pushNamedWithSlideFadeAnimation(
    RouteSettings settings,
    Widget page, {
    bool isAnimationBottom = false,
  }) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),
      reverseTransitionDuration: const Duration(milliseconds: 400),
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        // Movimiento (slide)
        final offsetAnimation = Tween<Offset>(
          begin: _animation(isAnimationBottom: isAnimationBottom),
          end: Offset.zero,
        ).animate(curved);

        // Opacidad (fade)
        final opacityAnimation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(curved);

        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(opacity: opacityAnimation, child: child),
        );
      },
    );
  }

  static Offset _animation({bool isAnimationBottom = false}) {
    if (isAnimationBottom) {
      return const Offset(0.0, 0.15); // Más corto, más natural
    } else {
      return const Offset(0.1, 0.0);
    }
  }

  static Future<void> updatePhotoGo(BuildContext context) async {
    // await Navigator.pushNamed(
    //   context,
    //   AppRouterName.updatePhoto,
    //   arguments: {
    //     'update': update,
    //   },
    // );
  }
}
