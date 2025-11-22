import 'package:easacc_task/modules/auth/screens/login.dart';
import 'package:easacc_task/modules/settings/screens/scanned_devices.dart';
import 'package:easacc_task/modules/settings/screens/settings.dart';
import 'package:easacc_task/modules/settings/screens/webview_browser.dart';
import 'package:flutter/cupertino.dart';

class RouteManager {
  RouteManager._();
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static Future<dynamic> goTo(
    String routeName, {
    GlobalKey<NavigatorState>? navKey,
    Object? arguments,
  }) async {
    if (navKey == null) {
      return await navigatorKey.currentState!.pushNamed(
        routeName,
        arguments: arguments,
      );
    } else {
      return await navKey.currentState!.pushNamed(
        routeName,
        arguments: arguments,
      );
    }
  }

  static Future<dynamic> replace(
    String routeName, {
    GlobalKey<NavigatorState>? navKey,
    Object? arguments,
  }) async {
    if (navKey == null) {
      return await navigatorKey.currentState!.pushReplacementNamed(
        routeName,
        arguments: arguments,
      );
    } else {
      return await navKey.currentState!.pushReplacementNamed(
        routeName,
        arguments: arguments,
      );
    }
  }

  static Future<dynamic> replaceUntilOrAll(
    String routeName, {
    GlobalKey<NavigatorState>? navKey,
    String? until,
    Object? arguments,
  }) async {
    if (navKey == null) {
      return await navigatorKey.currentState!.pushNamedAndRemoveUntil(
        routeName,
        (route) {
          if (until != null) {
            return route.settings.name == until;
          } else {
            return false;
          }
        },
        arguments: arguments,
      );
    } else {
      return await navKey.currentState!.pushNamedAndRemoveUntil(routeName, (
        route,
      ) {
        if (until != null) {
          return route.settings.name == until;
        } else {
          return false;
        }
      }, arguments: arguments);
    }
  }

  static void popUntil(String? routeName, {GlobalKey<NavigatorState>? navKey}) {
    if (navKey == null) {
      navigatorKey.currentState!.popUntil((route) {
        if (routeName != null) {
          return route.settings.name == routeName;
        } else {
          return false;
        }
      });
    } else {
      navKey.currentState!.popUntil((route) {
        if (routeName != null) {
          return route.settings.name == routeName;
        } else {
          return false;
        }
      });
    }
  }

  static void pop({Object? result, GlobalKey<NavigatorState>? navKey}) {
    if (navKey == null) {
      navigatorKey.currentState!.pop(result);
    } else {
      navKey.currentState!.pop(result);
    }
  }

  static bool canPop({GlobalKey<NavigatorState>? navKey}) {
    if (navKey == null) {
      return navigatorKey.currentState!.canPop();
    } else {
      return navKey.currentState!.canPop();
    }
  }

  static const String login = '/';
  static const String settings = '/settings';
  static const String webview = '/webview';
  static const String scanDevices = '/scanDevices';

  static Route<dynamic>? Function(RouteSettings)? onGenerateGlobalRoute =
      (routeSettings) {
        return CupertinoPageRoute(
          settings: routeSettings,
          builder: (context) {
            switch (routeSettings.name) {
              case settings:
                return const SettingsScreen();
              case scanDevices:
                return const ScannedDevicesScreen();
              case webview:
                final link = routeSettings.arguments.toString();
                return WebviewBrowserScreen(link: link);
              case login:
              default:
                return const LoginScreen();
            }
          },
        );
      };
}

typedef RouteHandler =
    Widget Function(RouteSettings settings, BuildContext context);
