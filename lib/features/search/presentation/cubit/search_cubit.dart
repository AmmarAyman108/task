import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:task/core/models/pagination_model.dart';
import 'package:task/core/util/extensions/widgets.dart';
import 'package:task/features/search/data/models/city_model.dart';
import 'package:task/features/search/data/models/company_model.dart';
import 'package:task/features/search/data/models/sub_category_model.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:task/features/search/data/params/search_param.dart';
import 'package:task/features/search/data/repository/search_repository.dart';
import 'package:task/generated/locale_keys.g.dart';

part 'search_state.dart';

@injectable
class SearchCubit extends Cubit<SearchState> {
  final SearchRepository repository;
  final TextEditingController searchController = TextEditingController();

  SearchCubit(this.repository) : super(SearchInitial());

  List<SubCategoryModel> mainCategoriesMainSection = [
    SubCategoryModel(name: LocaleKeys.person.tr()),
    SubCategoryModel(name: LocaleKeys.office.tr()),
  ];
  int? mainSactionIndex;
  changeMainSection(int index) {
    if (mainSactionIndex != index) {
      mainSactionIndex = index;
      emit(ChangeMainSactionIndex(
        index: mainSactionIndex!,
      ));
    }
  }

  String? dropDownVal;

  void changeValue(value) {
    if (dropDownVal != value) {
      dropDownVal = value;
      emit(ChangedropDownValue(value: dropDownVal!));
    }
  }

  bool isGrid = false;
  List<SubCategoryModel> subSectioncategories = [];
  List<CityModel> cities = [];
  List<int> subCategoriesIds = [];

  PaginationModel<CompanyModel>? paginationModel;
  List<CompanyModel> companyList = [];
  int page = 1;

  RefreshController refreshController = RefreshController();

  void changeView() {
    isGrid = !isGrid;
    emit(ChangeViewState());
  }

  void changeSubCategory(int id) {
    if (subCategoriesIds.contains(id)) {
      subCategoriesIds.remove(id);
    } else {
      subCategoriesIds.add(id);
    }
    emit(ChangeViewState());
  }

  Future<void> fetchSubCategories(BuildContext context) async {
    emit(GetDataLoading());
    final result = await repository.fetchSubCategories();
    result.fold((failure) => emit(GetDataFailure(error: failure.message)), (
      categories,
    ) {
      subSectioncategories = categories;
      fetchCities(context);
    });
  }

  Future<void> fetchCities(BuildContext context) async {
    emit(GetDataLoading());
    final result = await repository.fetchCities();
    result.fold((failure) => emit(GetDataFailure(error: failure.message)), (
      cities,
    ) {
      this.cities = cities;
      fetchCompanies(context);
    });
  }

  Future<void> fetchCompanies(BuildContext context) async {
    try {
      if (page != 1) {
        emit(GetCompaniesPaginationLoading());
      } else {
        emit(GetCompaniesLoading());
      }

      final result = await repository.fetchCompanies(
        page: page,
        param: SearchParam(
          cityId: _getCityIdByName(dropDownVal),
          type: _getCategoryType(),
          search: searchController.text.isEmpty ? null : searchController.text,
          subCategories: subCategoriesIds,
        ),
      );

      result.fold(
        (failure) {
          if (page != 1) {
            refreshController.loadFailed();
            context.showToast(failure.message, isError: true);
            emit(GetCompaniesPaginationFailure());
          } else {
            emit(GetCompaniesFailure(error: failure.message));
          }
        },
        (paginationModel) {
          this.paginationModel = paginationModel;

          if (page != 1) {
            if (paginationModel.list.isNotEmpty) {
              companyList.addAll(paginationModel.list);
              refreshController.loadComplete();
            } else {
              refreshController.loadNoData();
            }
            emit(GetCompaniesSuccess());
          } else {
            companyList
              ..clear()
              ..addAll(paginationModel.list);
            refreshController.refreshCompleted();
            emit(GetCompaniesSuccess());
          }
        },
      );
    } catch (e) {
      if (page != 1) {
        refreshController.loadFailed();
        emit(GetCompaniesPaginationFailure());
      } else {
        emit(GetCompaniesFailure(error: e.toString()));
      }
    }
  }

  int? _getCityIdByName(String? cityName) {
    if (cityName == null || cities.isEmpty) return null;
    for (final city in cities) {
      if (city.name == cityName) return city.id;
    }
    return null;
  }

  String? _getCategoryType() {
    return mainSactionIndex == null
        ? null
        : mainSactionIndex == 0
        ? 'person'
        : 'office';
  }

  void clearData() {
    page = 1;
    refreshController = RefreshController();
  }

  void refresh(BuildContext context) {
    page = 1;
    fetchCompanies(context);
  }

  void paginate(BuildContext context) {
    if (state is! GetCompaniesPaginationFailure) {
      if (paginationModel != null &&
          page < paginationModel!.metaModel.lastPage) {
        page++;
        fetchCompanies(context);
      } else {
        refreshController.loadNoData();
      }
    } else {
      fetchCompanies(context);
    }
  }

  clearFilter() {
    if (dropDownVal != null &&
        mainSactionIndex != null &&
        subCategoriesIds.isNotEmpty) {
      dropDownVal = null;
      mainSactionIndex = null;
      subCategoriesIds.clear();
      emit(ChangeViewState());
    }
  }

  @override
  Future<void> close() {
    searchController.dispose();
    refreshController.dispose();
    return super.close();
  }
}
