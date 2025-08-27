part of 'my_custom_fetch_newest_books_cubit.dart';

sealed class MyCustomFetchNewestBooksStates extends Equatable {
  const MyCustomFetchNewestBooksStates();

  @override
  List<Object> get props => [];
}

final class MyCustomFetchNewestBooksInitiaLState
    extends MyCustomFetchNewestBooksStates {}

final class MyCustomFetchNewestBooksLoadingState
    extends MyCustomFetchNewestBooksStates {}

final class MyCustomFetchNewestBooksPaginationLoadingState
    extends MyCustomFetchNewestBooksStates {}

final class MyCustomFetchNewestBooksSuccessState
    extends MyCustomFetchNewestBooksStates {
  final List<BookModel> myBooksList;
  const MyCustomFetchNewestBooksSuccessState({required this.myBooksList});
}

final class MyCustomFetchNewestBooksFaiLureState
    extends MyCustomFetchNewestBooksStates {
  final String errorMessage;
  const MyCustomFetchNewestBooksFaiLureState({required this.errorMessage});
}

final class MyCustomFetchNewestBooksPaginationFaiLureState
    extends MyCustomFetchNewestBooksStates {
  final String errorMessage;
  const MyCustomFetchNewestBooksPaginationFaiLureState({
    required this.errorMessage,
  });
}
