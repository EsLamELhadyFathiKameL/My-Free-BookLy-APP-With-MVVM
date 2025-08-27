import 'package:bookly_mvvm/Core/Errors/my_custom_failures.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Core/UtiLs/my_custom_api_service.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Data/Repo/my_home_view_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class MyCustomHomeViewRepoImpLement extends MyCustomHomeViewRepo {
  final MyCustomAPIService myCustomAPIService;

  MyCustomHomeViewRepoImpLement({required this.myCustomAPIService});
  @override
  Future<Either<MyCustomFaiLures, List<BookModel>>> myCustomFetchBooksMethod({
    int pageNumber = 0,
  }) async {
    try {
      var data = await myCustomAPIService.myGetRequestMethod(
        endPoint:
            "Filtering=free-ebooks&q=Programming&startIndex=${pageNumber * 10}",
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

  @override
  Future<Either<MyCustomFaiLures, List<BookModel>>>
  myCustomFetchNewestBooksMethod({int pageNumber = 0}) async {
    try {
      var data = await myCustomAPIService.myGetRequestMethod(
        endPoint:
            "Filtering=free-ebooks&Sorting=newest&q=computer science&startIndex=${pageNumber * 10}",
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

  @override
  Future<Either<MyCustomFaiLures, List<BookModel>>>
  myCustomFetchSimiLarBooksMethod({
    required String bookCategory,
    int pageNumber = 0,
  }) async {
    try {
      var data = await myCustomAPIService.myGetRequestMethod(
        endPoint:
            "Filtering=free-ebooks&Sorting=relevance&q=$bookCategory&startIndex=${pageNumber * 10}",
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
