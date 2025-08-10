import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task/core/util/extensions/media_query.dart';
import 'package:task/core/util/extensions/themes.dart';

class CustomEmptyData extends StatelessWidget {
  final String image, text, description;

  const CustomEmptyData({
    super.key,
    required this.image,
    required this.description,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(image, height: 120.r, width: 200.r),
          SizedBox(height: 30.h),
          Text(
            text,
            style: context.style.headlineSmall!.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10.h),
          SizedBox(
            width: context.width / 1.3,
            child: Text(
              description,
              style: context.style.titleMedium!.copyWith(
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
