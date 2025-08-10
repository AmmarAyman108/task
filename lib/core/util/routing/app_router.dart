import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/di/di.dart';
import 'package:task/core/util/routing/routes.dart';
import 'package:task/features/search/presentation/cubit/search_cubit.dart';
import 'package:task/features/search/presentation/views/search_view.dart';
import 'package:task/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:task/features/splash/presentation/views/splash_view.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    // final arguments = settings.arguments;

    switch (settings.name) {
      case Routes.splashView:
        return _buildRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => getIt<SplashCubit>(),
                child: const SplashView(),
              ),
        );
      case Routes.searchView:
        return _buildRoute(
          builder:
              (_) => BlocProvider(
                create:
                    (context) =>
                        getIt<SearchCubit>()..fetchSubCategories(context),
                child: const SearchView(),
              ),
        );

      default:
        return _buildRoute(
          builder:
              (_) => Scaffold(
                body: Center(
                  child: Text('No route defined for ${settings.name}'),
                ),
              ),
        );
    }
  }

  PageRoute _buildRoute({required WidgetBuilder builder}) {
    return MaterialPageRoute(builder: builder);
  }
}
