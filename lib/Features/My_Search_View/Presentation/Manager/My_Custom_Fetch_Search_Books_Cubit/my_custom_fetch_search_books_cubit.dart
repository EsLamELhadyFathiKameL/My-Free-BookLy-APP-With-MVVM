import 'package:bloc/bloc.dart';
import 'package:bookly_mvvm/Core/Errors/my_custom_failures.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Features/My_Search_View/Data/Repo/my_search_view_repo.dart';
import 'package:equatable/equatable.dart';

part 'my_custom_fetch_search_books_states.dart';

class MyCustomFetchSearchBooksCubit
    extends Cubit<MyCustomFetchSearchBooksStates> {
  MyCustomFetchSearchBooksCubit({required this.myCustomSearchViewRepo})
    : super(MyCustomFetchSearchBooksInitiaLState());
  final MyCustomSearchViewRepo myCustomSearchViewRepo;
  String bookName = "";
  Future<void> myCustomFetchSearchBooksMethod({
    required String bookName,
    required int pageNumber,
  }) async {
    this.bookName = bookName;
    if (pageNumber == 0) {
      emit(MyCustomFetchSearchBooksLoadingState());
    } else {
      emit(MyCustomFetchSearchBooksPaginationLoadingState());
    }
    var resuLt = await myCustomSearchViewRepo.myCustomFetchSearchBooksMethod(
      bookName: bookName,
      pageNumber: pageNumber,
    );
    resuLt.fold(
      (MyCustomFaiLures l) {
        if (pageNumber == 0) {
          emit(
            MyCustomFetchSearchBooksFaiLureState(errorMessage: l.errorMessage),
          );
        } else {
          emit(
            MyCustomFetchSearchBooksPaginationFaiLureState(
              errorMessage: l.errorMessage,
            ),
          );
        }
      },
      (List<BookModel> r) {
        emit(MyCustomFetchSearchBooksSuccessState(myBooksList: r));
      },
    );
  }
}
