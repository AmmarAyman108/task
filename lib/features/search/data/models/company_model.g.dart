// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompanyModel _$CompanyModelFromJson(Map<String, dynamic> json) => CompanyModel(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  type: json['type'] as String,
  image: json['image'] as String?,
  desc: json['desc'] as String?,
  avgRates: json['avgRates'] as String?,
  fav: json['fav'] as bool,
  location: json['location'] as String?,
);
