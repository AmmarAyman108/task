import 'package:flutter/cupertino.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/core/widgets/custom_cached_network_image.dart';
import 'package:task/features/search/data/models/company_model.dart';
import 'package:task/features/search/presentation/views/widgets/fav_icon_widget.dart';

class CompanyListViewItem extends StatelessWidget {
  final CompanyModel companyModel;
  const CompanyListViewItem({super.key, required this.companyModel});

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
                        ? CustomCachedNetworkImage(image: companyModel.image!)
                        : Image.asset(AppAssets.company, fit: BoxFit.cover),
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
                        Text(companyModel.name, style: context.style.bodySmall),
                        Spacer(),
                        FavIconWidget(isFav: companyModel.fav),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    if (companyModel.desc != null)
                      Padding(
                        padding: EdgeInsetsDirectional.only(end: 30.w),
                        child: Text(
                          companyModel.desc!,
                          style:
                              context.style.titleSmall?.copyWith() ??
                              TextStyle(),
                        ),
                      ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        if (companyModel.avgRates != null)
                          Row(
                            children: [
                              RatingBarIndicator(
                                rating: double.parse(companyModel.avgRates!),
                                unratedColor:
                                    context.color.onSecondaryContainer,
                                itemPadding: EdgeInsets.symmetric(
                                  horizontal: 1.w,
                                ),

                                itemBuilder:
                                    (context, index) => SvgPicture.asset(
                                      AppAssets.star,
                                      width: 11.w,
                                      height: 11.h,
                                    ),
                                itemCount: 5,
                                itemSize: 11.r,
                              ),
                            ],
                          ),
                        SizedBox(width: 19.w),
                        if (companyModel.location != null) ...[
                          SvgPicture.asset(
                            AppAssets.location,
                            height: 13.h,
                            width: 10.w,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            companyModel.location!,
                            style: context.style.labelSmall,
                          ),
                        ],
                      ],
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
