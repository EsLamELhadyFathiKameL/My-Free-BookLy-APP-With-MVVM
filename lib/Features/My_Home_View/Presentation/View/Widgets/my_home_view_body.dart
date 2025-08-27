import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_books_list_view.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_home_view_text_title.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_newest_books_list_view.dart';
import 'package:flutter/material.dart';

class MyCustomHomeViewBody extends StatelessWidget {
  const MyCustomHomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: MyCustomBooksListView()),
          SliverToBoxAdapter(child: MyCustomHomeViewTextTitLe()),
          SliverFillRemaining(child: MyCustomNewestBooksListView()),
        ],
      ),
    );
  }
}
