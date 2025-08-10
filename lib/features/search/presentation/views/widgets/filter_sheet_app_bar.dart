import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/core/util/extensions/on_tap.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/generated/locale_keys.g.dart';

class FilterSheetAppBar extends StatelessWidget {
  final void Function() onClear;
  const FilterSheetAppBar({super.key, required this.onClear});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(top: 12.h),
          width: 48.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: context.color.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              LocaleKeys.sortBy.tr(),
              style: context.style.titleLarge!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              LocaleKeys.clear.tr(),
              style: context.style.bodyMedium!.copyWith(
                color: context.color.errorContainer,
                fontWeight: FontWeight.bold,
              ),
            ).onTap(function: onClear),
          ],
        ),
      ],
    );
  }
}
