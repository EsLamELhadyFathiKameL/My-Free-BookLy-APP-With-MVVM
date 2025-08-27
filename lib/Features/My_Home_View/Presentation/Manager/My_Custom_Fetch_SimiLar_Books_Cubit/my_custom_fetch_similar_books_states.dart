part of 'my_custom_fetch_similar_books_cubit.dart';

sealed class MyCustomFetchSimiLarBooksStates extends Equatable {
  const MyCustomFetchSimiLarBooksStates();

  @override
  List<Object> get props => [];
}

final class MyCustomFetchSimiLarBooksInitiaLState
    extends MyCustomFetchSimiLarBooksStates {}

final class MyCustomFetchSimiLarBooksLoadingState
    extends MyCustomFetchSimiLarBooksStates {}

final class MyCustomFetchSimiLarBooksPaginationLoadingState
    extends MyCustomFetchSimiLarBooksStates {}

final class MyCustomFetchSimiLarBooksSuccessState
    extends MyCustomFetchSimiLarBooksStates {
  final List<BookModel> myBooksList;
  const MyCustomFetchSimiLarBooksSuccessState({required this.myBooksList});
}

final class MyCustomFetchSimiLarBooksFaiLureState
    extends MyCustomFetchSimiLarBooksStates {
  final String errorMessage;
  const MyCustomFetchSimiLarBooksFaiLureState({required this.errorMessage});
}

final class MyCustomFetchSimiLarBooksPaginationFaiLureState
    extends MyCustomFetchSimiLarBooksStates {
  final String errorMessage;
  const MyCustomFetchSimiLarBooksPaginationFaiLureState({
    required this.errorMessage,
  });
}
