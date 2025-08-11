import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/util/extensions/media_query.dart';
import 'package:task/core/util/extensions/on_tap.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/core/widgets/custom_text_form_field.dart';
import 'package:task/features/search/presentation/cubit/search_cubit.dart';
import 'package:task/features/search/presentation/views/widgets/filter_model_sheet.dart';

class CustomSearchAndFilterWidget extends StatelessWidget {
  final TextEditingController controller;
  final Function(String)? onChanged;
  const CustomSearchAndFilterWidget({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Row(
        spacing: 16.w,
        children: [
          Expanded(
            child: CustomTextFormField(
              controller: controller,
              onChanged: onChanged,
            ),
          ),
          Container(
            width: 45.w,
            height: 45.h,

            decoration: BoxDecoration(
              color: context.color.onSurface,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgPicture.asset(
                AppAssets.filterIcon,
                width: 21.w,
                height: 21.h,
              ),
            ),
          ).onTap(
            function: () {
              showModalBottomSheet(
                context: context,
                constraints: BoxConstraints(maxHeight: context.height * 0.95),
                isScrollControlled: true,
                builder:
                    (_) => BlocProvider.value(
                      value: context.read<SearchCubit>(),
                      child: FilterBottomSheet(),
                    ),
              );
            },
          ),
        ],
      ),
    );
  }
}
