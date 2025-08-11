import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/core/util/extensions/themes.dart';

class SubCategoryItem extends StatelessWidget {
  final String title;
  final bool isSelect;
  final VoidCallback? onTap;

  const SubCategoryItem({
    super.key,
    required this.title,
    this.isSelect = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(left: 20.w),
        padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 7.h),
        decoration: BoxDecoration(
          color:
              isSelect
                  ? context.color.primaryFixedDim.withValues(alpha: .18)
                  : null,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color:
                isSelect
                    ? context.color.onInverseSurface
                    : context.color.outline,
            width: 1.w,
          ),
        ),
        child: Text(title, style: context.style.bodyMedium),
      ),
    );
  }
}
