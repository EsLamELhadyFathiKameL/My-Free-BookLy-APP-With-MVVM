import 'package:bloc/bloc.dart';
import 'package:bookly_mvvm/Core/Errors/my_custom_failures.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Data/Repo/my_home_view_repo.dart';
import 'package:equatable/equatable.dart';

part 'my_custom_fetch_similar_books_states.dart';

class MyCustomFetchSimiLarBooksCubit
    extends Cubit<MyCustomFetchSimiLarBooksStates> {
  MyCustomFetchSimiLarBooksCubit({required this.myCustomHomeViewRepo})
    : super(MyCustomFetchSimiLarBooksInitiaLState());
  final MyCustomHomeViewRepo myCustomHomeViewRepo;
  String bookCategory = "";
  Future<void> myCustomFetchSimiLarBooksMethod({
    required String bookCategory,
    required int pageNumber,
  }) async {
    this.bookCategory = bookCategory;
    if (pageNumber == 0) {
      emit(MyCustomFetchSimiLarBooksLoadingState());
    } else {
      emit(MyCustomFetchSimiLarBooksPaginationLoadingState());
    }
    var resuLt = await myCustomHomeViewRepo.myCustomFetchSimiLarBooksMethod(
      bookCategory: bookCategory,
      pageNumber: pageNumber,
    );
    resuLt.fold(
      (MyCustomFaiLures l) {
        if (pageNumber == 0) {
          emit(
            MyCustomFetchSimiLarBooksFaiLureState(errorMessage: l.errorMessage),
          );
        } else {
          emit(
            MyCustomFetchSimiLarBooksPaginationFaiLureState(
              errorMessage: l.errorMessage,
            ),
          );
        }
      },
      (List<BookModel> r) {
        emit(MyCustomFetchSimiLarBooksSuccessState(myBooksList: r));
      },
    );
  }
}
