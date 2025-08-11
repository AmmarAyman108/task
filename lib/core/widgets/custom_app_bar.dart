import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/util/extensions/media_query.dart';
import 'package:task/core/util/extensions/themes.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final BuildContext context;
  final bool isGrid;
  final Color? color;
  final String title;
  final void Function()? onPressed;
  const CustomAppBar({
    super.key,
    required this.isGrid,
    required this.context,
    required this.title,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        padding: EdgeInsetsDirectional.only(
          top: 20.h,
          bottom: 20.h,
          start: 15.w,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(12.r),
            bottomRight: Radius.circular(12.r),
          ),
          color: color ?? context.color.primary,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(title, style: context.style.titleMedium),
            Spacer(),
            IconButton(
              onPressed: onPressed,
              icon:
                  isGrid
                      ? SvgPicture.asset(
                        AppAssets.listIcon,
                        width: 18.w,
                        height: 14.h,
                      )
                      : SvgPicture.asset(
                        AppAssets.gridIcon,
                        width: 24.w,
                        height: 24.h,
                      ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, context.height * 0.55);
}
