import 'package:bloc/bloc.dart';
import 'package:bookly_mvvm/Core/Errors/my_custom_failures.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Data/Repo/my_home_view_repo.dart';
import 'package:equatable/equatable.dart';

part 'my_custom_fetch_newest_books_states.dart';

class MyCustomFetchNewestBooksCubit
    extends Cubit<MyCustomFetchNewestBooksStates> {
  MyCustomFetchNewestBooksCubit({required this.myCustomHomeViewRepo})
    : super(MyCustomFetchNewestBooksInitiaLState());
  final MyCustomHomeViewRepo myCustomHomeViewRepo;

  Future<void> myCustomFetchNewestBooksMethod({required int pageNumber}) async {
    if (pageNumber == 0) {
      emit(MyCustomFetchNewestBooksLoadingState());
    } else {
      emit(MyCustomFetchNewestBooksPaginationLoadingState());
    }
    var resuLt = await myCustomHomeViewRepo.myCustomFetchNewestBooksMethod(
      pageNumber: pageNumber,
    );
    resuLt.fold(
      (MyCustomFaiLures l) {
        if (pageNumber == 0) {
          emit(
            MyCustomFetchNewestBooksFaiLureState(errorMessage: l.errorMessage),
          );
        } else {
          emit(
            MyCustomFetchNewestBooksPaginationFaiLureState(
              errorMessage: l.errorMessage,
            ),
          );
        }
      },
      (List<BookModel> r) {
        emit(MyCustomFetchNewestBooksSuccessState(myBooksList: r));
      },
    );
  }
}
