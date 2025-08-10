import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:task/core/widgets/custom_footer_app_pagination.dart';
import 'package:task/core/widgets/custom_header_app_pagination.dart';
import 'package:task/features/search/data/models/company_model.dart';
import 'package:task/features/search/presentation/views/widgets/search_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompanyListBuilder extends StatelessWidget {
  final RefreshController controller;
  final void Function() onLoading;
  final void Function() onRefresh;
  final List<CompanyModel> companyList;
  final bool isGrid;

  const CompanyListBuilder({
    super.key,
    required this.companyList,
    required this.controller,
    required this.onLoading,
    required this.isGrid,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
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
                    (context, index) =>
                        SearchItemTwo(companyModel: companyList[index]),
                itemCount: companyList.length,
              )
              : ListView.builder(
                padding: EdgeInsets.only(top: 10.h),
                itemCount: companyList.length,
                itemBuilder: (context, index) {
                  final company = companyList[index];
                  return SearchItemOne(companyModel: company);
                },
              ),
    );
  }
}
