part of 'search_cubit.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class ChangeIndex extends SearchState {}
class ChangeMainSactionIndex extends SearchState {
  final int index;
  ChangeMainSactionIndex({required this.index});

}

class ChangedropDownValue extends SearchState {
  final String value;
  ChangedropDownValue({required this.value});
}

class ChangeViewState extends SearchState {}

class ChangeMinSection extends SearchState {}

class GetDataLoading extends SearchState {}

class GetDataSuccess extends SearchState {}

class GetDataFailure extends SearchState {
  final String error;
  GetDataFailure({required this.error});
}

class GetCompaniesPaginationLoading extends SearchState {}

class GetCompaniesPaginationFailure extends SearchState {}

class GetCompaniesLoading extends SearchState {}

class GetCompaniesSuccess extends SearchState {}

class GetCompaniesFailure extends SearchState {
  final String error;

  GetCompaniesFailure({required this.error});
}
