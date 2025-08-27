part of 'my_custom_fetch_search_books_cubit.dart';

sealed class MyCustomFetchSearchBooksStates extends Equatable {
  const MyCustomFetchSearchBooksStates();

  @override
  List<Object> get props => [];
}

final class MyCustomFetchSearchBooksInitiaLState
    extends MyCustomFetchSearchBooksStates {}

final class MyCustomFetchSearchBooksLoadingState
    extends MyCustomFetchSearchBooksStates {}

final class MyCustomFetchSearchBooksPaginationLoadingState
    extends MyCustomFetchSearchBooksStates {}

final class MyCustomFetchSearchBooksSuccessState
    extends MyCustomFetchSearchBooksStates {
  final List<BookModel> myBooksList;
  const MyCustomFetchSearchBooksSuccessState({required this.myBooksList});
}

final class MyCustomFetchSearchBooksFaiLureState
    extends MyCustomFetchSearchBooksStates {
  final String errorMessage;
  const MyCustomFetchSearchBooksFaiLureState({required this.errorMessage});
}

final class MyCustomFetchSearchBooksPaginationFaiLureState
    extends MyCustomFetchSearchBooksStates {
  final String errorMessage;
  const MyCustomFetchSearchBooksPaginationFaiLureState({
    required this.errorMessage,
  });
}
