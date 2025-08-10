import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:task/core/errors/exceptions.dart';
import 'package:task/core/errors/failures.dart';
import 'package:task/core/models/pagination_model.dart';
import 'package:task/features/search/data/data_source/remote/search_salons_remote_data_source.dart';
import 'package:task/features/search/data/models/city_model.dart';
import 'package:task/features/search/data/models/company_model.dart';
import 'package:task/features/search/data/models/sub_category_model.dart';
import 'package:task/features/search/data/params/search_param.dart';
import 'package:task/features/search/data/repository/search_repository.dart';

@Injectable(as: SearchRepository)
class BarbersSalonsRepositoryImpl extends SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  BarbersSalonsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, PaginationModel<CompanyModel>>> fetchCompanies({
    required int page,
    required SearchParam param,
  }) async {
    try {
      PaginationModel<CompanyModel> model = await remoteDataSource
          .fetchCompanies(page: page, param: param);
      return Right(model);
    } on ServerException catch (exception) {
      return Left(ApiFailure(exception.message!));
    } catch (error) {
      return Left(Failure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CityModel>>> fetchCities() async {
    try {
      List<CityModel> model = await remoteDataSource.fetchCities();
      return Right(model);
    } on ServerException catch (exception) {
      return Left(ApiFailure(exception.message!));
    } catch (error) {
      return Left(Failure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SubCategoryModel>>> fetchSubCategories() async {
    try {
      List<SubCategoryModel> model =
          await remoteDataSource.fetchSubCategories();
      return Right(model);
    } on ServerException catch (exception) {
      return Left(ApiFailure(exception.message!));
    } catch (error) {
      return Left(Failure(error.toString()));
    }
  }
}
