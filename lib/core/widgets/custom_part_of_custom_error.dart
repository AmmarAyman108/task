import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task/core/util/extensions/media_query.dart';
import 'package:task/core/util/extensions/themes.dart';

import '../../generated/locale_keys.g.dart';
import '../constants/app_assets.dart';

class CustomPartOfCustomError extends StatelessWidget {
  final String error;
  const CustomPartOfCustomError({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          error == LocaleKeys.noInternetError.tr()
              ? AppAssets.noInternet
              : error == LocaleKeys.notFoundError.tr()
              ? AppAssets.notFoundErrror
              : AppAssets.defaultError,
          height:
              error == LocaleKeys.noInternetError.tr()
                  ? context.height / 5.2
                  : context.height / 4.55,
          width:
              error == LocaleKeys.noInternetError.tr()
                  ? context.width / 2.4
                  : context.width / 1.5,
        ),
        SizedBox(height: 5.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 35.w),
          child: Text(
            error,
            style: context.style.headlineMedium!.copyWith(
              color: context.color.secondary,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 5.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Text(
            error == LocaleKeys.noInternetError.tr()
                ? LocaleKeys.youShouldInternet.tr()
                : LocaleKeys.youShouldGlobalProblem.tr(),
            style: context.style.bodyMedium!.copyWith(
              color: context.color.onPrimaryFixed,
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
