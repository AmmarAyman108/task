import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:task/core/constants/app_colors.dart';
import 'package:task/core/util/extensions/media_query.dart';
import 'package:task/core/util/extensions/navigation.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/core/widgets/custom_button.dart';
import 'package:task/features/search/data/models/city_model.dart';
import 'package:task/features/search/presentation/cubit/search_cubit.dart';
import 'package:task/features/search/presentation/views/widgets/category_section_widget.dart';
import 'package:task/features/search/presentation/views/widgets/city_drop_down_widget.dart';
import 'package:task/features/search/presentation/views/widgets/filter_sheet_app_bar.dart';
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

                  SubCategorySectionWidget(
                    title: LocaleKeys.provider.tr(),
                    selectedIds:
                        cubit.providerIndex != null
                            ? [cubit.providerIndex!]
                            : [],
                    subCategoryModel: cubit.providerList,
                    onTap: (index) {
                      cubit.changeMainSection(index);
                    },
                  ),
                  SizedBox(height: 22.h),

                  SubCategorySectionWidget(
                    title: LocaleKeys.services.tr(),
                    selectedIds: cubit.serviceIdsList,
                    subCategoryModel: cubit.servicesList,
                    onTap:
                        (index) => cubit.changeSubCategory(
                          cubit.servicesList[index].id!,
                        ),
                  ),
                  SizedBox(height: 22.h),
                  CityDropDownWidget(
                    cities: cubit.cities,
                    dropDownVal: cubit.dropDownVal,
                    onChanged: (value) {
                      final CityModel selectedCity = cubit.cities.firstWhere(
                        (city) => city.id.toString() == value,
                      );
                      cubit.changeValue(selectedCity);
                    },
                  ),
                  SizedBox(height: 20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14.w),
                    child: CustomButton(
                      borderRadius: BorderRadius.circular(20.r),
                      backgroundColor: context.color.primaryFixedDim,
                      onPressed: () async {
                        context.pop();
                        cubit.page = 1;
                        cubit.refreshController = RefreshController();
                        await cubit.fetchCompanies(context);
                        cubit.clearFilter();
                      },
                      text: LocaleKeys.apply.tr(),
                    ),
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
