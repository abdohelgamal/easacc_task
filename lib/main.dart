import 'dart:async';
import 'dart:io';
import 'package:easacc_task/core/configs/colors_manager.dart';
import 'package:easacc_task/core/resources/route_manager.dart';
import 'package:easacc_task/core/utils/extension_methods.dart';
import 'package:easacc_task/presentation/app_size_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<void> main() async {
  runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    SystemChrome.setEnabledSystemUIMode(
      Platform.isAndroid ? SystemUiMode.edgeToEdge : SystemUiMode.manual,
      overlays: [SystemUiOverlay.bottom, SystemUiOverlay.top],
    );

    SystemChrome.setApplicationSwitcherDescription(
      ApplicationSwitcherDescription(
        label: 'Easacc Task',
        primaryColor: ColorsManager.primary.hex,
      ),
    );

    runApp(const MyApp());
  }, (error, stack) {});
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: RouteManager.navigatorKey,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: RouteManager.onGenerateGlobalRoute,
      builder: (context, child) {
        AppSizeConfig().init(context);
        return MediaQuery(
          // key: ValueKey(settings.languageCode),
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(1.0)),
          child: child!,
        );
      },
    );
  }
}
