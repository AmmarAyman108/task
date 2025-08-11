import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/features/search/data/models/sub_category_model.dart';
import 'package:task/features/search/presentation/views/widgets/sub_category_item.dart';

class SubCategoryListWidget extends StatelessWidget {
  final List<SubCategoryModel> subCategoryModel;
  final List<int> selectedIds;
  final void Function(int index)? onTap;

  const SubCategoryListWidget({
    super.key,
    this.onTap,
    required this.subCategoryModel,
    required this.selectedIds,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      direction: Axis.horizontal,
      runSpacing: 15.h,
      children: List.generate(
        subCategoryModel.length,
        (index) => SubCategoryItem(
          title: subCategoryModel[index].name,
          isSelect: selectedIds.contains(subCategoryModel[index].id),
          onTap: () {
            if (onTap != null) onTap!(index);
          },
        ),
      ),
    );
  }
}
