import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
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

  List<SubCategoryModel> providerList = [
    SubCategoryModel(name: LocaleKeys.person.tr(), id: 0),
    SubCategoryModel(name: LocaleKeys.office.tr(), id: 1),
  ];
  int? providerIndex;

  List<SubCategoryModel> servicesList = [];
  List<CityModel> cities = [];
  List<int> serviceIdsList = [];

  PaginationModel<CompanyModel>? paginationModel;
  List<CompanyModel> companyList = [];

  int page = 1;
  String? dropDownVal;
  CityModel? selectedCity;

  RefreshController refreshController = RefreshController();

  bool isGrid = false;

  void changeMainSection(int index) {
    if (providerIndex != index) {
      providerIndex = index;
      emit(ChangeMainSactionIndex(index: providerIndex!));
    }
  }

  void changeValue(CityModel city) {
    selectedCity = city;
    dropDownVal = city.name;
    emit(ChangedropDownValue(value: dropDownVal!));
  }

  void changeView() {
    isGrid = !isGrid;
    emit(ChangeViewState());
  }

  void changeSubCategory(int id) {
    if (serviceIdsList.contains(id)) {
      serviceIdsList.remove(id);
    } else {
      serviceIdsList.add(id);
    }
    emit(ChangeViewState());
  }

  Future<void> fetchSubCategories(BuildContext context) async {
    emit(GetDataLoading());

    final result = await repository.fetchSubCategories();
    result.fold((failure) => emit(GetDataFailure(error: failure.message)), (
      categories,
    ) {
      servicesList = categories;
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
          cityId: _getCityIdByName(),
          type: _getCategoryType(),
          search: searchController.text.isEmpty ? null : searchController.text,
          subCategories: serviceIdsList,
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

  int? _getCityIdByName() => selectedCity?.id;

  String? _getCategoryType() {
    if (providerIndex == null) return null;
    return providerIndex == 0 ? 'person' : 'office';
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

  void clearFilter() {
    if (dropDownVal != null ||
        providerIndex != null ||
        serviceIdsList.isNotEmpty) {
      dropDownVal = null;
      providerIndex = null;
      serviceIdsList.clear();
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
