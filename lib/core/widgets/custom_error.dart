import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/core/widgets/custom_button.dart';
import 'package:task/core/widgets/custom_part_of_custom_error.dart';
import 'package:task/generated/locale_keys.g.dart';

class CustomError extends StatelessWidget {
  final String error;
  final VoidCallback retry;
  final String? buttonText;

  const CustomError({
    super.key,
    required this.error,
    required this.retry,
    this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomPartOfCustomError(error: error),
              SizedBox(height: 24.h),
              CustomButton(
                text: buttonText ?? LocaleKeys.retry.tr(),
                onPressed: retry,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
