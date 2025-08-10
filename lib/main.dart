import 'dart:async';
import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/app.dart';
import 'package:task/core/di/di.dart';
import 'package:task/core/framework/bloc_observer.dart';

import 'core/util/routing/app_router.dart';

/// Easy Localization
/// dart run easy_localization:generate -S assets/translations
/// dart run easy_localization:generate -f keys -o locale_keys.g.dart -S assets/translations

/// dart run build_runner build --delete-conflicting-outputs

void main() async {
  runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      if (Platform.isIOS) {
        SystemChrome.setSystemUIOverlayStyle(
          const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.dark,
            systemNavigationBarColor: Colors.white,
            systemNavigationBarIconBrightness: Brightness.dark,
          ),
        );
      }

      await Future.wait([
        configureDependencies(),
        EasyLocalization.ensureInitialized(),
        ScreenUtil.ensureScreenSize(),
      ]);

      Bloc.observer = MyBlocObserver();
      runApp(
        EasyLocalization(
          useOnlyLangCode: true,
          supportedLocales: const [Locale('ar'), Locale('en')],
          path: 'assets/translations',
          startLocale: const Locale('ar'),
          child: App(appRouter: AppRouter()),
        ),
      );
    },
    (error, stackTrace) {
      debugPrint('Error: $error');
      debugPrint('Stack Trace: $stackTrace');
    },
  );
}
