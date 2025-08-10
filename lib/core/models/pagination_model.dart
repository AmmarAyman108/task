import 'package:json_annotation/json_annotation.dart';
import 'package:task/core/models/meta_model.dart';

part 'pagination_model.g.dart';

@JsonSerializable(createToJson: false, genericArgumentFactories: true)
class PaginationModel<T> {
  @JsonKey(name: "pagination")
  final MetaModel metaModel;

  @JsonKey(name: "data")
  final List<T> list;

  PaginationModel({required this.metaModel, required this.list});

  factory PaginationModel.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$PaginationModelFromJson(json, fromJsonT);
}
