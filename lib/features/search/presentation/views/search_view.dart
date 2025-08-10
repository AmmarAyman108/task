import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/widgets/custom_error.dart';
import 'package:task/features/search/presentation/cubit/search_cubit.dart';
import 'package:task/features/search/presentation/views/widgets/search_body.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<SearchCubit, SearchState>(
          builder: (context, state) {
            final cubit = BlocProvider.of<SearchCubit>(context);
            return state is GetDataLoading
                ? const Center(child: CupertinoActivityIndicator())
                : state is GetDataFailure
                ? Center(
                  child: CustomError(
                    error: state.error,
                    retry: () {
                      cubit.fetchSubCategories(context);
                    },
                  ),
                )
                : SearchBody(cubit: cubit, state: state);
          },
        ),
      ),
    );
  }
}
