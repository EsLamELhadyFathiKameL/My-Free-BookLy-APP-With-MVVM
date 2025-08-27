import 'package:bookly_mvvm/Core/Methods/my_custom_snack_bar_method.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Core/UtiLs/my_custom_app_router.dart';
import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_newest_book_item.dart';
import 'package:bookly_mvvm/Features/My_Search_View/Presentation/Manager/My_Custom_Fetch_Search_Books_Cubit/my_custom_fetch_search_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class MyCustomSearchBooksListView extends StatefulWidget {
  const MyCustomSearchBooksListView({super.key});

  @override
  State<MyCustomSearchBooksListView> createState() =>
      _MyCustomSearchBooksListViewState();
}

class _MyCustomSearchBooksListViewState
    extends State<MyCustomSearchBooksListView> {
  final ScrollController scroLLControLLer = ScrollController();
  List<BookModel> myBooks = [];

  int nextPageNumber = 1;
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    scroLLControLLer.addListener(onScroLL);
  }

  void onScroLL() {
    var currentPosition = scroLLControLLer.position.pixels;
    var maxScroLLExtent = scroLLControLLer.position.maxScrollExtent;
    var cubit =
        BlocProvider.of<MyCustomFetchSearchBooksCubit>(context).bookName;
    if (currentPosition >= maxScroLLExtent * 0.7) {
      if (!isLoading) {
        isLoading = true;
        BlocProvider.of<MyCustomFetchSearchBooksCubit>(
          context,
        ).myCustomFetchSearchBooksMethod(
          pageNumber: nextPageNumber++,
          bookName: cubit,
        );
        isLoading = false;
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
    scroLLControLLer.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocConsumer<
        MyCustomFetchSearchBooksCubit,
        MyCustomFetchSearchBooksStates
      >(
        listener: (context, state) {
          if (state is MyCustomFetchSearchBooksSuccessState) {
            myBooks.addAll(state.myBooksList);
          }
          if (state is MyCustomFetchSearchBooksPaginationFaiLureState) {
            return myCustomSnackBarMethod(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          if (state is MyCustomFetchSearchBooksSuccessState ||
              state is MyCustomFetchSearchBooksPaginationLoadingState ||
              state is MyCustomFetchSearchBooksPaginationFaiLureState) {
            return ListView.builder(
              controller: scroLLControLLer,
              itemCount: myBooks.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    GoRouter.of(context).push(
                      MyCustomAPPRouter.kBookDetaiLsView,
                      extra: myBooks[index],
                    );
                  },
                  child:
                      state is MyCustomFetchSearchBooksPaginationLoadingState
                          ? Shimmer.fromColors(
                            baseColor: Colors.grey,
                            highlightColor: Colors.red,
                            child: MyCustomNewestBookItem(
                              myBookModeL: myBooks[index],
                            ),
                          )
                          : MyCustomNewestBookItem(myBookModeL: myBooks[index]),
                );
              },
            );
          } else if (state is MyCustomFetchSearchBooksFaiLureState) {
            return Center(
              child: MyCustomTextWidget(
                text: state.errorMessage,
                textSize: 15,
                textCoLor: Colors.red,
                textFontWeight: FontWeight.bold,
              ),
            );
          } else if (state is MyCustomFetchSearchBooksLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return const Center(
              child: MyCustomTextWidget(
                text: "Start Searching Now",
                textSize: 17,
                textFontWeight: FontWeight.bold,
              ),
            );
          }
        },
      ),
    );
  }
}
