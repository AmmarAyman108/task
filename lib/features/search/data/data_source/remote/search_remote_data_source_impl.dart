import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:task/core/api/api_consumer.dart';
import 'package:task/core/api/base_response.dart';
import 'package:task/core/constants/api_constants.dart';
import 'package:task/core/errors/exceptions.dart';
import 'package:task/core/models/pagination_model.dart';
import 'package:task/features/search/data/models/city_model.dart';
import 'package:task/features/search/data/models/company_model.dart';
import 'package:task/features/search/data/models/sub_category_model.dart';
import 'package:task/features/search/data/params/search_param.dart';
import 'search_salons_remote_data_source.dart';

@Injectable(as: SearchRemoteDataSource)
class SearchRemoteDataSourceImpl extends SearchRemoteDataSource {
  final ApiConsumer apiConsumer;

  SearchRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<PaginationModel<CompanyModel>> fetchCompanies({
    required int page,
    required SearchParam param,
  }) async {
    Map<String, dynamic> body = {
      if (param.cityId != null) 'city_id': param.cityId,

      if (param.search != null && param.search!.isNotEmpty)
        'search': param.search,
      if (param.type != null && param.type!.isNotEmpty) 'type': param.type,
    };

    if (param.subCategories?.isNotEmpty ?? false) {
      body['sub_categories'] = jsonEncode(
        param.subCategories!.map((id) => {'id': id}).toList(),
      );
    }

    BaseResponse response = await apiConsumer.post(
      ApiConstants.filter,

      body: body,
      queryParameters: {'page': '$page'},
    );
    if (response.status == true) {
      return PaginationModel.fromJson(
        response.data,
        (json) => CompanyModel.fromJson(json as Map<String, dynamic>),
      );
    } else {
      throw ServerException(response.message.toString());
    }
  }

  @override
  Future<List<CityModel>> fetchCities() async {
    BaseResponse response = await apiConsumer.get(ApiConstants.cities);
    if (response.status == true) {
      return (response.data as List)
          .map<CityModel>((json) => CityModel.fromJson(json))
          .toList();
    } else {
      throw ServerException(response.message.toString());
    }
  }

  @override
  Future<List<SubCategoryModel>> fetchSubCategories() async {
    BaseResponse response = await apiConsumer.get(ApiConstants.subcategories);
    if (response.status == true) {
      return response.data
          .map<SubCategoryModel>((json) => SubCategoryModel.fromJson(json))
          .toList();
    } else {
      throw ServerException(response.message.toString());
    }
  }
}
