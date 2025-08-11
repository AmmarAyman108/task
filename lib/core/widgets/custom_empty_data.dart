import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task/core/util/extensions/media_query.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/core/widgets/custom_button.dart';

import '../constants/app_text_styles.dart';

class CustomEmptyData extends StatelessWidget {
  final String image, text;
  final bool? isButtonShow;
  final TextStyle? style, textStyle;
  final double? size, heightSpaceRate;

  final String? textButton;

  final void Function()? onPressed;

  const CustomEmptyData({
    super.key,
    required this.image,
    required this.text,
    this.isButtonShow = false,
    this.style,
    this.textStyle,
    this.textButton,
    this.onPressed,
    this.size,
    this.heightSpaceRate,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(image, height: size ?? 200.r, width: size ?? 200.r),
          SizedBox(height: heightSpaceRate ?? 30.h),
          Text(
            text,
            style:
                textStyle ??
                context.style.titleMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                ),
            textAlign: TextAlign.center,
          ),
          if (isButtonShow!) ...[
            SizedBox(height: 30.h),
            CustomButton(
              backgroundColor: context.color.primaryFixedDim,
              onPressed: onPressed!,
              text: textButton,
              width: context.width / 2.5,

              height: 50.h,
              borderRadius: BorderRadius.circular(20.r),
              style:
                  style ??
                  AppTextStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ],
        ],
      ),
    );
  }
}
