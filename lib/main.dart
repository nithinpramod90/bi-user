import 'dart:developer';
import 'package:brands_info/bindings/api_binding.dart';
import 'package:brands_info/presentation/splash/splash_screenv1.dart';
import 'package:brands_info/theme/theme.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart' as sizer;
import 'package:in_app_update/in_app_update.dart'; // ADD THIS

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ApiBinding().dependencies(); // Registers ApiService

  // Set portrait orientation
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    DevicePreview(
      enabled: false,
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _checkForUpdate(); // Check for update on startup
  }

  Future<void> _checkForUpdate() async {
    try {
      AppUpdateInfo updateInfo = await InAppUpdate.checkForUpdate();
      if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable &&
          updateInfo.immediateUpdateAllowed) {
        log("Immediate update available. Triggering update.");
        await InAppUpdate.performImmediateUpdate();
      }
    } catch (e) {
      log("Update check failed: $e");
      // Optionally show a dialog/snackbar or handle error silently
    }
  }

  @override
  Widget build(BuildContext context) {
    return sizer.Sizer(
      builder: (context, orientation, screenType) {
        bool isTablet = screenType == sizer.ScreenType.tablet;
        var currentOrientation = MediaQuery.of(context).orientation;
        log("The device is currently Tablet: $isTablet, "
            "Orientation: ${currentOrientation == Orientation.portrait ? "Portrait" : "Landscape"}");

        return GetMaterialApp(
          useInheritedMediaQuery: true,
          builder: DevicePreview.appBuilder,
          locale: DevicePreview.locale(context),
          debugShowCheckedModeBanner: false,
          title: 'BrandsInfo',
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.lightTheme,
          themeMode: ThemeMode.system,
          home: SplashScreenv1(),
          navigatorObservers: [routeObserver],
        );
      },
    );
  }
}
