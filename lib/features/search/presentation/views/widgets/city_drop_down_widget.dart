import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/features/search/presentation/cubit/search_cubit.dart';
import 'package:task/features/search/presentation/views/widgets/custom_drop_down_field.dart';
import 'package:task/generated/locale_keys.g.dart';

class CityDropDownWidget extends StatelessWidget {
  const CityDropDownWidget({super.key, required this.cubit});

  final SearchCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 14.h,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Text(
              LocaleKeys.city.tr(),
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
        ),
        CustomDropDownField(
          value: cubit.dropDownVal,
          hintText: LocaleKeys.selectCity.tr(),
          autoValidateMode: AutovalidateMode.onUserInteraction,

          items: List.generate(
            cubit.cities.length,
            (index) => DropdownMenuItem(
              value: cubit.cities[index].id.toString(),
              child: Text(
                cubit.cities[index].name!,
                style: context.style.bodyMedium,
              ),
            ),
          ),
          onChanged: (value) {
            final selectedCity = cubit.cities.firstWhere(
              (city) => city.id.toString() == value,
            );
            cubit.changeValue(selectedCity);
          },
        ),
      ],
    );
  }
}
