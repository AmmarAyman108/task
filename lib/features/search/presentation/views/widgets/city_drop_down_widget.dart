import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/features/search/data/models/city_model.dart';
import 'package:task/features/search/presentation/views/widgets/custom_drop_down_field.dart';
import 'package:task/generated/locale_keys.g.dart';

class CityDropDownWidget extends StatelessWidget {
  const CityDropDownWidget({
    super.key,
    required this.cities,
    required this.dropDownVal,
    required this.onChanged,
  });

  final List<CityModel> cities;
  final String? dropDownVal;
  final void Function(String?) onChanged;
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
          value: dropDownVal,
          hintText: LocaleKeys.selectCity.tr(),
          autoValidateMode: AutovalidateMode.onUserInteraction,
          items: List.generate(
            cities.length,
            (index) => DropdownMenuItem(
              value: cities[index].id.toString(),
              child: Text(cities[index].name!, style: context.style.bodyMedium),
            ),
          ),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
