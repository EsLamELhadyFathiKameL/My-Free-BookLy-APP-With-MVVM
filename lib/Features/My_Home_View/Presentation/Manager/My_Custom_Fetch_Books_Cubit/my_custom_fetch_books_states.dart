part of 'my_custom_fetch_books_cubit.dart';

sealed class MyCustomFetchBooksStates extends Equatable {
  const MyCustomFetchBooksStates();

  @override
  List<Object> get props => [];
}

final class MyCustomFetchBooksInitiaLState extends MyCustomFetchBooksStates {}

final class MyCustomFetchBooksLoadingState extends MyCustomFetchBooksStates {}

final class MyCustomFetchBooksPaginationLoadingState
    extends MyCustomFetchBooksStates {}

final class MyCustomFetchBooksSuccessState extends MyCustomFetchBooksStates {
  final List<BookModel> myBooksList;
  const MyCustomFetchBooksSuccessState({required this.myBooksList});
}

final class MyCustomFetchBooksFaiLureState extends MyCustomFetchBooksStates {
  final String errorMessage;
  const MyCustomFetchBooksFaiLureState({required this.errorMessage});
}

final class MyCustomFetchBooksPaginationFaiLureState
    extends MyCustomFetchBooksStates {
  final String errorMessage;
  const MyCustomFetchBooksPaginationFaiLureState({required this.errorMessage});
}
