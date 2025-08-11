import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/core/di/di.dart';
import 'package:task/core/widgets/custom_error.dart';
import 'package:task/core/widgets/custom_loading.dart';
import 'package:task/features/search/presentation/cubit/search_cubit.dart';
import 'package:task/features/search/presentation/views/widgets/company_list_builder.dart';
import 'package:task/features/search/presentation/views/widgets/custom_search_and_filter_widget.dart';
import 'package:task/core/widgets/custom_app_bar.dart';
import 'package:task/generated/locale_keys.g.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SearchCubit>()..fetchSubCategories(context),
      child: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          final cubit = BlocProvider.of<SearchCubit>(context);
          return Scaffold(
            appBar: CustomAppBar(
              isGrid: cubit.isGrid,
              title: LocaleKeys.CompaniesAndIndeviduals.tr(),
              context: context,
              onPressed: () => cubit.changeView(),
            ),
            body: SafeArea(
              child:
                  state is GetDataLoading
                      ? CustomLoading()
                      : state is GetDataFailure
                      ? CustomError(
                        error: state.error,
                        retry: () {
                          cubit.fetchSubCategories(context);
                        },
                      )
                      : Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        child: Column(
                          children: [
                            CustomSearchAndFilterWidget(
                              controller: cubit.searchController,
                              onChanged: (value) {
                                cubit.fetchCompanies(context);
                              },
                            ),
                            Expanded(
                              child:
                                  state is GetCompaniesLoading
                                      ? const CustomLoading()
                                      : state is GetCompaniesFailure
                                      ? CustomError(
                                        error: (state).error,
                                        retry:
                                            () => cubit.fetchCompanies(context),
                                      )
                                      : CompanyBuilderWidget(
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
                      ),
            ),
          );
        },
      ),
    );
  }
}
