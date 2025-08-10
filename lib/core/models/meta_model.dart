import 'package:json_annotation/json_annotation.dart';

part 'meta_model.g.dart';
@JsonSerializable(createToJson: false)
class MetaModel {
  @JsonKey(name: "current_page")
  final int currentPage;

  @JsonKey(name: "last_page")
  final int lastPage;

  @JsonKey(name: "next_page_url")
  final String? nextPageUrl;

  @JsonKey(name: "prev_page_url")
  final String? prevPageUrl;

  @JsonKey(name: "per_page")
  final int perPage;

  final int? from;
  final int? to;
  final int total;

  MetaModel({
    required this.currentPage,
    required this.lastPage,
    required this.nextPageUrl,
    required this.prevPageUrl,
    required this.perPage,
    required this.from,
    required this.to,
    required this.total,
  });

  factory MetaModel.fromJson(Map<String, dynamic> json) =>
      _$MetaModelFromJson(json);
}
