import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/util/extensions/media_query.dart';
import 'package:task/generated/locale_keys.g.dart';

class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  final BuildContext context;
  final bool isGrid;
  final void Function()? onPressed;
  const SearchAppBar({
    super.key,
    required this.isGrid,
    required this.context,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        padding: EdgeInsetsDirectional.only(
          top: 10.h,
          bottom: 25.h,
          start: 15.w,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(12.r),
            bottomRight: Radius.circular(12.r),
          ),
        ),
        child: Row(
          children: [
            Text(
              LocaleKeys.companies.tr(),
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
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
