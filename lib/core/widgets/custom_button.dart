import 'package:easy_localization/easy_localization.dart' as localization;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task/core/constants/app_colors.dart';
import 'package:task/core/constants/app_text_styles.dart';
import 'package:task/core/util/extensions/media_query.dart';
import 'package:task/core/util/extensions/themes.dart';

class CustomButton extends StatelessWidget {
  final Widget? child;
  final void Function() onPressed;
  final double? height, width, strokeWidth;
  final Color? backgroundColor;
  final BorderSide? borderSide;
  final BorderRadius? borderRadius;

  final EdgeInsets? padding;

  final String? text, image;
  final TextStyle? style;
  final bool? isLoading,
      isStoreButton,
      isHasShadow,
      isHasImage,
      isSecondImage,
      isOther;
  const CustomButton({
    super.key,
    this.child,
    this.text,
    this.image,
    this.style,
    required this.onPressed,
    this.height,
    this.width,
    this.backgroundColor,
    this.isLoading = false,
    this.isStoreButton = false,
    this.isHasShadow = false,
    this.isHasImage = false,
    this.isSecondImage = false,
    this.isOther = false,
    this.borderSide,
    this.borderRadius,
    this.padding,
    this.strokeWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? context.height * 0.063,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.primaryColor,
        borderRadius: borderRadius ?? BorderRadius.circular(15.r),
        boxShadow:
            isHasShadow!
                ? [
                  BoxShadow(
                    color: context.color.shadow,
                    blurRadius: 6.0,
                    spreadRadius: 2.0,
                    offset: const Offset(0, 3),
                  ),
                ]
                : null,
      ),
      child: Center(
        child: ElevatedButton(
          onPressed: onPressed,
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(
              backgroundColor ?? AppColors.primaryColor,
            ),
            elevation: const WidgetStatePropertyAll(0),
            padding: WidgetStatePropertyAll(padding ?? EdgeInsets.zero),
            fixedSize: WidgetStatePropertyAll(
              Size(width ?? double.infinity, height ?? context.height * 0.063),
            ),
            minimumSize: WidgetStatePropertyAll(
              Size(width ?? double.infinity, height ?? context.height * 0.063),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: borderRadius ?? BorderRadius.circular(16.r),
              ),
            ),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            side: WidgetStatePropertyAll(borderSide ?? BorderSide.none),
          ),
          child: Center(
            child:
                isSecondImage == true
                    ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (isOther == true) ...[SizedBox(width: 45.w)],
                        Flexible(
                          child:
                              child ??
                              Text(
                                text!,
                                style: style ?? AppTextStyles.textStyle20,
                              ),
                        ),
                        SizedBox(width: 20.w),
                        Directionality(
                          textDirection:
                              context.locale.languageCode == 'ar'
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                          child: SvgPicture.asset(
                            image!,
                            height: 32.h,
                            width: 32.w,
                            matchTextDirection: true,
                          ),
                        ),
                      ],
                    )
                    : isHasImage == true
                    ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(image!, height: 25.r, width: 25.r),
                        SizedBox(width: 10.w),
                        Flexible(
                          child:
                              child ??
                              Text(
                                text!,
                                style: style ?? AppTextStyles.textStyle16,
                              ),
                        ),
                      ],
                    )
                    : isLoading == true
                    ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child:
                              child ??
                              Text(
                                text!,
                                style: style ?? AppTextStyles.textStyle20,
                              ),
                        ),
                        SizedBox(width: 7.w),
                        CupertinoActivityIndicator(),
                      ],
                    )
                    : child ??
                        Text(
                          text!,
                          textAlign: TextAlign.center,
                          style: style ?? AppTextStyles.textStyle18,
                        ),
          ),
        ),
      ),
    );
  }
}
