import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/core/widgets/custom_cached_network_image.dart';
import 'package:task/features/search/data/models/company_model.dart';
import 'package:task/features/search/presentation/views/widgets/fav_icon_widget.dart';

class CompanyGridViewItem extends StatelessWidget {
  final CompanyModel companyModel;
  const CompanyGridViewItem({super.key, required this.companyModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 10.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: AspectRatio(
            aspectRatio: 2.5 / 1.3,
            child:
                companyModel.image != null && companyModel.image!.isNotEmpty
                    ? CustomCachedNetworkImage(image: companyModel.image!)
                    : Image.asset(AppAssets.company, fit: BoxFit.cover),
          ),
        ),
        SizedBox(height: 10.h),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  companyModel.name,
                  style: context.style.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                FavIconWidget(isFav: companyModel.fav),
              ],
            ),
            SizedBox(height: 5.h),
            if (companyModel.desc != null)
              Padding(
                padding: EdgeInsetsDirectional.only(end: 30.w),
                child: Text(
                  companyModel.desc!,
                  style: context.style.titleSmall,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
