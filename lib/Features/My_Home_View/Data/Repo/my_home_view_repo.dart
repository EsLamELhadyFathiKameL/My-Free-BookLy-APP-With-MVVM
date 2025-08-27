import 'package:bookly_mvvm/Core/Errors/my_custom_failures.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:dartz/dartz.dart';

abstract class MyCustomHomeViewRepo {
  Future<Either<MyCustomFaiLures, List<BookModel>>> myCustomFetchBooksMethod({
    int pageNumber = 0,
  });
  Future<Either<MyCustomFaiLures, List<BookModel>>>
  myCustomFetchNewestBooksMethod({int pageNumber = 0});
  Future<Either<MyCustomFaiLures, List<BookModel>>>
  myCustomFetchSimiLarBooksMethod({
    required String bookCategory,
    int pageNumber = 0,
  });
}
