import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/widgets/custom_empty_data.dart';
import 'package:task/core/widgets/custom_error.dart';
import 'package:task/features/search/presentation/cubit/search_cubit.dart';
import 'package:task/features/search/presentation/views/widgets/company_list_widget.dart';
import 'package:task/features/search/presentation/views/widgets/custom_text_form_filter_widget.dart';
import 'package:task/features/search/presentation/views/widgets/search_app_bar.dart';
import 'package:task/generated/locale_keys.g.dart';

class SearchBody extends StatelessWidget {
  final SearchCubit cubit;
  final SearchState state;

  const SearchBody({super.key, required this.cubit, required this.state});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(15.w, 0, 15.w, 0.w),
      child: Column(
        children: [
          SearchAppBar(
            isGrid: cubit.isGrid,
            context: context,
            onPressed: () => cubit.changeView(),
          ),
          CustomTextFormFilterWidget(
            controller: cubit.searchController,
            onChanged: (value) {
              cubit.fetchCompanies(context);
            },
          ),
          SizedBox(height: 20.h),
          Expanded(
            child:
                state is GetCompaniesLoading
                    ? const Center(child: CupertinoActivityIndicator())
                    : state is GetCompaniesFailure
                    ? Center(
                      child: CustomError(
                        error: (state as GetCompaniesFailure).error,
                        retry: () => cubit.fetchCompanies(context),
                      ),
                    )
                    : cubit.companyList.isEmpty && state is! GetCompaniesLoading
                    ? CustomEmptyData(
                      image: AppAssets.emptyCompanies,
                      text: LocaleKeys.emptyData.tr(),
                      description: LocaleKeys.emptySalons.tr(),
                    )
                    : CompanyListBuilder(
                      isGrid: cubit.isGrid,
                      controller: cubit.refreshController,
                      onLoading: () {
                        cubit.paginate(context);
                      },
                      onRefresh: () {
                        cubit.refresh(context);
                      },
                      companyList: cubit.companyList,
                    ),
          ),
        ],
      ),
    );
  }
}
