import 'package:bookly_mvvm/Core/Methods/my_custom_snack_bar_method.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Core/UtiLs/my_custom_app_router.dart';
import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/Manager/My_Custom_Fetch_Newest_Books_Cubit/my_custom_fetch_newest_books_cubit.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_newest_book_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class MyCustomNewestBooksListView extends StatefulWidget {
  const MyCustomNewestBooksListView({super.key});

  @override
  State<MyCustomNewestBooksListView> createState() =>
      _MyCustomNewestBooksListViewState();
}

class _MyCustomNewestBooksListViewState
    extends State<MyCustomNewestBooksListView> {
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
        BlocProvider.of<MyCustomFetchNewestBooksCubit>(
          context,
        ).myCustomFetchNewestBooksMethod(pageNumber: nextPageNumber++);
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
    return BlocConsumer<
      MyCustomFetchNewestBooksCubit,
      MyCustomFetchNewestBooksStates
    >(
      listener: (context, state) {
        if (state is MyCustomFetchNewestBooksSuccessState) {
          myBooks.addAll(state.myBooksList);
        }
        if (state is MyCustomFetchNewestBooksPaginationFaiLureState) {
          return myCustomSnackBarMethod(context, state.errorMessage);
        }
      },
      builder: (context, state) {
        if (state is MyCustomFetchNewestBooksSuccessState ||
            state is MyCustomFetchNewestBooksPaginationLoadingState ||
            state is MyCustomFetchNewestBooksPaginationFaiLureState) {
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
                    state is MyCustomFetchNewestBooksPaginationLoadingState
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
        } else if (state is MyCustomFetchNewestBooksFaiLureState) {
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
    );
  }
}
