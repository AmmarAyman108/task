import 'package:task/core/models/pagination_model.dart';
import 'package:task/features/search/data/models/city_model.dart';
import 'package:task/features/search/data/models/company_model.dart';
import 'package:task/features/search/data/models/sub_category_model.dart';
import 'package:task/features/search/data/params/search_param.dart';

abstract class SearchRemoteDataSource {
  Future<PaginationModel<CompanyModel>> fetchCompanies({
    required int page,
    required SearchParam param,
  });
  Future<List<SubCategoryModel>> fetchSubCategories();
  Future<List<CityModel>> fetchCities();
}
