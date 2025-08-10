import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/generated/locale_keys.g.dart';

class CustomTextFormField extends StatelessWidget {
  final Function(String)? onChanged;
  const CustomTextFormField({
    super.key,
    required this.controller,
    this.onChanged,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      controller: controller,
      style: context.style.bodyLarge!.copyWith(
        fontSize: 16.sp,
        color: context.color.tertiary,
        fontWeight: FontWeight.w500,
      ),
      cursorHeight: 18.h,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 0.w),
        filled: true,

        fillColor: context.color.secondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.r),
          borderSide: BorderSide(color: context.color.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.r),
          borderSide: BorderSide(color: context.color.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50.r),
          borderSide: BorderSide(color: context.color.outline),
        ),
        hintText: LocaleKeys.searchThereOnCompanyOrIndevidual.tr(),
        hintStyle: context.style.bodyLarge!.copyWith(
          fontSize: 11.sp,
          color: context.color.tertiary,
          fontWeight: FontWeight.w500,
        ),
        prefixIconConstraints: BoxConstraints(maxHeight: 16.h, minWidth: 16.w),

        prefixIcon: Padding(
          padding: EdgeInsetsDirectional.only(start: 16.w),
          child: SvgPicture.asset(
            AppAssets.searchIcon,
            width: 13.w,
            height: 13.h,
          ),
        ),
      ),
    );
  }
}
