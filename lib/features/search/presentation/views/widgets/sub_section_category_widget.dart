import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/features/search/presentation/cubit/search_cubit.dart';
import 'package:task/features/search/presentation/views/widgets/category_widget.dart';
import 'package:task/generated/locale_keys.g.dart';

class SubSectionCategoryWidget extends StatelessWidget {
  final SearchCubit cubit;

  const SubSectionCategoryWidget({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 14.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Text(
              LocaleKeys.subSection.tr(),
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
        ),
        Wrap(
          direction: Axis.horizontal,
          runSpacing: 15.h,
          children: List.generate(
            cubit.subSectioncategories.length,
            (index) => CategoryWidget(
              title: cubit.subSectioncategories[index].name,
              isSelect: cubit.subCategoriesIds.contains(
                cubit.subSectioncategories[index].id!,
              ),
              onTap:
                  () => cubit.changeSubCategory(
                    cubit.subSectioncategories[index].id!,
                  ),
            ),
          ),
        ),
      ],
    );
  }
}
