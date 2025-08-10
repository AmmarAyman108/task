import 'package:json_annotation/json_annotation.dart';

part 'sub_category_model.g.dart';

@JsonSerializable(createToJson: false)
class SubCategoryModel {
  final int? id;
  final String name;
  final String? img;

  SubCategoryModel({this.id, required this.name, this.img});

  factory SubCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryModelFromJson(json);
}
