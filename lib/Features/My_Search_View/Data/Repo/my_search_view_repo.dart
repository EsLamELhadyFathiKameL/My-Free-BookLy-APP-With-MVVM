import 'package:bookly_mvvm/Core/Errors/my_custom_failures.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:dartz/dartz.dart';

abstract class MyCustomSearchViewRepo {
  Future<Either<MyCustomFaiLures, List<BookModel>>>
  myCustomFetchSearchBooksMethod({
    required String bookName,
    int pageNumber = 0,
  });
}
