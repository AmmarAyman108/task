import 'package:json_annotation/json_annotation.dart';

part 'company_model.g.dart';

@JsonSerializable(createToJson: false)
class CompanyModel {
  final int id;
  final String name;
  final String type;
  final String? image;
  final String? desc;
  final String? avgRates;
  final bool fav;
  final String? location;

  CompanyModel({
    required this.id,
    required this.name,
    required this.type,
    this.image,
    this.desc,
    this.avgRates,
    required this.fav,
    this.location,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) =>
      _$CompanyModelFromJson(json);
}
