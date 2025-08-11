import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task/core/constants/app_assets.dart';

class CustomDropDownField extends StatelessWidget {
  final List<DropdownMenuItem<String>> items;
  final String hintText;
  final void Function(String?) onChanged;
  final String? Function(String? value)? validator;
  final String? value;
  final AutovalidateMode? autoValidateMode;

  const CustomDropDownField({
    super.key,
    required this.items,
    required this.onChanged,
    required this.value,
    required this.hintText,
    this.validator,
    this.autoValidateMode,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      dropdownColor: Theme.of(context).colorScheme.surface,
      value: items.any((item) => item.value == value) ? value : null,
      icon: SvgPicture.asset(AppAssets.dropDownIcon),
      items: items,
      hint: Text(
        hintText,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.inverseSurface,
        ),
      ),
      validator: validator,
      isDense: true,
      autovalidateMode: autoValidateMode,
      decoration: InputDecoration(
        isDense: true,
        border: buildOutlineInputBorder(context),
        enabledBorder: buildOutlineInputBorder(context),
        errorBorder: buildOutlineInputBorder(context, Colors.red),
        focusedErrorBorder: buildOutlineInputBorder(context, Colors.red),
        contentPadding: EdgeInsetsDirectional.only(
          top: 13.h,
          bottom: 13.h,
          end: 15.w,
          start: 15.w,
        ),
        focusedBorder: buildOutlineInputBorder(context),
        filled: true,
        fillColor: Theme.of(context).colorScheme.onSecondary,
      ),
      onChanged: onChanged,
    );
  }

  OutlineInputBorder buildOutlineInputBorder(
    BuildContext context, [
    Color? color,
  ]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14.r),
      borderSide: BorderSide(
        color: color ?? Theme.of(context).colorScheme.outline,
      ),
    );
  }
}
