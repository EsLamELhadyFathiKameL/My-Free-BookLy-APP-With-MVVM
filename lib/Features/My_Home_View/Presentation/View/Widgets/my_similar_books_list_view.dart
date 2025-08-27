import 'package:bookly_mvvm/Core/Methods/my_custom_snack_bar_method.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Core/UtiLs/my_custom_app_router.dart';
import 'package:bookly_mvvm/Core/Widgets/my_custom_book_image_widget.dart';
import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/Manager/My_Custom_Fetch_SimiLar_Books_Cubit/my_custom_fetch_similar_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class MyCustomSimiLarBooksListView extends StatefulWidget {
  const MyCustomSimiLarBooksListView({super.key});

  @override
  State<MyCustomSimiLarBooksListView> createState() =>
      _MyCustomSimiLarBooksListViewState();
}

class _MyCustomSimiLarBooksListViewState
    extends State<MyCustomSimiLarBooksListView> {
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
        BlocProvider.of<MyCustomFetchSimiLarBooksCubit>(context).bookCategory;
    if (currentPosition >= maxScroLLExtent * 0.7) {
      if (!isLoading) {
        isLoading = true;
        BlocProvider.of<MyCustomFetchSimiLarBooksCubit>(
          context,
        ).myCustomFetchSimiLarBooksMethod(
          pageNumber: nextPageNumber++,
          bookCategory: cubit,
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
    return SizedBox(
      height: 130,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: BlocConsumer<
          MyCustomFetchSimiLarBooksCubit,
          MyCustomFetchSimiLarBooksStates
        >(
          listener: (context, state) {
            if (state is MyCustomFetchSimiLarBooksSuccessState) {
              myBooks.addAll(state.myBooksList);
            }
            if (state is MyCustomFetchSimiLarBooksPaginationFaiLureState) {
              return myCustomSnackBarMethod(context, state.errorMessage);
            }
          },
          builder: (context, state) {
            if (state is MyCustomFetchSimiLarBooksSuccessState ||
                state is MyCustomFetchSimiLarBooksPaginationLoadingState ||
                state is MyCustomFetchSimiLarBooksPaginationFaiLureState) {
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
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child:
                          state is MyCustomFetchSimiLarBooksPaginationLoadingState
                              ? Shimmer.fromColors(
                                baseColor: Colors.grey,
                                highlightColor: Colors.red,
                                child: MyCustomBookImageWidget(
                                  imageUrL:
                                      myBooks[index]
                                          .volumeInfo
                                          .imageLinks
                                          ?.thumbnail ??
                                      "",
                                ),
                              )
                              : MyCustomBookImageWidget(
                                imageUrL:
                                    myBooks[index]
                                        .volumeInfo
                                        .imageLinks
                                        ?.thumbnail ??
                                    "",
                              ),
                    ),
                  );
                },
              );
            } else if (state is MyCustomFetchSimiLarBooksFaiLureState) {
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
      ),
    );
  }
}
