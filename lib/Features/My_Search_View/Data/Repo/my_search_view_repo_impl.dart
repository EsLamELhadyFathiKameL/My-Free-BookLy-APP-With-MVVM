import 'package:bookly_mvvm/Core/Errors/my_custom_failures.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Core/UtiLs/my_custom_api_service.dart';
import 'package:bookly_mvvm/Features/My_Search_View/Data/Repo/my_search_view_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class MyCustomSearchViewRepoImpLement extends MyCustomSearchViewRepo {
  final MyCustomAPIService myCustomAPIService;

  MyCustomSearchViewRepoImpLement({required this.myCustomAPIService});
  @override
  Future<Either<MyCustomFaiLures, List<BookModel>>>
  myCustomFetchSearchBooksMethod({
    required String bookName,
    int pageNumber = 0,
  }) async {
    try {
      var data = await myCustomAPIService.myGetRequestMethod(
        endPoint:
            "Filtering=free-ebooks&q=$bookName&startIndex=${pageNumber * 10}",
      );
      List<BookModel> myBooksList = [];
      for (var item in data["items"]) {
        myBooksList.add(BookModel.fromJson(item));
      }
      return right(myBooksList);
    } catch (e) {
      if (e is DioException) {
        return left(MyCustomServerFaiLures.fromDioError(e));
      } else {
        return left(MyCustomServerFaiLures(e.toString()));
      }
    }
  }
}
