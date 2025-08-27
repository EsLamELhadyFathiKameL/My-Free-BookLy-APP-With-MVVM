import 'package:bookly_mvvm/Core/Methods/my_custom_snack_bar_method.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Core/UtiLs/my_custom_app_router.dart';
import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/Manager/My_Custom_Fetch_Books_Cubit/my_custom_fetch_books_cubit.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_book_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class MyCustomBooksListView extends StatefulWidget {
  const MyCustomBooksListView({super.key});

  @override
  State<MyCustomBooksListView> createState() => _MyCustomBooksListViewState();
}

class _MyCustomBooksListViewState extends State<MyCustomBooksListView> {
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
    if (currentPosition >= maxScroLLExtent * 0.7) {
      if (!isLoading) {
        isLoading = true;
        BlocProvider.of<MyCustomFetchBooksCubit>(
          context,
        ).myCustomFetchBooksMethod(pageNumber: nextPageNumber++);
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
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.3,
      child: BlocConsumer<MyCustomFetchBooksCubit, MyCustomFetchBooksStates>(
        listener: (context, state) {
          if (state is MyCustomFetchBooksSuccessState) {
            myBooks.addAll(state.myBooksList);
          }
          if (state is MyCustomFetchBooksPaginationFaiLureState) {
            return myCustomSnackBarMethod(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          if (state is MyCustomFetchBooksSuccessState ||
              state is MyCustomFetchBooksPaginationLoadingState ||
              state is MyCustomFetchBooksPaginationFaiLureState) {
            return ListView.builder(
              controller: scroLLControLLer,
              itemCount: myBooks.length,
              scrollDirection: Axis.horizontal,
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
                      state is MyCustomFetchBooksPaginationLoadingState
                          ? Shimmer.fromColors(
                            baseColor: Colors.grey,
                            highlightColor: Colors.red,
                            child: MyCustomBookItem(
                              imageUrL:
                                  myBooks[index]
                                      .volumeInfo
                                      .imageLinks
                                      ?.thumbnail ??
                                  "",
                            ),
                          )
                          : MyCustomBookItem(
                            imageUrL:
                                myBooks[index]
                                    .volumeInfo
                                    .imageLinks
                                    ?.thumbnail ??
                                "",
                          ),
                );
              },
            );
          } else if (state is MyCustomFetchBooksFaiLureState) {
            return Center(
              child: MyCustomTextWidget(
                text: state.errorMessage,
                textSize: 15,
                textCoLor: Colors.red,
                textFontWeight: FontWeight.bold,
              ),
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
