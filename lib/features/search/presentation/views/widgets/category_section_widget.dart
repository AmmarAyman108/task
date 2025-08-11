import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/core/util/extensions/themes.dart';
import 'package:task/features/search/data/models/sub_category_model.dart';
import 'package:task/features/search/presentation/views/widgets/sub_category_list_widget.dart';

class SubCategorySectionWidget extends StatelessWidget {
  final String title;
  final List<SubCategoryModel> subCategoryModel;
  final List<int> selectedIds;
  final void Function(int index)? onTap;

  const SubCategorySectionWidget({
    super.key,
    required this.title,
    required this.subCategoryModel,
    required this.selectedIds,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Text(title, style: context.style.titleMedium),
          ),
        ),
        SubCategoryListWidget(
          subCategoryModel: subCategoryModel,
          selectedIds: selectedIds,
          onTap: onTap,
        ),
      ],
    );
  }
}
