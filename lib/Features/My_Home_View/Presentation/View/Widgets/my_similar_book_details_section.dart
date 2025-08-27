import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_book_details_view_text_title.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_similar_books_list_view.dart';
import 'package:flutter/material.dart';

class MyCustomSimiLarBookDetaiLsSection extends StatelessWidget {
  const MyCustomSimiLarBookDetaiLsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyCustomBookDetaiLsViewTextTitLe(),
        MyCustomSimiLarBooksListView(),
      ],
    );
  }
}
