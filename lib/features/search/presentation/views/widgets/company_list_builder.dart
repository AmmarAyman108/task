import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/widgets/custom_empty_data.dart';
import 'package:task/core/widgets/custom_footer_app_pagination.dart';
import 'package:task/core/widgets/custom_header_app_pagination.dart';
import 'package:task/features/search/data/models/company_model.dart';
import 'package:task/features/search/presentation/views/widgets/company_grid_view_item.dart';
import 'package:task/features/search/presentation/views/widgets/company_list_view_item.dart';
import 'package:task/generated/locale_keys.g.dart';

class CompanyBuilderWidget extends StatelessWidget {
  final RefreshController controller;
  final void Function() onLoading;
  final void Function() onRefresh;
  final List<CompanyModel> companyList;
  final bool isGrid;

  const CompanyBuilderWidget({
    super.key,
    required this.companyList,
    required this.controller,
    required this.onLoading,
    required this.isGrid,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return companyList.isEmpty
        ? CustomEmptyData(
          textButton: LocaleKeys.reSearch.tr(),
          isButtonShow: true,
          onPressed: onRefresh,
          image: AppAssets.emptyCompanies,
          text: LocaleKeys.emptyData.tr(),
        )
        : SmartRefresher(
          controller: controller,
          enablePullUp: true,
          enablePullDown: true,
          onLoading: onLoading,
          onRefresh: onRefresh,
          header: const CustomHeaderAppPagination(),
          footer: const CustomFooterAppPagination(),
          child:
              isGrid
                  ? GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 30.w,
                      childAspectRatio: .9,
                    ),
                    itemBuilder:
                        (context, index) => CompanyGridViewItem(
                          companyModel: companyList[index],
                        ),
                    itemCount: companyList.length,
                  )
                  : ListView.builder(
                    padding: EdgeInsets.only(top: 10.h),
                    itemCount: companyList.length,
                    itemBuilder: (context, index) {
                      return CompanyListViewItem(
                        companyModel: companyList[index],
                      );
                    },
                  ),
        );
  }
}
