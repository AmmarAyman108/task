import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:task/core/constants/app_colors.dart';
import 'package:task/core/util/extensions/media_query.dart';
import 'package:task/core/util/extensions/navigation.dart';
import 'package:task/core/widgets/custom_button.dart';
import 'package:task/features/search/presentation/cubit/search_cubit.dart';
import 'package:task/features/search/presentation/views/widgets/category_section_widget.dart';
import 'package:task/features/search/presentation/views/widgets/city_drop_down_widget.dart';
import 'package:task/features/search/presentation/views/widgets/filter_sheet_app_bar.dart';
import 'package:task/features/search/presentation/views/widgets/sub_section_category_widget.dart';
import 'package:task/generated/locale_keys.g.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        final cubit = BlocProvider.of<SearchCubit>(context);
        return Container(
          constraints: BoxConstraints(maxHeight: context.height * 0.95),
          width: context.width,
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FilterSheetAppBar(
                    onClear: () {
                      cubit.clearFilter();
                    },
                  ),
                  SizedBox(height: 36.h),
                  MainSectionCategoryWidget(cubit: cubit),
                  SizedBox(height: 22.h),
                  SubSectionCategoryWidget(cubit: cubit),
                  SizedBox(height: 22.h),
                  CityDropDownWidget(cubit: cubit),
                  Flexible(child: SizedBox(height: 20.h)),
                  CustomButton(
                    onPressed: () async {
                      context.pop();
                      cubit.page = 1;
                      cubit.refreshController = RefreshController();
                      cubit
                          .fetchCompanies(context)
                          .then((_) => cubit.clearFilter());
                    },
                    text: LocaleKeys.search.tr(),
                  ),
                  SizedBox(height: 22.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
