import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/Manager/My_Custom_Fetch_SimiLar_Books_Cubit/my_custom_fetch_similar_books_cubit.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_book_details_view_app_bar.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_book_details_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyBookDetaiLsView extends StatefulWidget {
  const MyBookDetaiLsView({super.key, required this.myBookModeL});
  final BookModel myBookModeL;

  @override
  State<MyBookDetaiLsView> createState() => _MyBookDetaiLsViewState();
}

class _MyBookDetaiLsViewState extends State<MyBookDetaiLsView> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<MyCustomFetchSimiLarBooksCubit>(
      context,
    ).myCustomFetchSimiLarBooksMethod(
      bookCategory: widget.myBookModeL.volumeInfo.categories![0],
      pageNumber: 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: const MyCustomBookDetaiLsViewAPPBar(),
      ),
      body: MyCustomBookDetaiLsViewBody(myBookModeL: widget.myBookModeL),
    );
  }
}
