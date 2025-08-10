import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/features/search/data/models/company_model.dart';
import 'package:task/features/search/presentation/views/widgets/fav_icon_widget.dart';

class SearchItemOne extends StatelessWidget {
  final CompanyModel companyModel;
  const SearchItemOne({super.key, required this.companyModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 25.h),
      decoration: BoxDecoration(),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: AspectRatio(
                aspectRatio: 2.5 / 1.8,
                child:
                    companyModel.image != null && companyModel.image!.isNotEmpty
                        ? CachedNetworkImage(
                          imageUrl: companyModel.image!,
                          fit: BoxFit.cover,
                          placeholder:
                              (context, url) =>
                                  Center(child: CupertinoActivityIndicator()),
                          errorWidget:
                              (context, url, error) => Image.asset(
                                AppAssets.company,
                                height: 110.h,
                                width: 70.w,
                                fit: BoxFit.cover,
                              ),
                        )
                        : Image.asset(
                          AppAssets.company,
                          height: 110.h,
                          width: 70.w,
                          fit: BoxFit.cover,
                        ),
              ),
            ),
          ),
          SizedBox(width: 20.w),
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          companyModel.name,
                          style:
                              context.style.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ) ??
                              TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Spacer(),
                        FavIconWidget(isFav: companyModel.fav),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Padding(
                      padding: EdgeInsetsDirectional.only(end: 30.w),
                      child: Text(
                        companyModel.desc ?? '',
                        style:
                            context.style.titleSmall?.copyWith() ?? TextStyle(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SearchItemTwo extends StatelessWidget {
  final CompanyModel companyModel;
  const SearchItemTwo({super.key, required this.companyModel});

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
                    ? CachedNetworkImage(
                      imageUrl: companyModel.image!,
                      fit: BoxFit.cover,
                      placeholder:
                          (context, url) =>
                              Center(child: CupertinoActivityIndicator()),
                      errorWidget:
                          (context, url, error) =>
                              Image.asset(AppAssets.company, fit: BoxFit.cover),
                    )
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
                  style:
                      context.style.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ) ??
                      TextStyle(fontWeight: FontWeight.w600),
                ),
                FavIconWidget(isFav: companyModel.fav),
              ],
            ),
            SizedBox(height: 5.h),
            Padding(
              padding: EdgeInsetsDirectional.only(end: 30.w),
              child: Text(
                companyModel.desc ?? '',
                style: context.style.titleSmall?.copyWith() ?? TextStyle(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
