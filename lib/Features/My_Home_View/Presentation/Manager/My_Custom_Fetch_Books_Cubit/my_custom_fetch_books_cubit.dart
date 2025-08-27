import 'package:bloc/bloc.dart';
import 'package:bookly_mvvm/Core/Errors/my_custom_failures.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Data/Repo/my_home_view_repo.dart';
import 'package:equatable/equatable.dart';

part 'my_custom_fetch_books_states.dart';

class MyCustomFetchBooksCubit extends Cubit<MyCustomFetchBooksStates> {
  MyCustomFetchBooksCubit({required this.myCustomHomeViewRepo})
    : super(MyCustomFetchBooksInitiaLState());
  final MyCustomHomeViewRepo myCustomHomeViewRepo;
  Future<void> myCustomFetchBooksMethod({required int pageNumber}) async {
    if (pageNumber == 0) {
      emit(MyCustomFetchBooksLoadingState());
    } else {
      emit(MyCustomFetchBooksPaginationLoadingState());
    }
    var resuLt = await myCustomHomeViewRepo.myCustomFetchBooksMethod(
      pageNumber: pageNumber,
    );
    resuLt.fold(
      (MyCustomFaiLures l) {
        if (pageNumber == 0) {
          emit(MyCustomFetchBooksFaiLureState(errorMessage: l.errorMessage));
        } else {
          emit(
            MyCustomFetchBooksPaginationFaiLureState(
              errorMessage: l.errorMessage,
            ),
          );
        }
      },
      (List<BookModel> r) {
        emit(MyCustomFetchBooksSuccessState(myBooksList: r));
      },
    );
  }
}
