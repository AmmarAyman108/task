import 'package:dartz/dartz.dart';
import 'package:task/core/errors/failures.dart';
import 'package:task/core/models/pagination_model.dart';
import 'package:task/features/search/data/models/city_model.dart';
import 'package:task/features/search/data/models/company_model.dart';
import 'package:task/features/search/data/models/sub_category_model.dart';
import 'package:task/features/search/data/params/search_param.dart';

abstract class SearchRepository {
  Future<Either<Failure, PaginationModel<CompanyModel>>> fetchCompanies({
    required int page,
    required SearchParam param,
  });
  Future<Either<Failure, List<SubCategoryModel>>> fetchSubCategories();

  Future<Either<Failure, List<CityModel>>> fetchCities();
}
