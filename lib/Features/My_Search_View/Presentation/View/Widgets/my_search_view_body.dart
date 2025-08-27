import 'package:bookly_mvvm/Features/My_Search_View/Presentation/View/Widgets/my_search_books_list_view.dart';
import 'package:bookly_mvvm/Features/My_Search_View/Presentation/View/Widgets/my_search_view_text_field.dart';
import 'package:bookly_mvvm/Features/My_Search_View/Presentation/View/Widgets/my_search_view_text_title.dart';
import 'package:flutter/material.dart';

class MyCustomSearchViewBody extends StatelessWidget {
  const MyCustomSearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyCustomSearchViewTextFieLd(),
          MyCustomSearchViewTextTitLe(),
          MyCustomSearchBooksListView(),
        ],
      ),
    );
  }
}
